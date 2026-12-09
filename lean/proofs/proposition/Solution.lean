-- trureturing-ref: e1232e1d7d19b06c360ba2a2ced25cdf56be908e
import Target
import D5.S3.Quantum.TensorNetworks.OpenBoundaryMPSAllWindowC9

theorem wishpool_solution : wishpool_target_prop := by
  intro m
  obtain ⟨P, hP, hNonempty, hOpen, hDense, _, hWindows⟩ :=
    D5.S3.Quantum.TensorNetworks.OpenBoundaryMPSAllWindowC9.result m
  exact ⟨P, hP, hNonempty, hOpen, hDense, hWindows⟩
