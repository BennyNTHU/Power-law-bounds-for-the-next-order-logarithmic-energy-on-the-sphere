import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7553
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7567
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7576
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7580
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7581
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7584
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7588
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7589
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7591
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7593
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7594
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7597
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7598
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7600
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7602
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7603
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7612
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7615
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7616
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7621
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7622
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7625
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7626
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7628
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7629
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7637
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7638
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7645
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7646
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7653
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7656
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7662
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7663
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7667
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7670
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7674
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7677
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7683
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7684
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7686
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7687
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7691
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7692
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7694
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7698
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7699
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7701
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7702
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7706
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7707
namespace BoxTrial.VAt_c056
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox7553.whole_ok BoxTrial.VBox7553.node_checks BoxTrial.VBox7553.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7553
/-- archive line 7553: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7553 : BoxMarginAt BoxTrial.VBox7553.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7553.whole_ok BoxTrial.VBox7553.node_checks (by decide +kernel)
theorem marginK_7553 : BoxMarginAt BoxTrial.VBox7553.target (floorOfK 4000 7553 BoxTrial.VBox7553.target) :=
  boxMarginAt_mono marginAt_7553 (by decide +kernel)
open private BoxTrial.VBox7567.whole_ok BoxTrial.VBox7567.node_checks BoxTrial.VBox7567.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7567
/-- archive line 7567: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7567 : BoxMarginAt BoxTrial.VBox7567.target (13/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7567.whole_ok BoxTrial.VBox7567.node_checks (by decide +kernel)
theorem marginK_7567 : BoxMarginAt BoxTrial.VBox7567.target (floorOfK 4000 7567 BoxTrial.VBox7567.target) :=
  boxMarginAt_mono marginAt_7567 (by decide +kernel)
open private BoxTrial.VBox7576.whole_ok BoxTrial.VBox7576.node_checks BoxTrial.VBox7576.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7576
/-- archive line 7576: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7576 : BoxMarginAt BoxTrial.VBox7576.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7576.whole_ok BoxTrial.VBox7576.node_checks (by decide +kernel)
theorem marginK_7576 : BoxMarginAt BoxTrial.VBox7576.target (floorOfK 4000 7576 BoxTrial.VBox7576.target) :=
  boxMarginAt_mono marginAt_7576 (by decide +kernel)
open private BoxTrial.VBox7580.whole_ok BoxTrial.VBox7580.node_checks BoxTrial.VBox7580.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7580
/-- archive line 7580: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7580 : BoxMarginAt BoxTrial.VBox7580.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7580.whole_ok BoxTrial.VBox7580.node_checks (by decide +kernel)
theorem marginK_7580 : BoxMarginAt BoxTrial.VBox7580.target (floorOfK 4000 7580 BoxTrial.VBox7580.target) :=
  boxMarginAt_mono marginAt_7580 (by decide +kernel)
open private BoxTrial.VBox7581.whole_ok BoxTrial.VBox7581.node_checks BoxTrial.VBox7581.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7581
/-- archive line 7581: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7581 : BoxMarginAt BoxTrial.VBox7581.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7581.whole_ok BoxTrial.VBox7581.node_checks (by decide +kernel)
theorem marginK_7581 : BoxMarginAt BoxTrial.VBox7581.target (floorOfK 4000 7581 BoxTrial.VBox7581.target) :=
  boxMarginAt_mono marginAt_7581 (by decide +kernel)
open private BoxTrial.VBox7584.whole_ok BoxTrial.VBox7584.node_checks BoxTrial.VBox7584.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7584
/-- archive line 7584: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7584 : BoxMarginAt BoxTrial.VBox7584.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7584.whole_ok BoxTrial.VBox7584.node_checks (by decide +kernel)
theorem marginK_7584 : BoxMarginAt BoxTrial.VBox7584.target (floorOfK 4000 7584 BoxTrial.VBox7584.target) :=
  boxMarginAt_mono marginAt_7584 (by decide +kernel)
open private BoxTrial.VBox7588.whole_ok BoxTrial.VBox7588.node_checks BoxTrial.VBox7588.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7588
/-- archive line 7588: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7588 : BoxMarginAt BoxTrial.VBox7588.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7588.whole_ok BoxTrial.VBox7588.node_checks (by decide +kernel)
theorem marginK_7588 : BoxMarginAt BoxTrial.VBox7588.target (floorOfK 4000 7588 BoxTrial.VBox7588.target) :=
  boxMarginAt_mono marginAt_7588 (by decide +kernel)
open private BoxTrial.VBox7589.whole_ok BoxTrial.VBox7589.node_checks BoxTrial.VBox7589.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7589
/-- archive line 7589: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7589 : BoxMarginAt BoxTrial.VBox7589.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7589.whole_ok BoxTrial.VBox7589.node_checks (by decide +kernel)
theorem marginK_7589 : BoxMarginAt BoxTrial.VBox7589.target (floorOfK 4000 7589 BoxTrial.VBox7589.target) :=
  boxMarginAt_mono marginAt_7589 (by decide +kernel)
open private BoxTrial.VBox7591.whole_ok BoxTrial.VBox7591.node_checks BoxTrial.VBox7591.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7591
/-- archive line 7591: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7591 : BoxMarginAt BoxTrial.VBox7591.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7591.whole_ok BoxTrial.VBox7591.node_checks (by decide +kernel)
theorem marginK_7591 : BoxMarginAt BoxTrial.VBox7591.target (floorOfK 4000 7591 BoxTrial.VBox7591.target) :=
  boxMarginAt_mono marginAt_7591 (by decide +kernel)
open private BoxTrial.VBox7593.whole_ok BoxTrial.VBox7593.node_checks BoxTrial.VBox7593.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7593
/-- archive line 7593: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7593 : BoxMarginAt BoxTrial.VBox7593.target (1/156250 : ℚ) :=
  valueMarginAt BoxTrial.VBox7593.whole_ok BoxTrial.VBox7593.node_checks (by decide +kernel)
theorem marginK_7593 : BoxMarginAt BoxTrial.VBox7593.target (floorOfK 4000 7593 BoxTrial.VBox7593.target) :=
  boxMarginAt_mono marginAt_7593 (by decide +kernel)
open private BoxTrial.VBox7594.whole_ok BoxTrial.VBox7594.node_checks BoxTrial.VBox7594.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7594
/-- archive line 7594: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7594 : BoxMarginAt BoxTrial.VBox7594.target (3/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7594.whole_ok BoxTrial.VBox7594.node_checks (by decide +kernel)
theorem marginK_7594 : BoxMarginAt BoxTrial.VBox7594.target (floorOfK 4000 7594 BoxTrial.VBox7594.target) :=
  boxMarginAt_mono marginAt_7594 (by decide +kernel)
open private BoxTrial.VBox7597.whole_ok BoxTrial.VBox7597.node_checks BoxTrial.VBox7597.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7597
/-- archive line 7597: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7597 : BoxMarginAt BoxTrial.VBox7597.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7597.whole_ok BoxTrial.VBox7597.node_checks (by decide +kernel)
theorem marginK_7597 : BoxMarginAt BoxTrial.VBox7597.target (floorOfK 4000 7597 BoxTrial.VBox7597.target) :=
  boxMarginAt_mono marginAt_7597 (by decide +kernel)
open private BoxTrial.VBox7598.whole_ok BoxTrial.VBox7598.node_checks BoxTrial.VBox7598.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7598
/-- archive line 7598: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7598 : BoxMarginAt BoxTrial.VBox7598.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7598.whole_ok BoxTrial.VBox7598.node_checks (by decide +kernel)
theorem marginK_7598 : BoxMarginAt BoxTrial.VBox7598.target (floorOfK 4000 7598 BoxTrial.VBox7598.target) :=
  boxMarginAt_mono marginAt_7598 (by decide +kernel)
open private BoxTrial.VBox7600.whole_ok BoxTrial.VBox7600.node_checks BoxTrial.VBox7600.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7600
/-- archive line 7600: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7600 : BoxMarginAt BoxTrial.VBox7600.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7600.whole_ok BoxTrial.VBox7600.node_checks (by decide +kernel)
theorem marginK_7600 : BoxMarginAt BoxTrial.VBox7600.target (floorOfK 4000 7600 BoxTrial.VBox7600.target) :=
  boxMarginAt_mono marginAt_7600 (by decide +kernel)
open private BoxTrial.VBox7602.whole_ok BoxTrial.VBox7602.node_checks BoxTrial.VBox7602.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7602
/-- archive line 7602: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7602 : BoxMarginAt BoxTrial.VBox7602.target (19/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7602.whole_ok BoxTrial.VBox7602.node_checks (by decide +kernel)
theorem marginK_7602 : BoxMarginAt BoxTrial.VBox7602.target (floorOfK 4000 7602 BoxTrial.VBox7602.target) :=
  boxMarginAt_mono marginAt_7602 (by decide +kernel)
open private BoxTrial.VBox7603.whole_ok BoxTrial.VBox7603.node_checks BoxTrial.VBox7603.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7603
/-- archive line 7603: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7603 : BoxMarginAt BoxTrial.VBox7603.target (49/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7603.whole_ok BoxTrial.VBox7603.node_checks (by decide +kernel)
theorem marginK_7603 : BoxMarginAt BoxTrial.VBox7603.target (floorOfK 4000 7603 BoxTrial.VBox7603.target) :=
  boxMarginAt_mono marginAt_7603 (by decide +kernel)
open private BoxTrial.VBox7612.whole_ok BoxTrial.VBox7612.node_checks BoxTrial.VBox7612.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7612
/-- archive line 7612: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7612 : BoxMarginAt BoxTrial.VBox7612.target (23/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7612.whole_ok BoxTrial.VBox7612.node_checks (by decide +kernel)
theorem marginK_7612 : BoxMarginAt BoxTrial.VBox7612.target (floorOfK 4000 7612 BoxTrial.VBox7612.target) :=
  boxMarginAt_mono marginAt_7612 (by decide +kernel)
open private BoxTrial.VBox7615.whole_ok BoxTrial.VBox7615.node_checks BoxTrial.VBox7615.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7615
/-- archive line 7615: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7615 : BoxMarginAt BoxTrial.VBox7615.target (31/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7615.whole_ok BoxTrial.VBox7615.node_checks (by decide +kernel)
theorem marginK_7615 : BoxMarginAt BoxTrial.VBox7615.target (floorOfK 4000 7615 BoxTrial.VBox7615.target) :=
  boxMarginAt_mono marginAt_7615 (by decide +kernel)
open private BoxTrial.VBox7616.whole_ok BoxTrial.VBox7616.node_checks BoxTrial.VBox7616.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7616
/-- archive line 7616: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7616 : BoxMarginAt BoxTrial.VBox7616.target (1/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7616.whole_ok BoxTrial.VBox7616.node_checks (by decide +kernel)
theorem marginK_7616 : BoxMarginAt BoxTrial.VBox7616.target (floorOfK 4000 7616 BoxTrial.VBox7616.target) :=
  boxMarginAt_mono marginAt_7616 (by decide +kernel)
open private BoxTrial.VBox7621.whole_ok BoxTrial.VBox7621.node_checks BoxTrial.VBox7621.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7621
/-- archive line 7621: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7621 : BoxMarginAt BoxTrial.VBox7621.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox7621.whole_ok BoxTrial.VBox7621.node_checks (by decide +kernel)
theorem marginK_7621 : BoxMarginAt BoxTrial.VBox7621.target (floorOfK 4000 7621 BoxTrial.VBox7621.target) :=
  boxMarginAt_mono marginAt_7621 (by decide +kernel)
open private BoxTrial.VBox7622.whole_ok BoxTrial.VBox7622.node_checks BoxTrial.VBox7622.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7622
/-- archive line 7622: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7622 : BoxMarginAt BoxTrial.VBox7622.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7622.whole_ok BoxTrial.VBox7622.node_checks (by decide +kernel)
theorem marginK_7622 : BoxMarginAt BoxTrial.VBox7622.target (floorOfK 4000 7622 BoxTrial.VBox7622.target) :=
  boxMarginAt_mono marginAt_7622 (by decide +kernel)
open private BoxTrial.VBox7625.whole_ok BoxTrial.VBox7625.node_checks BoxTrial.VBox7625.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7625
/-- archive line 7625: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7625 : BoxMarginAt BoxTrial.VBox7625.target (19/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7625.whole_ok BoxTrial.VBox7625.node_checks (by decide +kernel)
theorem marginK_7625 : BoxMarginAt BoxTrial.VBox7625.target (floorOfK 4000 7625 BoxTrial.VBox7625.target) :=
  boxMarginAt_mono marginAt_7625 (by decide +kernel)
open private BoxTrial.VBox7626.whole_ok BoxTrial.VBox7626.node_checks BoxTrial.VBox7626.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7626
/-- archive line 7626: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7626 : BoxMarginAt BoxTrial.VBox7626.target (41/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7626.whole_ok BoxTrial.VBox7626.node_checks (by decide +kernel)
theorem marginK_7626 : BoxMarginAt BoxTrial.VBox7626.target (floorOfK 4000 7626 BoxTrial.VBox7626.target) :=
  boxMarginAt_mono marginAt_7626 (by decide +kernel)
open private BoxTrial.VBox7628.whole_ok BoxTrial.VBox7628.node_checks BoxTrial.VBox7628.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7628
/-- archive line 7628: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7628 : BoxMarginAt BoxTrial.VBox7628.target (91/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7628.whole_ok BoxTrial.VBox7628.node_checks (by decide +kernel)
theorem marginK_7628 : BoxMarginAt BoxTrial.VBox7628.target (floorOfK 4000 7628 BoxTrial.VBox7628.target) :=
  boxMarginAt_mono marginAt_7628 (by decide +kernel)
open private BoxTrial.VBox7629.whole_ok BoxTrial.VBox7629.node_checks BoxTrial.VBox7629.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7629
/-- archive line 7629: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7629 : BoxMarginAt BoxTrial.VBox7629.target (1/15625 : ℚ) :=
  valueMarginAt BoxTrial.VBox7629.whole_ok BoxTrial.VBox7629.node_checks (by decide +kernel)
theorem marginK_7629 : BoxMarginAt BoxTrial.VBox7629.target (floorOfK 4000 7629 BoxTrial.VBox7629.target) :=
  boxMarginAt_mono marginAt_7629 (by decide +kernel)
open private BoxTrial.VBox7637.whole_ok BoxTrial.VBox7637.node_checks BoxTrial.VBox7637.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7637
/-- archive line 7637: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7637 : BoxMarginAt BoxTrial.VBox7637.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7637.whole_ok BoxTrial.VBox7637.node_checks (by decide +kernel)
theorem marginK_7637 : BoxMarginAt BoxTrial.VBox7637.target (floorOfK 4000 7637 BoxTrial.VBox7637.target) :=
  boxMarginAt_mono marginAt_7637 (by decide +kernel)
open private BoxTrial.VBox7638.whole_ok BoxTrial.VBox7638.node_checks BoxTrial.VBox7638.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7638
/-- archive line 7638: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7638 : BoxMarginAt BoxTrial.VBox7638.target (23/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7638.whole_ok BoxTrial.VBox7638.node_checks (by decide +kernel)
theorem marginK_7638 : BoxMarginAt BoxTrial.VBox7638.target (floorOfK 4000 7638 BoxTrial.VBox7638.target) :=
  boxMarginAt_mono marginAt_7638 (by decide +kernel)
open private BoxTrial.VBox7645.whole_ok BoxTrial.VBox7645.node_checks BoxTrial.VBox7645.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7645
/-- archive line 7645: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7645 : BoxMarginAt BoxTrial.VBox7645.target (41/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7645.whole_ok BoxTrial.VBox7645.node_checks (by decide +kernel)
theorem marginK_7645 : BoxMarginAt BoxTrial.VBox7645.target (floorOfK 4000 7645 BoxTrial.VBox7645.target) :=
  boxMarginAt_mono marginAt_7645 (by decide +kernel)
open private BoxTrial.VBox7646.whole_ok BoxTrial.VBox7646.node_checks BoxTrial.VBox7646.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7646
/-- archive line 7646: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7646 : BoxMarginAt BoxTrial.VBox7646.target (31/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7646.whole_ok BoxTrial.VBox7646.node_checks (by decide +kernel)
theorem marginK_7646 : BoxMarginAt BoxTrial.VBox7646.target (floorOfK 4000 7646 BoxTrial.VBox7646.target) :=
  boxMarginAt_mono marginAt_7646 (by decide +kernel)
open private BoxTrial.VBox7653.whole_ok BoxTrial.VBox7653.node_checks BoxTrial.VBox7653.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7653
/-- archive line 7653: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7653 : BoxMarginAt BoxTrial.VBox7653.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7653.whole_ok BoxTrial.VBox7653.node_checks (by decide +kernel)
theorem marginK_7653 : BoxMarginAt BoxTrial.VBox7653.target (floorOfK 4000 7653 BoxTrial.VBox7653.target) :=
  boxMarginAt_mono marginAt_7653 (by decide +kernel)
open private BoxTrial.VBox7656.whole_ok BoxTrial.VBox7656.node_checks BoxTrial.VBox7656.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7656
/-- archive line 7656: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7656 : BoxMarginAt BoxTrial.VBox7656.target (17/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7656.whole_ok BoxTrial.VBox7656.node_checks (by decide +kernel)
theorem marginK_7656 : BoxMarginAt BoxTrial.VBox7656.target (floorOfK 4000 7656 BoxTrial.VBox7656.target) :=
  boxMarginAt_mono marginAt_7656 (by decide +kernel)
open private BoxTrial.VBox7662.whole_ok BoxTrial.VBox7662.node_checks BoxTrial.VBox7662.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7662
/-- archive line 7662: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7662 : BoxMarginAt BoxTrial.VBox7662.target (7/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7662.whole_ok BoxTrial.VBox7662.node_checks (by decide +kernel)
theorem marginK_7662 : BoxMarginAt BoxTrial.VBox7662.target (floorOfK 4000 7662 BoxTrial.VBox7662.target) :=
  boxMarginAt_mono marginAt_7662 (by decide +kernel)
open private BoxTrial.VBox7663.whole_ok BoxTrial.VBox7663.node_checks BoxTrial.VBox7663.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7663
/-- archive line 7663: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7663 : BoxMarginAt BoxTrial.VBox7663.target (17/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7663.whole_ok BoxTrial.VBox7663.node_checks (by decide +kernel)
theorem marginK_7663 : BoxMarginAt BoxTrial.VBox7663.target (floorOfK 4000 7663 BoxTrial.VBox7663.target) :=
  boxMarginAt_mono marginAt_7663 (by decide +kernel)
open private BoxTrial.VBox7667.whole_ok BoxTrial.VBox7667.node_checks BoxTrial.VBox7667.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7667
/-- archive line 7667: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7667 : BoxMarginAt BoxTrial.VBox7667.target (9/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7667.whole_ok BoxTrial.VBox7667.node_checks (by decide +kernel)
theorem marginK_7667 : BoxMarginAt BoxTrial.VBox7667.target (floorOfK 4000 7667 BoxTrial.VBox7667.target) :=
  boxMarginAt_mono marginAt_7667 (by decide +kernel)
open private BoxTrial.VBox7670.whole_ok BoxTrial.VBox7670.node_checks BoxTrial.VBox7670.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7670
/-- archive line 7670: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7670 : BoxMarginAt BoxTrial.VBox7670.target (11/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7670.whole_ok BoxTrial.VBox7670.node_checks (by decide +kernel)
theorem marginK_7670 : BoxMarginAt BoxTrial.VBox7670.target (floorOfK 4000 7670 BoxTrial.VBox7670.target) :=
  boxMarginAt_mono marginAt_7670 (by decide +kernel)
open private BoxTrial.VBox7674.whole_ok BoxTrial.VBox7674.node_checks BoxTrial.VBox7674.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7674
/-- archive line 7674: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7674 : BoxMarginAt BoxTrial.VBox7674.target (1/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7674.whole_ok BoxTrial.VBox7674.node_checks (by decide +kernel)
theorem marginK_7674 : BoxMarginAt BoxTrial.VBox7674.target (floorOfK 4000 7674 BoxTrial.VBox7674.target) :=
  boxMarginAt_mono marginAt_7674 (by decide +kernel)
open private BoxTrial.VBox7677.whole_ok BoxTrial.VBox7677.node_checks BoxTrial.VBox7677.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7677
/-- archive line 7677: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7677 : BoxMarginAt BoxTrial.VBox7677.target (7/2500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7677.whole_ok BoxTrial.VBox7677.node_checks (by decide +kernel)
theorem marginK_7677 : BoxMarginAt BoxTrial.VBox7677.target (floorOfK 4000 7677 BoxTrial.VBox7677.target) :=
  boxMarginAt_mono marginAt_7677 (by decide +kernel)
open private BoxTrial.VBox7683.whole_ok BoxTrial.VBox7683.node_checks BoxTrial.VBox7683.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7683
/-- archive line 7683: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7683 : BoxMarginAt BoxTrial.VBox7683.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7683.whole_ok BoxTrial.VBox7683.node_checks (by decide +kernel)
theorem marginK_7683 : BoxMarginAt BoxTrial.VBox7683.target (floorOfK 4000 7683 BoxTrial.VBox7683.target) :=
  boxMarginAt_mono marginAt_7683 (by decide +kernel)
open private BoxTrial.VBox7684.whole_ok BoxTrial.VBox7684.node_checks BoxTrial.VBox7684.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7684
/-- archive line 7684: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7684 : BoxMarginAt BoxTrial.VBox7684.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7684.whole_ok BoxTrial.VBox7684.node_checks (by decide +kernel)
theorem marginK_7684 : BoxMarginAt BoxTrial.VBox7684.target (floorOfK 4000 7684 BoxTrial.VBox7684.target) :=
  boxMarginAt_mono marginAt_7684 (by decide +kernel)
open private BoxTrial.VBox7686.whole_ok BoxTrial.VBox7686.node_checks BoxTrial.VBox7686.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7686
/-- archive line 7686: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7686 : BoxMarginAt BoxTrial.VBox7686.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7686.whole_ok BoxTrial.VBox7686.node_checks (by decide +kernel)
theorem marginK_7686 : BoxMarginAt BoxTrial.VBox7686.target (floorOfK 4000 7686 BoxTrial.VBox7686.target) :=
  boxMarginAt_mono marginAt_7686 (by decide +kernel)
open private BoxTrial.VBox7687.whole_ok BoxTrial.VBox7687.node_checks BoxTrial.VBox7687.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7687
/-- archive line 7687: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7687 : BoxMarginAt BoxTrial.VBox7687.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7687.whole_ok BoxTrial.VBox7687.node_checks (by decide +kernel)
theorem marginK_7687 : BoxMarginAt BoxTrial.VBox7687.target (floorOfK 4000 7687 BoxTrial.VBox7687.target) :=
  boxMarginAt_mono marginAt_7687 (by decide +kernel)
open private BoxTrial.VBox7691.whole_ok BoxTrial.VBox7691.node_checks BoxTrial.VBox7691.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7691
/-- archive line 7691: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7691 : BoxMarginAt BoxTrial.VBox7691.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7691.whole_ok BoxTrial.VBox7691.node_checks (by decide +kernel)
theorem marginK_7691 : BoxMarginAt BoxTrial.VBox7691.target (floorOfK 4000 7691 BoxTrial.VBox7691.target) :=
  boxMarginAt_mono marginAt_7691 (by decide +kernel)
open private BoxTrial.VBox7692.whole_ok BoxTrial.VBox7692.node_checks BoxTrial.VBox7692.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7692
/-- archive line 7692: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7692 : BoxMarginAt BoxTrial.VBox7692.target (1/31250 : ℚ) :=
  valueMarginAt BoxTrial.VBox7692.whole_ok BoxTrial.VBox7692.node_checks (by decide +kernel)
theorem marginK_7692 : BoxMarginAt BoxTrial.VBox7692.target (floorOfK 4000 7692 BoxTrial.VBox7692.target) :=
  boxMarginAt_mono marginAt_7692 (by decide +kernel)
open private BoxTrial.VBox7694.whole_ok BoxTrial.VBox7694.node_checks BoxTrial.VBox7694.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7694
/-- archive line 7694: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7694 : BoxMarginAt BoxTrial.VBox7694.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7694.whole_ok BoxTrial.VBox7694.node_checks (by decide +kernel)
theorem marginK_7694 : BoxMarginAt BoxTrial.VBox7694.target (floorOfK 4000 7694 BoxTrial.VBox7694.target) :=
  boxMarginAt_mono marginAt_7694 (by decide +kernel)
open private BoxTrial.VBox7698.whole_ok BoxTrial.VBox7698.node_checks BoxTrial.VBox7698.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7698
/-- archive line 7698: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7698 : BoxMarginAt BoxTrial.VBox7698.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7698.whole_ok BoxTrial.VBox7698.node_checks (by decide +kernel)
theorem marginK_7698 : BoxMarginAt BoxTrial.VBox7698.target (floorOfK 4000 7698 BoxTrial.VBox7698.target) :=
  boxMarginAt_mono marginAt_7698 (by decide +kernel)
open private BoxTrial.VBox7699.whole_ok BoxTrial.VBox7699.node_checks BoxTrial.VBox7699.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7699
/-- archive line 7699: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7699 : BoxMarginAt BoxTrial.VBox7699.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7699.whole_ok BoxTrial.VBox7699.node_checks (by decide +kernel)
theorem marginK_7699 : BoxMarginAt BoxTrial.VBox7699.target (floorOfK 4000 7699 BoxTrial.VBox7699.target) :=
  boxMarginAt_mono marginAt_7699 (by decide +kernel)
open private BoxTrial.VBox7701.whole_ok BoxTrial.VBox7701.node_checks BoxTrial.VBox7701.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7701
/-- archive line 7701: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7701 : BoxMarginAt BoxTrial.VBox7701.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7701.whole_ok BoxTrial.VBox7701.node_checks (by decide +kernel)
theorem marginK_7701 : BoxMarginAt BoxTrial.VBox7701.target (floorOfK 4000 7701 BoxTrial.VBox7701.target) :=
  boxMarginAt_mono marginAt_7701 (by decide +kernel)
open private BoxTrial.VBox7702.whole_ok BoxTrial.VBox7702.node_checks BoxTrial.VBox7702.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7702
/-- archive line 7702: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7702 : BoxMarginAt BoxTrial.VBox7702.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7702.whole_ok BoxTrial.VBox7702.node_checks (by decide +kernel)
theorem marginK_7702 : BoxMarginAt BoxTrial.VBox7702.target (floorOfK 4000 7702 BoxTrial.VBox7702.target) :=
  boxMarginAt_mono marginAt_7702 (by decide +kernel)
open private BoxTrial.VBox7706.whole_ok BoxTrial.VBox7706.node_checks BoxTrial.VBox7706.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7706
/-- archive line 7706: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7706 : BoxMarginAt BoxTrial.VBox7706.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7706.whole_ok BoxTrial.VBox7706.node_checks (by decide +kernel)
theorem marginK_7706 : BoxMarginAt BoxTrial.VBox7706.target (floorOfK 4000 7706 BoxTrial.VBox7706.target) :=
  boxMarginAt_mono marginAt_7706 (by decide +kernel)
open private BoxTrial.VBox7707.whole_ok BoxTrial.VBox7707.node_checks BoxTrial.VBox7707.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7707
/-- archive line 7707: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7707 : BoxMarginAt BoxTrial.VBox7707.target (19/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7707.whole_ok BoxTrial.VBox7707.node_checks (by decide +kernel)
theorem marginK_7707 : BoxMarginAt BoxTrial.VBox7707.target (floorOfK 4000 7707 BoxTrial.VBox7707.target) :=
  boxMarginAt_mono marginAt_7707 (by decide +kernel)
end BoxTrial.VAt_c056
