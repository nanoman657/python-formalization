#!/usr/bin/env python3
"""Tests for the evolutionary business model. Run: python3 -m unittest -v test_evolve.py (from this folder)."""
import importlib.util
import math
import os
import shutil
import sys
import tempfile
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import evolve as ev  # noqa: E402

ROUND2 = os.path.normpath(os.path.join(HERE, "..", "collab", "round2", "free", "model.py"))


def base_means(st, sid):
    return {h["role"]: ev.post_mean(h) for h in st["hypotheses"].values() if h["strategy"] == sid}


def tmp_state(test):
    d = tempfile.mkdtemp()
    p = os.path.join(d, "state.json")
    shutil.copy(ev.STATE_PATH, p)
    test.addCleanup(shutil.rmtree, d, True)
    return p


class Posteriors(unittest.TestCase):
    def test_gamma_poisson_matches_hand_calculation(self):
        h = {"type": "count_rate", "prior": {"mean": 0.08, "k": 2},
             "evidence": [{"count": 3, "exposure": 60}]}
        # prior: 2 events in 25 hours; add 3 events in 60 hours -> 5 / 85
        self.assertAlmostEqual(ev.post_mean(h), 5 / 85, places=12)

    def test_normal_normal_matches_hand_calculation(self):
        h = {"type": "value", "prior": {"mean": 35.0, "sd": 12.0},
             "evidence": [{"value": 20.0, "se": 6.0}]}
        w0, w1 = 1 / 144, 1 / 36
        self.assertAlmostEqual(ev.post_mean(h), (35 * w0 + 20 * w1) / (w0 + w1), places=9)

    def test_no_evidence_returns_prior(self):
        h = {"type": "value", "prior": {"mean": 7.0, "sd": 2.0}, "evidence": []}
        self.assertAlmostEqual(ev.post_mean(h), 7.0)

    def test_record_rejects_missing_exposure(self):
        st = ev.load()
        with self.assertRaises(ValueError):
            ev.record(st, "fleet_contracts.driver", count=3)


class Reproduction(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.st = ev.load()

    def test_fleet_reproduces_round2_year1(self):
        s = self.st["strategies"]["fleet_contracts"]
        got = ev.y1(s, base_means(self.st, "fleet_contracts"))
        self.assertAlmostEqual(got, 12189, delta=5)

    def test_alternatives_reproduce_recorded_year1(self):
        for sid in ("repair_diagnosis", "lean_oil_home", "membership_plan", "automation_consumer"):
            s = self.st["strategies"][sid]
            got = ev.y1(s, base_means(self.st, sid))
            self.assertAlmostEqual(got, s["calibration"]["recorded_y1_after_founder"], delta=1.0, msg=sid)

    def test_fee_sensitivity_tracks_round2_model(self):
        spec = importlib.util.spec_from_file_location("free", ROUND2)
        m = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(m)
        s = self.st["strategies"]["fleet_contracts"]
        base = base_means(self.st, "fleet_contracts")
        for fee, tol in ((25.0, 100), (35.0, 5)):
            q = dict(m.P)
            q["acct_fee"] = fee
            ref = m.score(m.run(q)[0])[0]
            self.assertAlmostEqual(ev.y1(s, dict(base, fee=fee)), ref, delta=tol, msg=f"fee {fee}")
        # At $0 round 2 stops selling once sales stop paying back; the engine holds the timing fixed, so it is
        # lower. The gap is documented in README.md; the test pins it below $200.
        q = dict(m.P)
        q["acct_fee"] = 0.0
        ref0 = m.score(m.run(q)[0])[0]
        self.assertLess(abs(ev.y1(s, dict(base, fee=0.0)) - ref0), 200)


class Engine(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.st = ev.load()

    def test_driver_increases_year1(self):
        s = self.st["strategies"]["fleet_contracts"]
        b = base_means(self.st, "fleet_contracts")
        self.assertGreater(ev.y1(s, dict(b, driver=0.12)), ev.y1(s, dict(b, driver=0.04)))

    def test_churn_decreases_year1(self):
        s = self.st["strategies"]["fleet_contracts"]
        b = base_means(self.st, "fleet_contracts")
        self.assertGreater(ev.y1(s, dict(b, churn=0.005)), ev.y1(s, dict(b, churn=0.04)))

    def test_hours_cap_binds_when_demand_is_high(self):
        s = self.st["strategies"]["fleet_contracts"]
        b = base_means(self.st, "fleet_contracts")
        res = ev.simulate(s, dict(b, driver=1.0))
        self.assertLessEqual(res["max_founder"], ev.FOUNDER_CAP_H + 1e-9)

    def test_zero_conversion_still_spends_planned_sales_hours(self):
        # The plan's sales hours are fixed: a dead funnel keeps costing founder time until the plan is changed.
        # This is deliberate (it is what the refuted-driver pivot is for), so pin it.
        s = self.st["strategies"]["fleet_contracts"]
        b = base_means(self.st, "fleet_contracts")
        res = ev.simulate(s, dict(b, driver=0.0, agent_rate=0.0, referral=0.0))
        self.assertTrue(all(abs(a) < 1e-9 for a in res["active"]))
        for i in range(ev.MONTHS):
            planned = s["schedules"]["base_h"][i] + s["schedules"]["sales_h"][i]
            self.assertAlmostEqual(res["founder"][i], min(planned, ev.FOUNDER_CAP_H), places=9)

    def test_evaluation_is_reproducible(self):
        r1 = ev.evaluate(self.st, draws=300, seed=7)
        r2 = ev.evaluate(self.st, draws=300, seed=7)
        self.assertEqual(r1["fleet_contracts"]["mean_y1"], r2["fleet_contracts"]["mean_y1"])

    def test_current_state_keeps_fleet(self):
        report = ev.evaluate(self.st, draws=1000, seed=1)
        dec = ev.decide(self.st, report)
        self.assertEqual(dec["action"], "keep")
        self.assertEqual(dec["active"], "fleet_contracts")


class Pivot(unittest.TestCase):
    def test_refuted_driver_pivots_to_viable_alternative(self):
        path = tmp_state(self)
        st = ev.load(path)
        # 3 signed accounts in 200 sales hours: about 0.02 per hour, below the break-even near 0.037
        ev.record(st, "fleet_contracts.driver", count=3, exposure=200, source="test: 200 sales hours")
        ev.save(st, path)
        report = ev.evaluate(st, draws=1000, seed=1)
        self.assertEqual(report["fleet_contracts"]["hyps"]["driver"]["status"], "refuted")
        dec = ev.decide(st, report)
        self.assertEqual(dec["action"], "pivot")
        self.assertIn("fleet_contracts.driver", dec["refuted"])
        self.assertEqual(dec["target"], "lean_oil_home")
        self.assertTrue(report[dec["target"]]["viable"])

    def test_apply_writes_pivot_history(self):
        path = tmp_state(self)
        st = ev.load(path)
        ev.record(st, "fleet_contracts.driver", count=3, exposure=200, source="test")
        ev.save(st, path)
        report = ev.evaluate(st, draws=1000, seed=1)
        dec = ev.decide(st, report)
        ev.apply_pivot(st, dec, report)
        ev.save(st, path)
        again = ev.load(path)
        self.assertEqual(again["active_strategy"], "lean_oil_home")
        self.assertEqual(again["history"][-1]["frm"], "fleet_contracts")
        self.assertIn("fleet_contracts.driver", again["history"][-1]["refuted"])

    def test_no_viable_alternative_means_stop_and_test(self):
        path = tmp_state(self)
        st = ev.load(path)
        for sid in ("lean_oil_home",):
            st["strategies"][sid]["retired"] = True
        ev.record(st, "fleet_contracts.driver", count=3, exposure=200, source="test")
        report = ev.evaluate(st, draws=500, seed=1)
        dec = ev.decide(st, report)
        self.assertEqual(dec["action"], "stop_and_test")
        self.assertIsNone(dec["target"])


class DataWeight(unittest.TestCase):
    """Ten hours of evidence should move the plan less than fifty hours, and recalled data less than logged."""

    def _driver(self, hours, accounts, quality=1.0):
        h = ev.load()["hypotheses"]["fleet_contracts.driver"]
        h = dict(h, evidence=[])
        ev.record(dict(hypotheses={"x": h}), "x", count=accounts, exposure=hours, quality=quality)
        return h

    def test_fifty_hours_moves_the_estimate_more_than_ten(self):
        prior = ev.post_mean(ev.load()["hypotheses"]["fleet_contracts.driver"])
        ten = self._driver(10, 0)
        fifty = self._driver(50, 0)
        # the same result (0 accounts) pulls the estimate further down when it comes from 50 hours
        self.assertGreater(abs(ev.post_mean(fifty) - prior), abs(ev.post_mean(ten) - prior))
        self.assertLess(ev.post_mean(fifty), ev.post_mean(ten))
        # fifty hours also narrows the range more
        self.assertLess(ev.post_sd(fifty), ev.post_sd(ten))

    def test_data_weight_grows_with_hours(self):
        self.assertLess(ev.data_weight(self._driver(10, 1)), ev.data_weight(self._driver(50, 5)))
        self.assertAlmostEqual(ev.data_weight(ev.load()["hypotheses"]["fleet_contracts.driver"]), 0.0)

    def test_recalled_evidence_counts_for_less(self):
        logged = self._driver(50, 5, quality=1.0)
        recalled = self._driver(50, 5, quality=0.5)
        prior = ev.post_mean(ev.load()["hypotheses"]["fleet_contracts.driver"])
        # observed rate 5/50 = 0.10 is above the 0.08 prior: logged data pulls further toward it than recalled data
        self.assertGreater(abs(ev.post_mean(logged) - prior), abs(ev.post_mean(recalled) - prior))
        self.assertLess(ev.data_weight(recalled), ev.data_weight(logged))
        self.assertGreater(ev.post_sd(recalled), ev.post_sd(logged))

    def test_value_standard_error_follows_sample_size(self):
        st = ev.load()
        small = dict(st["hypotheses"]["fleet_contracts.fee"], evidence=[])
        big = dict(st["hypotheses"]["fleet_contracts.fee"], evidence=[])
        ev.record(dict(hypotheses={"x": small}), "x", value=20, n=10, sd_obs=12)
        ev.record(dict(hypotheses={"x": big}), "x", value=20, n=50, sd_obs=12)
        self.assertLess(ev.post_sd(big), ev.post_sd(small))
        self.assertLess(ev.data_weight(small), ev.data_weight(big))
        self.assertAlmostEqual(ev.data_effective(big) / ev.data_effective(small), 5.0)

    def test_quality_must_be_a_fraction(self):
        h = ev.load()
        with self.assertRaises(ValueError):
            ev.record(h, "fleet_contracts.driver", count=1, exposure=10, quality=0.0)
        with self.assertRaises(ValueError):
            ev.record(h, "fleet_contracts.driver", count=1, exposure=10, quality=1.5)

    def test_thin_data_cannot_refute(self):
        """A sample below the floor stays open, even if the posterior alone would call it refuted."""
        path = tmp_state(self)
        st = ev.load(path)
        # 0 accounts in 200 h is refuted on its posterior with no floor (see test_refuted_driver_pivots...)
        ev.record(st, "fleet_contracts.driver", count=0, exposure=200, source="floor test")
        st["hypotheses"]["fleet_contracts.driver"]["min_eff"] = 500     # floor above the data we have
        report = ev.evaluate(st, draws=800, seed=1)
        hv = report["fleet_contracts"]["hyps"]["driver"]
        self.assertTrue(hv["thin"])
        self.assertEqual(hv["status"], "open")
        self.assertNotIn("fleet_contracts.driver", ev.decide(st, report)["refuted"])

    def test_enough_data_refutes_and_pivots(self):
        path = tmp_state(self)
        st = ev.load(path)
        ev.record(st, "fleet_contracts.driver", count=0, exposure=120, source="floor test")
        report = ev.evaluate(st, draws=800, seed=1)
        hv = report["fleet_contracts"]["hyps"]["driver"]
        self.assertFalse(hv["thin"])
        self.assertEqual(hv["status"], "refuted")

    def test_range_brackets_the_mean(self):
        h = ev.load()["hypotheses"]["fleet_contracts.driver"]
        lo, hi = ev.interval80(h)
        self.assertLessEqual(lo, ev.post_mean(h))
        self.assertGreaterEqual(hi, ev.post_mean(h))


if __name__ == "__main__":
    unittest.main()
