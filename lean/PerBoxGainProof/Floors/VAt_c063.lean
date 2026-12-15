import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8667
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8669
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8670
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8674
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8675
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8677
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8678
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8684
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8691
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8692
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8698
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8699
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8701
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8702
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8708
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8709
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8713
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8714
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8718
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8723
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8738
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8747
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8752
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8770
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8774
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8775
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8777
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8778
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8783
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8784
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8786
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8787
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8790
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8791
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8793
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8794
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8798
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8803
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8810
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8811
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8813
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8814
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8818
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8819
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8821
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8825
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8826
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8828
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8834
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8835
namespace BoxTrial.VAt_c063
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox8667.whole_ok BoxTrial.VBox8667.node_checks BoxTrial.VBox8667.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8667
/-- archive line 8667: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8667 : BoxMarginAt BoxTrial.VBox8667.target (29/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8667.whole_ok BoxTrial.VBox8667.node_checks (by decide +kernel)
theorem marginK_8667 : BoxMarginAt BoxTrial.VBox8667.target (floorOfK 4000 8667 BoxTrial.VBox8667.target) :=
  boxMarginAt_mono marginAt_8667 (by decide +kernel)
open private BoxTrial.VBox8669.whole_ok BoxTrial.VBox8669.node_checks BoxTrial.VBox8669.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8669
/-- archive line 8669: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8669 : BoxMarginAt BoxTrial.VBox8669.target (47/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8669.whole_ok BoxTrial.VBox8669.node_checks (by decide +kernel)
theorem marginK_8669 : BoxMarginAt BoxTrial.VBox8669.target (floorOfK 4000 8669 BoxTrial.VBox8669.target) :=
  boxMarginAt_mono marginAt_8669 (by decide +kernel)
open private BoxTrial.VBox8670.whole_ok BoxTrial.VBox8670.node_checks BoxTrial.VBox8670.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8670
/-- archive line 8670: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8670 : BoxMarginAt BoxTrial.VBox8670.target (1/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8670.whole_ok BoxTrial.VBox8670.node_checks (by decide +kernel)
theorem marginK_8670 : BoxMarginAt BoxTrial.VBox8670.target (floorOfK 4000 8670 BoxTrial.VBox8670.target) :=
  boxMarginAt_mono marginAt_8670 (by decide +kernel)
open private BoxTrial.VBox8674.whole_ok BoxTrial.VBox8674.node_checks BoxTrial.VBox8674.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8674
/-- archive line 8674: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8674 : BoxMarginAt BoxTrial.VBox8674.target (79/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8674.whole_ok BoxTrial.VBox8674.node_checks (by decide +kernel)
theorem marginK_8674 : BoxMarginAt BoxTrial.VBox8674.target (floorOfK 4000 8674 BoxTrial.VBox8674.target) :=
  boxMarginAt_mono marginAt_8674 (by decide +kernel)
open private BoxTrial.VBox8675.whole_ok BoxTrial.VBox8675.node_checks BoxTrial.VBox8675.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8675
/-- archive line 8675: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8675 : BoxMarginAt BoxTrial.VBox8675.target (21/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8675.whole_ok BoxTrial.VBox8675.node_checks (by decide +kernel)
theorem marginK_8675 : BoxMarginAt BoxTrial.VBox8675.target (floorOfK 4000 8675 BoxTrial.VBox8675.target) :=
  boxMarginAt_mono marginAt_8675 (by decide +kernel)
open private BoxTrial.VBox8677.whole_ok BoxTrial.VBox8677.node_checks BoxTrial.VBox8677.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8677
/-- archive line 8677: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8677 : BoxMarginAt BoxTrial.VBox8677.target (9/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8677.whole_ok BoxTrial.VBox8677.node_checks (by decide +kernel)
theorem marginK_8677 : BoxMarginAt BoxTrial.VBox8677.target (floorOfK 4000 8677 BoxTrial.VBox8677.target) :=
  boxMarginAt_mono marginAt_8677 (by decide +kernel)
open private BoxTrial.VBox8678.whole_ok BoxTrial.VBox8678.node_checks BoxTrial.VBox8678.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8678
/-- archive line 8678: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8678 : BoxMarginAt BoxTrial.VBox8678.target (61/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8678.whole_ok BoxTrial.VBox8678.node_checks (by decide +kernel)
theorem marginK_8678 : BoxMarginAt BoxTrial.VBox8678.target (floorOfK 4000 8678 BoxTrial.VBox8678.target) :=
  boxMarginAt_mono marginAt_8678 (by decide +kernel)
open private BoxTrial.VBox8684.whole_ok BoxTrial.VBox8684.node_checks BoxTrial.VBox8684.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8684
/-- archive line 8684: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8684 : BoxMarginAt BoxTrial.VBox8684.target (17/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8684.whole_ok BoxTrial.VBox8684.node_checks (by decide +kernel)
theorem marginK_8684 : BoxMarginAt BoxTrial.VBox8684.target (floorOfK 4000 8684 BoxTrial.VBox8684.target) :=
  boxMarginAt_mono marginAt_8684 (by decide +kernel)
open private BoxTrial.VBox8691.whole_ok BoxTrial.VBox8691.node_checks BoxTrial.VBox8691.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8691
/-- archive line 8691: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8691 : BoxMarginAt BoxTrial.VBox8691.target (9/2500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8691.whole_ok BoxTrial.VBox8691.node_checks (by decide +kernel)
theorem marginK_8691 : BoxMarginAt BoxTrial.VBox8691.target (floorOfK 4000 8691 BoxTrial.VBox8691.target) :=
  boxMarginAt_mono marginAt_8691 (by decide +kernel)
open private BoxTrial.VBox8692.whole_ok BoxTrial.VBox8692.node_checks BoxTrial.VBox8692.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8692
/-- archive line 8692: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8692 : BoxMarginAt BoxTrial.VBox8692.target (13/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8692.whole_ok BoxTrial.VBox8692.node_checks (by decide +kernel)
theorem marginK_8692 : BoxMarginAt BoxTrial.VBox8692.target (floorOfK 4000 8692 BoxTrial.VBox8692.target) :=
  boxMarginAt_mono marginAt_8692 (by decide +kernel)
open private BoxTrial.VBox8698.whole_ok BoxTrial.VBox8698.node_checks BoxTrial.VBox8698.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8698
/-- archive line 8698: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8698 : BoxMarginAt BoxTrial.VBox8698.target (1/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8698.whole_ok BoxTrial.VBox8698.node_checks (by decide +kernel)
theorem marginK_8698 : BoxMarginAt BoxTrial.VBox8698.target (floorOfK 4000 8698 BoxTrial.VBox8698.target) :=
  boxMarginAt_mono marginAt_8698 (by decide +kernel)
open private BoxTrial.VBox8699.whole_ok BoxTrial.VBox8699.node_checks BoxTrial.VBox8699.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8699
/-- archive line 8699: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8699 : BoxMarginAt BoxTrial.VBox8699.target (81/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8699.whole_ok BoxTrial.VBox8699.node_checks (by decide +kernel)
theorem marginK_8699 : BoxMarginAt BoxTrial.VBox8699.target (floorOfK 4000 8699 BoxTrial.VBox8699.target) :=
  boxMarginAt_mono marginAt_8699 (by decide +kernel)
open private BoxTrial.VBox8701.whole_ok BoxTrial.VBox8701.node_checks BoxTrial.VBox8701.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8701
/-- archive line 8701: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8701 : BoxMarginAt BoxTrial.VBox8701.target (7/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8701.whole_ok BoxTrial.VBox8701.node_checks (by decide +kernel)
theorem marginK_8701 : BoxMarginAt BoxTrial.VBox8701.target (floorOfK 4000 8701 BoxTrial.VBox8701.target) :=
  boxMarginAt_mono marginAt_8701 (by decide +kernel)
open private BoxTrial.VBox8702.whole_ok BoxTrial.VBox8702.node_checks BoxTrial.VBox8702.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8702
/-- archive line 8702: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8702 : BoxMarginAt BoxTrial.VBox8702.target (47/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8702.whole_ok BoxTrial.VBox8702.node_checks (by decide +kernel)
theorem marginK_8702 : BoxMarginAt BoxTrial.VBox8702.target (floorOfK 4000 8702 BoxTrial.VBox8702.target) :=
  boxMarginAt_mono marginAt_8702 (by decide +kernel)
open private BoxTrial.VBox8708.whole_ok BoxTrial.VBox8708.node_checks BoxTrial.VBox8708.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8708
/-- archive line 8708: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8708 : BoxMarginAt BoxTrial.VBox8708.target (1/62500 : ℚ) :=
  valueMarginAt BoxTrial.VBox8708.whole_ok BoxTrial.VBox8708.node_checks (by decide +kernel)
theorem marginK_8708 : BoxMarginAt BoxTrial.VBox8708.target (floorOfK 4000 8708 BoxTrial.VBox8708.target) :=
  boxMarginAt_mono marginAt_8708 (by decide +kernel)
open private BoxTrial.VBox8709.whole_ok BoxTrial.VBox8709.node_checks BoxTrial.VBox8709.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8709
/-- archive line 8709: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8709 : BoxMarginAt BoxTrial.VBox8709.target (1/40000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8709.whole_ok BoxTrial.VBox8709.node_checks (by decide +kernel)
theorem marginK_8709 : BoxMarginAt BoxTrial.VBox8709.target (floorOfK 4000 8709 BoxTrial.VBox8709.target) :=
  boxMarginAt_mono marginAt_8709 (by decide +kernel)
open private BoxTrial.VBox8713.whole_ok BoxTrial.VBox8713.node_checks BoxTrial.VBox8713.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8713
/-- archive line 8713: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8713 : BoxMarginAt BoxTrial.VBox8713.target (29/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8713.whole_ok BoxTrial.VBox8713.node_checks (by decide +kernel)
theorem marginK_8713 : BoxMarginAt BoxTrial.VBox8713.target (floorOfK 4000 8713 BoxTrial.VBox8713.target) :=
  boxMarginAt_mono marginAt_8713 (by decide +kernel)
open private BoxTrial.VBox8714.whole_ok BoxTrial.VBox8714.node_checks BoxTrial.VBox8714.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8714
/-- archive line 8714: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8714 : BoxMarginAt BoxTrial.VBox8714.target (27/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8714.whole_ok BoxTrial.VBox8714.node_checks (by decide +kernel)
theorem marginK_8714 : BoxMarginAt BoxTrial.VBox8714.target (floorOfK 4000 8714 BoxTrial.VBox8714.target) :=
  boxMarginAt_mono marginAt_8714 (by decide +kernel)
open private BoxTrial.VBox8718.whole_ok BoxTrial.VBox8718.node_checks BoxTrial.VBox8718.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8718
/-- archive line 8718: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8718 : BoxMarginAt BoxTrial.VBox8718.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8718.whole_ok BoxTrial.VBox8718.node_checks (by decide +kernel)
theorem marginK_8718 : BoxMarginAt BoxTrial.VBox8718.target (floorOfK 4000 8718 BoxTrial.VBox8718.target) :=
  boxMarginAt_mono marginAt_8718 (by decide +kernel)
open private BoxTrial.VBox8723.whole_ok BoxTrial.VBox8723.node_checks BoxTrial.VBox8723.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8723
/-- archive line 8723: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8723 : BoxMarginAt BoxTrial.VBox8723.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8723.whole_ok BoxTrial.VBox8723.node_checks (by decide +kernel)
theorem marginK_8723 : BoxMarginAt BoxTrial.VBox8723.target (floorOfK 4000 8723 BoxTrial.VBox8723.target) :=
  boxMarginAt_mono marginAt_8723 (by decide +kernel)
open private BoxTrial.VBox8738.whole_ok BoxTrial.VBox8738.node_checks BoxTrial.VBox8738.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8738
/-- archive line 8738: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8738 : BoxMarginAt BoxTrial.VBox8738.target (1/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8738.whole_ok BoxTrial.VBox8738.node_checks (by decide +kernel)
theorem marginK_8738 : BoxMarginAt BoxTrial.VBox8738.target (floorOfK 4000 8738 BoxTrial.VBox8738.target) :=
  boxMarginAt_mono marginAt_8738 (by decide +kernel)
open private BoxTrial.VBox8747.whole_ok BoxTrial.VBox8747.node_checks BoxTrial.VBox8747.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8747
/-- archive line 8747: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8747 : BoxMarginAt BoxTrial.VBox8747.target (51/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8747.whole_ok BoxTrial.VBox8747.node_checks (by decide +kernel)
theorem marginK_8747 : BoxMarginAt BoxTrial.VBox8747.target (floorOfK 4000 8747 BoxTrial.VBox8747.target) :=
  boxMarginAt_mono marginAt_8747 (by decide +kernel)
open private BoxTrial.VBox8752.whole_ok BoxTrial.VBox8752.node_checks BoxTrial.VBox8752.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8752
/-- archive line 8752: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8752 : BoxMarginAt BoxTrial.VBox8752.target (79/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8752.whole_ok BoxTrial.VBox8752.node_checks (by decide +kernel)
theorem marginK_8752 : BoxMarginAt BoxTrial.VBox8752.target (floorOfK 4000 8752 BoxTrial.VBox8752.target) :=
  boxMarginAt_mono marginAt_8752 (by decide +kernel)
open private BoxTrial.VBox8770.whole_ok BoxTrial.VBox8770.node_checks BoxTrial.VBox8770.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8770
/-- archive line 8770: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8770 : BoxMarginAt BoxTrial.VBox8770.target (1/40000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8770.whole_ok BoxTrial.VBox8770.node_checks (by decide +kernel)
theorem marginK_8770 : BoxMarginAt BoxTrial.VBox8770.target (floorOfK 4000 8770 BoxTrial.VBox8770.target) :=
  boxMarginAt_mono marginAt_8770 (by decide +kernel)
open private BoxTrial.VBox8774.whole_ok BoxTrial.VBox8774.node_checks BoxTrial.VBox8774.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8774
/-- archive line 8774: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8774 : BoxMarginAt BoxTrial.VBox8774.target (63/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8774.whole_ok BoxTrial.VBox8774.node_checks (by decide +kernel)
theorem marginK_8774 : BoxMarginAt BoxTrial.VBox8774.target (floorOfK 4000 8774 BoxTrial.VBox8774.target) :=
  boxMarginAt_mono marginAt_8774 (by decide +kernel)
open private BoxTrial.VBox8775.whole_ok BoxTrial.VBox8775.node_checks BoxTrial.VBox8775.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8775
/-- archive line 8775: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8775 : BoxMarginAt BoxTrial.VBox8775.target (1/31250 : ℚ) :=
  valueMarginAt BoxTrial.VBox8775.whole_ok BoxTrial.VBox8775.node_checks (by decide +kernel)
theorem marginK_8775 : BoxMarginAt BoxTrial.VBox8775.target (floorOfK 4000 8775 BoxTrial.VBox8775.target) :=
  boxMarginAt_mono marginAt_8775 (by decide +kernel)
open private BoxTrial.VBox8777.whole_ok BoxTrial.VBox8777.node_checks BoxTrial.VBox8777.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8777
/-- archive line 8777: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8777 : BoxMarginAt BoxTrial.VBox8777.target (53/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8777.whole_ok BoxTrial.VBox8777.node_checks (by decide +kernel)
theorem marginK_8777 : BoxMarginAt BoxTrial.VBox8777.target (floorOfK 4000 8777 BoxTrial.VBox8777.target) :=
  boxMarginAt_mono marginAt_8777 (by decide +kernel)
open private BoxTrial.VBox8778.whole_ok BoxTrial.VBox8778.node_checks BoxTrial.VBox8778.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8778
/-- archive line 8778: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8778 : BoxMarginAt BoxTrial.VBox8778.target (3/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8778.whole_ok BoxTrial.VBox8778.node_checks (by decide +kernel)
theorem marginK_8778 : BoxMarginAt BoxTrial.VBox8778.target (floorOfK 4000 8778 BoxTrial.VBox8778.target) :=
  boxMarginAt_mono marginAt_8778 (by decide +kernel)
open private BoxTrial.VBox8783.whole_ok BoxTrial.VBox8783.node_checks BoxTrial.VBox8783.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8783
/-- archive line 8783: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8783 : BoxMarginAt BoxTrial.VBox8783.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8783.whole_ok BoxTrial.VBox8783.node_checks (by decide +kernel)
theorem marginK_8783 : BoxMarginAt BoxTrial.VBox8783.target (floorOfK 4000 8783 BoxTrial.VBox8783.target) :=
  boxMarginAt_mono marginAt_8783 (by decide +kernel)
open private BoxTrial.VBox8784.whole_ok BoxTrial.VBox8784.node_checks BoxTrial.VBox8784.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8784
/-- archive line 8784: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8784 : BoxMarginAt BoxTrial.VBox8784.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8784.whole_ok BoxTrial.VBox8784.node_checks (by decide +kernel)
theorem marginK_8784 : BoxMarginAt BoxTrial.VBox8784.target (floorOfK 4000 8784 BoxTrial.VBox8784.target) :=
  boxMarginAt_mono marginAt_8784 (by decide +kernel)
open private BoxTrial.VBox8786.whole_ok BoxTrial.VBox8786.node_checks BoxTrial.VBox8786.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8786
/-- archive line 8786: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8786 : BoxMarginAt BoxTrial.VBox8786.target (3/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8786.whole_ok BoxTrial.VBox8786.node_checks (by decide +kernel)
theorem marginK_8786 : BoxMarginAt BoxTrial.VBox8786.target (floorOfK 4000 8786 BoxTrial.VBox8786.target) :=
  boxMarginAt_mono marginAt_8786 (by decide +kernel)
open private BoxTrial.VBox8787.whole_ok BoxTrial.VBox8787.node_checks BoxTrial.VBox8787.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8787
/-- archive line 8787: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8787 : BoxMarginAt BoxTrial.VBox8787.target (9/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8787.whole_ok BoxTrial.VBox8787.node_checks (by decide +kernel)
theorem marginK_8787 : BoxMarginAt BoxTrial.VBox8787.target (floorOfK 4000 8787 BoxTrial.VBox8787.target) :=
  boxMarginAt_mono marginAt_8787 (by decide +kernel)
open private BoxTrial.VBox8790.whole_ok BoxTrial.VBox8790.node_checks BoxTrial.VBox8790.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8790
/-- archive line 8790: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8790 : BoxMarginAt BoxTrial.VBox8790.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8790.whole_ok BoxTrial.VBox8790.node_checks (by decide +kernel)
theorem marginK_8790 : BoxMarginAt BoxTrial.VBox8790.target (floorOfK 4000 8790 BoxTrial.VBox8790.target) :=
  boxMarginAt_mono marginAt_8790 (by decide +kernel)
open private BoxTrial.VBox8791.whole_ok BoxTrial.VBox8791.node_checks BoxTrial.VBox8791.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8791
/-- archive line 8791: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8791 : BoxMarginAt BoxTrial.VBox8791.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8791.whole_ok BoxTrial.VBox8791.node_checks (by decide +kernel)
theorem marginK_8791 : BoxMarginAt BoxTrial.VBox8791.target (floorOfK 4000 8791 BoxTrial.VBox8791.target) :=
  boxMarginAt_mono marginAt_8791 (by decide +kernel)
open private BoxTrial.VBox8793.whole_ok BoxTrial.VBox8793.node_checks BoxTrial.VBox8793.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8793
/-- archive line 8793: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8793 : BoxMarginAt BoxTrial.VBox8793.target (91/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8793.whole_ok BoxTrial.VBox8793.node_checks (by decide +kernel)
theorem marginK_8793 : BoxMarginAt BoxTrial.VBox8793.target (floorOfK 4000 8793 BoxTrial.VBox8793.target) :=
  boxMarginAt_mono marginAt_8793 (by decide +kernel)
open private BoxTrial.VBox8794.whole_ok BoxTrial.VBox8794.node_checks BoxTrial.VBox8794.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8794
/-- archive line 8794: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8794 : BoxMarginAt BoxTrial.VBox8794.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8794.whole_ok BoxTrial.VBox8794.node_checks (by decide +kernel)
theorem marginK_8794 : BoxMarginAt BoxTrial.VBox8794.target (floorOfK 4000 8794 BoxTrial.VBox8794.target) :=
  boxMarginAt_mono marginAt_8794 (by decide +kernel)
open private BoxTrial.VBox8798.whole_ok BoxTrial.VBox8798.node_checks BoxTrial.VBox8798.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8798
/-- archive line 8798: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8798 : BoxMarginAt BoxTrial.VBox8798.target (11/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8798.whole_ok BoxTrial.VBox8798.node_checks (by decide +kernel)
theorem marginK_8798 : BoxMarginAt BoxTrial.VBox8798.target (floorOfK 4000 8798 BoxTrial.VBox8798.target) :=
  boxMarginAt_mono marginAt_8798 (by decide +kernel)
open private BoxTrial.VBox8803.whole_ok BoxTrial.VBox8803.node_checks BoxTrial.VBox8803.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8803
/-- archive line 8803: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8803 : BoxMarginAt BoxTrial.VBox8803.target (13/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8803.whole_ok BoxTrial.VBox8803.node_checks (by decide +kernel)
theorem marginK_8803 : BoxMarginAt BoxTrial.VBox8803.target (floorOfK 4000 8803 BoxTrial.VBox8803.target) :=
  boxMarginAt_mono marginAt_8803 (by decide +kernel)
open private BoxTrial.VBox8810.whole_ok BoxTrial.VBox8810.node_checks BoxTrial.VBox8810.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8810
/-- archive line 8810: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8810 : BoxMarginAt BoxTrial.VBox8810.target (11/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8810.whole_ok BoxTrial.VBox8810.node_checks (by decide +kernel)
theorem marginK_8810 : BoxMarginAt BoxTrial.VBox8810.target (floorOfK 4000 8810 BoxTrial.VBox8810.target) :=
  boxMarginAt_mono marginAt_8810 (by decide +kernel)
open private BoxTrial.VBox8811.whole_ok BoxTrial.VBox8811.node_checks BoxTrial.VBox8811.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8811
/-- archive line 8811: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8811 : BoxMarginAt BoxTrial.VBox8811.target (17/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8811.whole_ok BoxTrial.VBox8811.node_checks (by decide +kernel)
theorem marginK_8811 : BoxMarginAt BoxTrial.VBox8811.target (floorOfK 4000 8811 BoxTrial.VBox8811.target) :=
  boxMarginAt_mono marginAt_8811 (by decide +kernel)
open private BoxTrial.VBox8813.whole_ok BoxTrial.VBox8813.node_checks BoxTrial.VBox8813.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8813
/-- archive line 8813: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8813 : BoxMarginAt BoxTrial.VBox8813.target (3/62500 : ℚ) :=
  valueMarginAt BoxTrial.VBox8813.whole_ok BoxTrial.VBox8813.node_checks (by decide +kernel)
theorem marginK_8813 : BoxMarginAt BoxTrial.VBox8813.target (floorOfK 4000 8813 BoxTrial.VBox8813.target) :=
  boxMarginAt_mono marginAt_8813 (by decide +kernel)
open private BoxTrial.VBox8814.whole_ok BoxTrial.VBox8814.node_checks BoxTrial.VBox8814.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8814
/-- archive line 8814: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8814 : BoxMarginAt BoxTrial.VBox8814.target (49/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8814.whole_ok BoxTrial.VBox8814.node_checks (by decide +kernel)
theorem marginK_8814 : BoxMarginAt BoxTrial.VBox8814.target (floorOfK 4000 8814 BoxTrial.VBox8814.target) :=
  boxMarginAt_mono marginAt_8814 (by decide +kernel)
open private BoxTrial.VBox8818.whole_ok BoxTrial.VBox8818.node_checks BoxTrial.VBox8818.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8818
/-- archive line 8818: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8818 : BoxMarginAt BoxTrial.VBox8818.target (43/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8818.whole_ok BoxTrial.VBox8818.node_checks (by decide +kernel)
theorem marginK_8818 : BoxMarginAt BoxTrial.VBox8818.target (floorOfK 4000 8818 BoxTrial.VBox8818.target) :=
  boxMarginAt_mono marginAt_8818 (by decide +kernel)
open private BoxTrial.VBox8819.whole_ok BoxTrial.VBox8819.node_checks BoxTrial.VBox8819.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8819
/-- archive line 8819: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8819 : BoxMarginAt BoxTrial.VBox8819.target (61/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8819.whole_ok BoxTrial.VBox8819.node_checks (by decide +kernel)
theorem marginK_8819 : BoxMarginAt BoxTrial.VBox8819.target (floorOfK 4000 8819 BoxTrial.VBox8819.target) :=
  boxMarginAt_mono marginAt_8819 (by decide +kernel)
open private BoxTrial.VBox8821.whole_ok BoxTrial.VBox8821.node_checks BoxTrial.VBox8821.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8821
/-- archive line 8821: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8821 : BoxMarginAt BoxTrial.VBox8821.target (79/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8821.whole_ok BoxTrial.VBox8821.node_checks (by decide +kernel)
theorem marginK_8821 : BoxMarginAt BoxTrial.VBox8821.target (floorOfK 4000 8821 BoxTrial.VBox8821.target) :=
  boxMarginAt_mono marginAt_8821 (by decide +kernel)
open private BoxTrial.VBox8825.whole_ok BoxTrial.VBox8825.node_checks BoxTrial.VBox8825.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8825
/-- archive line 8825: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8825 : BoxMarginAt BoxTrial.VBox8825.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8825.whole_ok BoxTrial.VBox8825.node_checks (by decide +kernel)
theorem marginK_8825 : BoxMarginAt BoxTrial.VBox8825.target (floorOfK 4000 8825 BoxTrial.VBox8825.target) :=
  boxMarginAt_mono marginAt_8825 (by decide +kernel)
open private BoxTrial.VBox8826.whole_ok BoxTrial.VBox8826.node_checks BoxTrial.VBox8826.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8826
/-- archive line 8826: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8826 : BoxMarginAt BoxTrial.VBox8826.target (21/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8826.whole_ok BoxTrial.VBox8826.node_checks (by decide +kernel)
theorem marginK_8826 : BoxMarginAt BoxTrial.VBox8826.target (floorOfK 4000 8826 BoxTrial.VBox8826.target) :=
  boxMarginAt_mono marginAt_8826 (by decide +kernel)
open private BoxTrial.VBox8828.whole_ok BoxTrial.VBox8828.node_checks BoxTrial.VBox8828.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8828
/-- archive line 8828: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8828 : BoxMarginAt BoxTrial.VBox8828.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8828.whole_ok BoxTrial.VBox8828.node_checks (by decide +kernel)
theorem marginK_8828 : BoxMarginAt BoxTrial.VBox8828.target (floorOfK 4000 8828 BoxTrial.VBox8828.target) :=
  boxMarginAt_mono marginAt_8828 (by decide +kernel)
open private BoxTrial.VBox8834.whole_ok BoxTrial.VBox8834.node_checks BoxTrial.VBox8834.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8834
/-- archive line 8834: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8834 : BoxMarginAt BoxTrial.VBox8834.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8834.whole_ok BoxTrial.VBox8834.node_checks (by decide +kernel)
theorem marginK_8834 : BoxMarginAt BoxTrial.VBox8834.target (floorOfK 4000 8834 BoxTrial.VBox8834.target) :=
  boxMarginAt_mono marginAt_8834 (by decide +kernel)
open private BoxTrial.VBox8835.whole_ok BoxTrial.VBox8835.node_checks BoxTrial.VBox8835.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8835
/-- archive line 8835: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8835 : BoxMarginAt BoxTrial.VBox8835.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8835.whole_ok BoxTrial.VBox8835.node_checks (by decide +kernel)
theorem marginK_8835 : BoxMarginAt BoxTrial.VBox8835.target (floorOfK 4000 8835 BoxTrial.VBox8835.target) :=
  boxMarginAt_mono marginAt_8835 (by decide +kernel)
end BoxTrial.VAt_c063
