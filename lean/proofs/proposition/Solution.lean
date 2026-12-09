-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Dynamics.PolygonalFourierCouplings

theorem wishpool_solution : wishpool_target_prop := by
  intro N instN
  obtain ⟨C, hC, hpos, Φout, Φin, hout, hin, heq⟩ :=
    @D5.S3.Quantum.Dynamics.PolygonalFourierCouplings.result N instN
  refine ⟨C, hC, fun i j hij => ne_of_gt (hpos i j hij), Φout, Φin, hout, hin, ?_⟩
  simpa only [D5.S3.Quantum.Dynamics.ProjectionProbabilityFlow.hamiltonianPropagator,
    D5.S3.Quantum.Dynamics.ProjectionProbabilityFlow.hamiltonianGenerator, one_smul,
    D5.S3.Quantum.Dynamics.PolygonalFourierCouplings.fourier,
    BarrigaPolygonalFourier.fourier] using heq
