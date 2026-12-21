import Lean

/-! Declares the `c_wp_simp` simp attribute in its own module so `WP.lean`
and `CWave*.lean` can tag and invoke it without polluting global `simp`. -/
register_simp_attr c_wp_simp
