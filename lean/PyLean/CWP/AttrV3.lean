import Lean

/-! Declares `c_wp_v3_hyps_simp` and `c_wp_v3_simp` in their own module so
`WPLoopV3.lean` can register curated lemma sets without macro `maxRecDepth`. -/
register_simp_attr c_wp_v3_hyps_simp
register_simp_attr c_wp_v3_simp
