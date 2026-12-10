-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Topology.DigitalHomotopy.LeeStaeckerQuestion74

theorem wishpool_solution : wishpool_target_prop := by
  intro u X hFinite _ hReducible
  have h : D5.S3.Topology.DigitalHomotopy.LeeStaeckerQuestion74.OneReducible u X :=
    hReducible
  obtain ⟨p, r, hX, hY⟩ :=
    D5.S3.Topology.DigitalHomotopy.LeeStaeckerQuestion74.question74 h
  let i : leeStaecker74Adjacent u (X \ {p.val}) →r leeStaecker74Adjacent u X :=
    ⟨fun y => ⟨y.val, y.property.1⟩, fun h => h⟩
  exact ⟨p, r, i, ⟨1, hX⟩, ⟨1, hY⟩⟩
