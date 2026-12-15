import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4659
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4661
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4663
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4664
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4667
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4669
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4670
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4673
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4674
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4676
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4677
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4682
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4683
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4685
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4686
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4689
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4690
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4692
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4693
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4697
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4698
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4700
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4702
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4703
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4706
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4707
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4709
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4711
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4719
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4720
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4722
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4723
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4726
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4727
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4729
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4730
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4734
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4736
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4737
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4739
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4743
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4750
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4751
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4753
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4757
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4766
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4767
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4769
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4770
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4773
namespace BoxTrial.VAt_c033
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox4659.whole_ok BoxTrial.VBox4659.node_checks BoxTrial.VBox4659.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4659
/-- archive line 4659: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4659 : BoxMarginAt BoxTrial.VBox4659.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4659.whole_ok BoxTrial.VBox4659.node_checks (by decide +kernel)
theorem marginK_4659 : BoxMarginAt BoxTrial.VBox4659.target (floorOfK 4000 4659 BoxTrial.VBox4659.target) :=
  boxMarginAt_mono marginAt_4659 (by decide +kernel)
open private BoxTrial.VBox4661.whole_ok BoxTrial.VBox4661.node_checks BoxTrial.VBox4661.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4661
/-- archive line 4661: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4661 : BoxMarginAt BoxTrial.VBox4661.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4661.whole_ok BoxTrial.VBox4661.node_checks (by decide +kernel)
theorem marginK_4661 : BoxMarginAt BoxTrial.VBox4661.target (floorOfK 4000 4661 BoxTrial.VBox4661.target) :=
  boxMarginAt_mono marginAt_4661 (by decide +kernel)
open private BoxTrial.VBox4663.whole_ok BoxTrial.VBox4663.node_checks BoxTrial.VBox4663.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4663
/-- archive line 4663: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4663 : BoxMarginAt BoxTrial.VBox4663.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4663.whole_ok BoxTrial.VBox4663.node_checks (by decide +kernel)
theorem marginK_4663 : BoxMarginAt BoxTrial.VBox4663.target (floorOfK 4000 4663 BoxTrial.VBox4663.target) :=
  boxMarginAt_mono marginAt_4663 (by decide +kernel)
open private BoxTrial.VBox4664.whole_ok BoxTrial.VBox4664.node_checks BoxTrial.VBox4664.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4664
/-- archive line 4664: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4664 : BoxMarginAt BoxTrial.VBox4664.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox4664.whole_ok BoxTrial.VBox4664.node_checks (by decide +kernel)
theorem marginK_4664 : BoxMarginAt BoxTrial.VBox4664.target (floorOfK 4000 4664 BoxTrial.VBox4664.target) :=
  boxMarginAt_mono marginAt_4664 (by decide +kernel)
open private BoxTrial.VBox4667.whole_ok BoxTrial.VBox4667.node_checks BoxTrial.VBox4667.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4667
/-- archive line 4667: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4667 : BoxMarginAt BoxTrial.VBox4667.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4667.whole_ok BoxTrial.VBox4667.node_checks (by decide +kernel)
theorem marginK_4667 : BoxMarginAt BoxTrial.VBox4667.target (floorOfK 4000 4667 BoxTrial.VBox4667.target) :=
  boxMarginAt_mono marginAt_4667 (by decide +kernel)
open private BoxTrial.VBox4669.whole_ok BoxTrial.VBox4669.node_checks BoxTrial.VBox4669.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4669
/-- archive line 4669: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4669 : BoxMarginAt BoxTrial.VBox4669.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4669.whole_ok BoxTrial.VBox4669.node_checks (by decide +kernel)
theorem marginK_4669 : BoxMarginAt BoxTrial.VBox4669.target (floorOfK 4000 4669 BoxTrial.VBox4669.target) :=
  boxMarginAt_mono marginAt_4669 (by decide +kernel)
open private BoxTrial.VBox4670.whole_ok BoxTrial.VBox4670.node_checks BoxTrial.VBox4670.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4670
/-- archive line 4670: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4670 : BoxMarginAt BoxTrial.VBox4670.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4670.whole_ok BoxTrial.VBox4670.node_checks (by decide +kernel)
theorem marginK_4670 : BoxMarginAt BoxTrial.VBox4670.target (floorOfK 4000 4670 BoxTrial.VBox4670.target) :=
  boxMarginAt_mono marginAt_4670 (by decide +kernel)
open private BoxTrial.VBox4673.whole_ok BoxTrial.VBox4673.node_checks BoxTrial.VBox4673.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4673
/-- archive line 4673: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4673 : BoxMarginAt BoxTrial.VBox4673.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4673.whole_ok BoxTrial.VBox4673.node_checks (by decide +kernel)
theorem marginK_4673 : BoxMarginAt BoxTrial.VBox4673.target (floorOfK 4000 4673 BoxTrial.VBox4673.target) :=
  boxMarginAt_mono marginAt_4673 (by decide +kernel)
open private BoxTrial.VBox4674.whole_ok BoxTrial.VBox4674.node_checks BoxTrial.VBox4674.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4674
/-- archive line 4674: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4674 : BoxMarginAt BoxTrial.VBox4674.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4674.whole_ok BoxTrial.VBox4674.node_checks (by decide +kernel)
theorem marginK_4674 : BoxMarginAt BoxTrial.VBox4674.target (floorOfK 4000 4674 BoxTrial.VBox4674.target) :=
  boxMarginAt_mono marginAt_4674 (by decide +kernel)
open private BoxTrial.VBox4676.whole_ok BoxTrial.VBox4676.node_checks BoxTrial.VBox4676.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4676
/-- archive line 4676: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4676 : BoxMarginAt BoxTrial.VBox4676.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4676.whole_ok BoxTrial.VBox4676.node_checks (by decide +kernel)
theorem marginK_4676 : BoxMarginAt BoxTrial.VBox4676.target (floorOfK 4000 4676 BoxTrial.VBox4676.target) :=
  boxMarginAt_mono marginAt_4676 (by decide +kernel)
open private BoxTrial.VBox4677.whole_ok BoxTrial.VBox4677.node_checks BoxTrial.VBox4677.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4677
/-- archive line 4677: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4677 : BoxMarginAt BoxTrial.VBox4677.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4677.whole_ok BoxTrial.VBox4677.node_checks (by decide +kernel)
theorem marginK_4677 : BoxMarginAt BoxTrial.VBox4677.target (floorOfK 4000 4677 BoxTrial.VBox4677.target) :=
  boxMarginAt_mono marginAt_4677 (by decide +kernel)
open private BoxTrial.VBox4682.whole_ok BoxTrial.VBox4682.node_checks BoxTrial.VBox4682.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4682
/-- archive line 4682: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4682 : BoxMarginAt BoxTrial.VBox4682.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4682.whole_ok BoxTrial.VBox4682.node_checks (by decide +kernel)
theorem marginK_4682 : BoxMarginAt BoxTrial.VBox4682.target (floorOfK 4000 4682 BoxTrial.VBox4682.target) :=
  boxMarginAt_mono marginAt_4682 (by decide +kernel)
open private BoxTrial.VBox4683.whole_ok BoxTrial.VBox4683.node_checks BoxTrial.VBox4683.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4683
/-- archive line 4683: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4683 : BoxMarginAt BoxTrial.VBox4683.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4683.whole_ok BoxTrial.VBox4683.node_checks (by decide +kernel)
theorem marginK_4683 : BoxMarginAt BoxTrial.VBox4683.target (floorOfK 4000 4683 BoxTrial.VBox4683.target) :=
  boxMarginAt_mono marginAt_4683 (by decide +kernel)
open private BoxTrial.VBox4685.whole_ok BoxTrial.VBox4685.node_checks BoxTrial.VBox4685.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4685
/-- archive line 4685: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4685 : BoxMarginAt BoxTrial.VBox4685.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4685.whole_ok BoxTrial.VBox4685.node_checks (by decide +kernel)
theorem marginK_4685 : BoxMarginAt BoxTrial.VBox4685.target (floorOfK 4000 4685 BoxTrial.VBox4685.target) :=
  boxMarginAt_mono marginAt_4685 (by decide +kernel)
open private BoxTrial.VBox4686.whole_ok BoxTrial.VBox4686.node_checks BoxTrial.VBox4686.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4686
/-- archive line 4686: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4686 : BoxMarginAt BoxTrial.VBox4686.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4686.whole_ok BoxTrial.VBox4686.node_checks (by decide +kernel)
theorem marginK_4686 : BoxMarginAt BoxTrial.VBox4686.target (floorOfK 4000 4686 BoxTrial.VBox4686.target) :=
  boxMarginAt_mono marginAt_4686 (by decide +kernel)
open private BoxTrial.VBox4689.whole_ok BoxTrial.VBox4689.node_checks BoxTrial.VBox4689.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4689
/-- archive line 4689: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4689 : BoxMarginAt BoxTrial.VBox4689.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4689.whole_ok BoxTrial.VBox4689.node_checks (by decide +kernel)
theorem marginK_4689 : BoxMarginAt BoxTrial.VBox4689.target (floorOfK 4000 4689 BoxTrial.VBox4689.target) :=
  boxMarginAt_mono marginAt_4689 (by decide +kernel)
open private BoxTrial.VBox4690.whole_ok BoxTrial.VBox4690.node_checks BoxTrial.VBox4690.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4690
/-- archive line 4690: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4690 : BoxMarginAt BoxTrial.VBox4690.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4690.whole_ok BoxTrial.VBox4690.node_checks (by decide +kernel)
theorem marginK_4690 : BoxMarginAt BoxTrial.VBox4690.target (floorOfK 4000 4690 BoxTrial.VBox4690.target) :=
  boxMarginAt_mono marginAt_4690 (by decide +kernel)
open private BoxTrial.VBox4692.whole_ok BoxTrial.VBox4692.node_checks BoxTrial.VBox4692.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4692
/-- archive line 4692: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4692 : BoxMarginAt BoxTrial.VBox4692.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4692.whole_ok BoxTrial.VBox4692.node_checks (by decide +kernel)
theorem marginK_4692 : BoxMarginAt BoxTrial.VBox4692.target (floorOfK 4000 4692 BoxTrial.VBox4692.target) :=
  boxMarginAt_mono marginAt_4692 (by decide +kernel)
open private BoxTrial.VBox4693.whole_ok BoxTrial.VBox4693.node_checks BoxTrial.VBox4693.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4693
/-- archive line 4693: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4693 : BoxMarginAt BoxTrial.VBox4693.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4693.whole_ok BoxTrial.VBox4693.node_checks (by decide +kernel)
theorem marginK_4693 : BoxMarginAt BoxTrial.VBox4693.target (floorOfK 4000 4693 BoxTrial.VBox4693.target) :=
  boxMarginAt_mono marginAt_4693 (by decide +kernel)
open private BoxTrial.VBox4697.whole_ok BoxTrial.VBox4697.node_checks BoxTrial.VBox4697.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4697
/-- archive line 4697: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4697 : BoxMarginAt BoxTrial.VBox4697.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4697.whole_ok BoxTrial.VBox4697.node_checks (by decide +kernel)
theorem marginK_4697 : BoxMarginAt BoxTrial.VBox4697.target (floorOfK 4000 4697 BoxTrial.VBox4697.target) :=
  boxMarginAt_mono marginAt_4697 (by decide +kernel)
open private BoxTrial.VBox4698.whole_ok BoxTrial.VBox4698.node_checks BoxTrial.VBox4698.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4698
/-- archive line 4698: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4698 : BoxMarginAt BoxTrial.VBox4698.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4698.whole_ok BoxTrial.VBox4698.node_checks (by decide +kernel)
theorem marginK_4698 : BoxMarginAt BoxTrial.VBox4698.target (floorOfK 4000 4698 BoxTrial.VBox4698.target) :=
  boxMarginAt_mono marginAt_4698 (by decide +kernel)
open private BoxTrial.VBox4700.whole_ok BoxTrial.VBox4700.node_checks BoxTrial.VBox4700.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4700
/-- archive line 4700: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4700 : BoxMarginAt BoxTrial.VBox4700.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4700.whole_ok BoxTrial.VBox4700.node_checks (by decide +kernel)
theorem marginK_4700 : BoxMarginAt BoxTrial.VBox4700.target (floorOfK 4000 4700 BoxTrial.VBox4700.target) :=
  boxMarginAt_mono marginAt_4700 (by decide +kernel)
open private BoxTrial.VBox4702.whole_ok BoxTrial.VBox4702.node_checks BoxTrial.VBox4702.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4702
/-- archive line 4702: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4702 : BoxMarginAt BoxTrial.VBox4702.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4702.whole_ok BoxTrial.VBox4702.node_checks (by decide +kernel)
theorem marginK_4702 : BoxMarginAt BoxTrial.VBox4702.target (floorOfK 4000 4702 BoxTrial.VBox4702.target) :=
  boxMarginAt_mono marginAt_4702 (by decide +kernel)
open private BoxTrial.VBox4703.whole_ok BoxTrial.VBox4703.node_checks BoxTrial.VBox4703.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4703
/-- archive line 4703: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4703 : BoxMarginAt BoxTrial.VBox4703.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox4703.whole_ok BoxTrial.VBox4703.node_checks (by decide +kernel)
theorem marginK_4703 : BoxMarginAt BoxTrial.VBox4703.target (floorOfK 4000 4703 BoxTrial.VBox4703.target) :=
  boxMarginAt_mono marginAt_4703 (by decide +kernel)
open private BoxTrial.VBox4706.whole_ok BoxTrial.VBox4706.node_checks BoxTrial.VBox4706.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4706
/-- archive line 4706: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4706 : BoxMarginAt BoxTrial.VBox4706.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4706.whole_ok BoxTrial.VBox4706.node_checks (by decide +kernel)
theorem marginK_4706 : BoxMarginAt BoxTrial.VBox4706.target (floorOfK 4000 4706 BoxTrial.VBox4706.target) :=
  boxMarginAt_mono marginAt_4706 (by decide +kernel)
open private BoxTrial.VBox4707.whole_ok BoxTrial.VBox4707.node_checks BoxTrial.VBox4707.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4707
/-- archive line 4707: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4707 : BoxMarginAt BoxTrial.VBox4707.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox4707.whole_ok BoxTrial.VBox4707.node_checks (by decide +kernel)
theorem marginK_4707 : BoxMarginAt BoxTrial.VBox4707.target (floorOfK 4000 4707 BoxTrial.VBox4707.target) :=
  boxMarginAt_mono marginAt_4707 (by decide +kernel)
open private BoxTrial.VBox4709.whole_ok BoxTrial.VBox4709.node_checks BoxTrial.VBox4709.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4709
/-- archive line 4709: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4709 : BoxMarginAt BoxTrial.VBox4709.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4709.whole_ok BoxTrial.VBox4709.node_checks (by decide +kernel)
theorem marginK_4709 : BoxMarginAt BoxTrial.VBox4709.target (floorOfK 4000 4709 BoxTrial.VBox4709.target) :=
  boxMarginAt_mono marginAt_4709 (by decide +kernel)
open private BoxTrial.VBox4711.whole_ok BoxTrial.VBox4711.node_checks BoxTrial.VBox4711.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4711
/-- archive line 4711: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4711 : BoxMarginAt BoxTrial.VBox4711.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4711.whole_ok BoxTrial.VBox4711.node_checks (by decide +kernel)
theorem marginK_4711 : BoxMarginAt BoxTrial.VBox4711.target (floorOfK 4000 4711 BoxTrial.VBox4711.target) :=
  boxMarginAt_mono marginAt_4711 (by decide +kernel)
open private BoxTrial.VBox4719.whole_ok BoxTrial.VBox4719.node_checks BoxTrial.VBox4719.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4719
/-- archive line 4719: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4719 : BoxMarginAt BoxTrial.VBox4719.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox4719.whole_ok BoxTrial.VBox4719.node_checks (by decide +kernel)
theorem marginK_4719 : BoxMarginAt BoxTrial.VBox4719.target (floorOfK 4000 4719 BoxTrial.VBox4719.target) :=
  boxMarginAt_mono marginAt_4719 (by decide +kernel)
open private BoxTrial.VBox4720.whole_ok BoxTrial.VBox4720.node_checks BoxTrial.VBox4720.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4720
/-- archive line 4720: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4720 : BoxMarginAt BoxTrial.VBox4720.target (53/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4720.whole_ok BoxTrial.VBox4720.node_checks (by decide +kernel)
theorem marginK_4720 : BoxMarginAt BoxTrial.VBox4720.target (floorOfK 4000 4720 BoxTrial.VBox4720.target) :=
  boxMarginAt_mono marginAt_4720 (by decide +kernel)
open private BoxTrial.VBox4722.whole_ok BoxTrial.VBox4722.node_checks BoxTrial.VBox4722.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4722
/-- archive line 4722: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4722 : BoxMarginAt BoxTrial.VBox4722.target (11/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4722.whole_ok BoxTrial.VBox4722.node_checks (by decide +kernel)
theorem marginK_4722 : BoxMarginAt BoxTrial.VBox4722.target (floorOfK 4000 4722 BoxTrial.VBox4722.target) :=
  boxMarginAt_mono marginAt_4722 (by decide +kernel)
open private BoxTrial.VBox4723.whole_ok BoxTrial.VBox4723.node_checks BoxTrial.VBox4723.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4723
/-- archive line 4723: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4723 : BoxMarginAt BoxTrial.VBox4723.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4723.whole_ok BoxTrial.VBox4723.node_checks (by decide +kernel)
theorem marginK_4723 : BoxMarginAt BoxTrial.VBox4723.target (floorOfK 4000 4723 BoxTrial.VBox4723.target) :=
  boxMarginAt_mono marginAt_4723 (by decide +kernel)
open private BoxTrial.VBox4726.whole_ok BoxTrial.VBox4726.node_checks BoxTrial.VBox4726.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4726
/-- archive line 4726: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4726 : BoxMarginAt BoxTrial.VBox4726.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox4726.whole_ok BoxTrial.VBox4726.node_checks (by decide +kernel)
theorem marginK_4726 : BoxMarginAt BoxTrial.VBox4726.target (floorOfK 4000 4726 BoxTrial.VBox4726.target) :=
  boxMarginAt_mono marginAt_4726 (by decide +kernel)
open private BoxTrial.VBox4727.whole_ok BoxTrial.VBox4727.node_checks BoxTrial.VBox4727.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4727
/-- archive line 4727: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4727 : BoxMarginAt BoxTrial.VBox4727.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4727.whole_ok BoxTrial.VBox4727.node_checks (by decide +kernel)
theorem marginK_4727 : BoxMarginAt BoxTrial.VBox4727.target (floorOfK 4000 4727 BoxTrial.VBox4727.target) :=
  boxMarginAt_mono marginAt_4727 (by decide +kernel)
open private BoxTrial.VBox4729.whole_ok BoxTrial.VBox4729.node_checks BoxTrial.VBox4729.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4729
/-- archive line 4729: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4729 : BoxMarginAt BoxTrial.VBox4729.target (11/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4729.whole_ok BoxTrial.VBox4729.node_checks (by decide +kernel)
theorem marginK_4729 : BoxMarginAt BoxTrial.VBox4729.target (floorOfK 4000 4729 BoxTrial.VBox4729.target) :=
  boxMarginAt_mono marginAt_4729 (by decide +kernel)
open private BoxTrial.VBox4730.whole_ok BoxTrial.VBox4730.node_checks BoxTrial.VBox4730.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4730
/-- archive line 4730: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4730 : BoxMarginAt BoxTrial.VBox4730.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4730.whole_ok BoxTrial.VBox4730.node_checks (by decide +kernel)
theorem marginK_4730 : BoxMarginAt BoxTrial.VBox4730.target (floorOfK 4000 4730 BoxTrial.VBox4730.target) :=
  boxMarginAt_mono marginAt_4730 (by decide +kernel)
open private BoxTrial.VBox4734.whole_ok BoxTrial.VBox4734.node_checks BoxTrial.VBox4734.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4734
/-- archive line 4734: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4734 : BoxMarginAt BoxTrial.VBox4734.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4734.whole_ok BoxTrial.VBox4734.node_checks (by decide +kernel)
theorem marginK_4734 : BoxMarginAt BoxTrial.VBox4734.target (floorOfK 4000 4734 BoxTrial.VBox4734.target) :=
  boxMarginAt_mono marginAt_4734 (by decide +kernel)
open private BoxTrial.VBox4736.whole_ok BoxTrial.VBox4736.node_checks BoxTrial.VBox4736.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4736
/-- archive line 4736: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4736 : BoxMarginAt BoxTrial.VBox4736.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4736.whole_ok BoxTrial.VBox4736.node_checks (by decide +kernel)
theorem marginK_4736 : BoxMarginAt BoxTrial.VBox4736.target (floorOfK 4000 4736 BoxTrial.VBox4736.target) :=
  boxMarginAt_mono marginAt_4736 (by decide +kernel)
open private BoxTrial.VBox4737.whole_ok BoxTrial.VBox4737.node_checks BoxTrial.VBox4737.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4737
/-- archive line 4737: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4737 : BoxMarginAt BoxTrial.VBox4737.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4737.whole_ok BoxTrial.VBox4737.node_checks (by decide +kernel)
theorem marginK_4737 : BoxMarginAt BoxTrial.VBox4737.target (floorOfK 4000 4737 BoxTrial.VBox4737.target) :=
  boxMarginAt_mono marginAt_4737 (by decide +kernel)
open private BoxTrial.VBox4739.whole_ok BoxTrial.VBox4739.node_checks BoxTrial.VBox4739.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4739
/-- archive line 4739: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4739 : BoxMarginAt BoxTrial.VBox4739.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4739.whole_ok BoxTrial.VBox4739.node_checks (by decide +kernel)
theorem marginK_4739 : BoxMarginAt BoxTrial.VBox4739.target (floorOfK 4000 4739 BoxTrial.VBox4739.target) :=
  boxMarginAt_mono marginAt_4739 (by decide +kernel)
open private BoxTrial.VBox4743.whole_ok BoxTrial.VBox4743.node_checks BoxTrial.VBox4743.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4743
/-- archive line 4743: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4743 : BoxMarginAt BoxTrial.VBox4743.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4743.whole_ok BoxTrial.VBox4743.node_checks (by decide +kernel)
theorem marginK_4743 : BoxMarginAt BoxTrial.VBox4743.target (floorOfK 4000 4743 BoxTrial.VBox4743.target) :=
  boxMarginAt_mono marginAt_4743 (by decide +kernel)
open private BoxTrial.VBox4750.whole_ok BoxTrial.VBox4750.node_checks BoxTrial.VBox4750.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4750
/-- archive line 4750: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4750 : BoxMarginAt BoxTrial.VBox4750.target (7/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4750.whole_ok BoxTrial.VBox4750.node_checks (by decide +kernel)
theorem marginK_4750 : BoxMarginAt BoxTrial.VBox4750.target (floorOfK 4000 4750 BoxTrial.VBox4750.target) :=
  boxMarginAt_mono marginAt_4750 (by decide +kernel)
open private BoxTrial.VBox4751.whole_ok BoxTrial.VBox4751.node_checks BoxTrial.VBox4751.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4751
/-- archive line 4751: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4751 : BoxMarginAt BoxTrial.VBox4751.target (29/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4751.whole_ok BoxTrial.VBox4751.node_checks (by decide +kernel)
theorem marginK_4751 : BoxMarginAt BoxTrial.VBox4751.target (floorOfK 4000 4751 BoxTrial.VBox4751.target) :=
  boxMarginAt_mono marginAt_4751 (by decide +kernel)
open private BoxTrial.VBox4753.whole_ok BoxTrial.VBox4753.node_checks BoxTrial.VBox4753.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4753
/-- archive line 4753: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4753 : BoxMarginAt BoxTrial.VBox4753.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox4753.whole_ok BoxTrial.VBox4753.node_checks (by decide +kernel)
theorem marginK_4753 : BoxMarginAt BoxTrial.VBox4753.target (floorOfK 4000 4753 BoxTrial.VBox4753.target) :=
  boxMarginAt_mono marginAt_4753 (by decide +kernel)
open private BoxTrial.VBox4757.whole_ok BoxTrial.VBox4757.node_checks BoxTrial.VBox4757.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4757
/-- archive line 4757: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4757 : BoxMarginAt BoxTrial.VBox4757.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4757.whole_ok BoxTrial.VBox4757.node_checks (by decide +kernel)
theorem marginK_4757 : BoxMarginAt BoxTrial.VBox4757.target (floorOfK 4000 4757 BoxTrial.VBox4757.target) :=
  boxMarginAt_mono marginAt_4757 (by decide +kernel)
open private BoxTrial.VBox4766.whole_ok BoxTrial.VBox4766.node_checks BoxTrial.VBox4766.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4766
/-- archive line 4766: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4766 : BoxMarginAt BoxTrial.VBox4766.target (11/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4766.whole_ok BoxTrial.VBox4766.node_checks (by decide +kernel)
theorem marginK_4766 : BoxMarginAt BoxTrial.VBox4766.target (floorOfK 4000 4766 BoxTrial.VBox4766.target) :=
  boxMarginAt_mono marginAt_4766 (by decide +kernel)
open private BoxTrial.VBox4767.whole_ok BoxTrial.VBox4767.node_checks BoxTrial.VBox4767.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4767
/-- archive line 4767: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4767 : BoxMarginAt BoxTrial.VBox4767.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4767.whole_ok BoxTrial.VBox4767.node_checks (by decide +kernel)
theorem marginK_4767 : BoxMarginAt BoxTrial.VBox4767.target (floorOfK 4000 4767 BoxTrial.VBox4767.target) :=
  boxMarginAt_mono marginAt_4767 (by decide +kernel)
open private BoxTrial.VBox4769.whole_ok BoxTrial.VBox4769.node_checks BoxTrial.VBox4769.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4769
/-- archive line 4769: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4769 : BoxMarginAt BoxTrial.VBox4769.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4769.whole_ok BoxTrial.VBox4769.node_checks (by decide +kernel)
theorem marginK_4769 : BoxMarginAt BoxTrial.VBox4769.target (floorOfK 4000 4769 BoxTrial.VBox4769.target) :=
  boxMarginAt_mono marginAt_4769 (by decide +kernel)
open private BoxTrial.VBox4770.whole_ok BoxTrial.VBox4770.node_checks BoxTrial.VBox4770.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4770
/-- archive line 4770: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4770 : BoxMarginAt BoxTrial.VBox4770.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4770.whole_ok BoxTrial.VBox4770.node_checks (by decide +kernel)
theorem marginK_4770 : BoxMarginAt BoxTrial.VBox4770.target (floorOfK 4000 4770 BoxTrial.VBox4770.target) :=
  boxMarginAt_mono marginAt_4770 (by decide +kernel)
open private BoxTrial.VBox4773.whole_ok BoxTrial.VBox4773.node_checks BoxTrial.VBox4773.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4773
/-- archive line 4773: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4773 : BoxMarginAt BoxTrial.VBox4773.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4773.whole_ok BoxTrial.VBox4773.node_checks (by decide +kernel)
theorem marginK_4773 : BoxMarginAt BoxTrial.VBox4773.target (floorOfK 4000 4773 BoxTrial.VBox4773.target) :=
  boxMarginAt_mono marginAt_4773 (by decide +kernel)
end BoxTrial.VAt_c033
