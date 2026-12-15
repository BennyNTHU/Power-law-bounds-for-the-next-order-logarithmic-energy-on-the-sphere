import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6700
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6702
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6703
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6706
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6707
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6709
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6710
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6714
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6715
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6717
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6719
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6720
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6724
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6725
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6727
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6728
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6731
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6732
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6734
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6736
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6737
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6744
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6745
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6747
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6748
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6751
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6752
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6754
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6756
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6757
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6762
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6763
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6765
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6767
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6768
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6772
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6773
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6775
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6776
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6779
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6780
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6782
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6783
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6787
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6789
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6790
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6793
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6794
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6796
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6797
namespace BoxTrial.VAt_c048
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox6700.whole_ok BoxTrial.VBox6700.node_checks BoxTrial.VBox6700.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6700
/-- archive line 6700: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6700 : BoxMarginAt BoxTrial.VBox6700.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6700.whole_ok BoxTrial.VBox6700.node_checks (by decide +kernel)
theorem marginK_6700 : BoxMarginAt BoxTrial.VBox6700.target (floorOfK 4000 6700 BoxTrial.VBox6700.target) :=
  boxMarginAt_mono marginAt_6700 (by decide +kernel)
open private BoxTrial.VBox6702.whole_ok BoxTrial.VBox6702.node_checks BoxTrial.VBox6702.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6702
/-- archive line 6702: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6702 : BoxMarginAt BoxTrial.VBox6702.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6702.whole_ok BoxTrial.VBox6702.node_checks (by decide +kernel)
theorem marginK_6702 : BoxMarginAt BoxTrial.VBox6702.target (floorOfK 4000 6702 BoxTrial.VBox6702.target) :=
  boxMarginAt_mono marginAt_6702 (by decide +kernel)
open private BoxTrial.VBox6703.whole_ok BoxTrial.VBox6703.node_checks BoxTrial.VBox6703.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6703
/-- archive line 6703: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6703 : BoxMarginAt BoxTrial.VBox6703.target (19/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6703.whole_ok BoxTrial.VBox6703.node_checks (by decide +kernel)
theorem marginK_6703 : BoxMarginAt BoxTrial.VBox6703.target (floorOfK 4000 6703 BoxTrial.VBox6703.target) :=
  boxMarginAt_mono marginAt_6703 (by decide +kernel)
open private BoxTrial.VBox6706.whole_ok BoxTrial.VBox6706.node_checks BoxTrial.VBox6706.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6706
/-- archive line 6706: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6706 : BoxMarginAt BoxTrial.VBox6706.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6706.whole_ok BoxTrial.VBox6706.node_checks (by decide +kernel)
theorem marginK_6706 : BoxMarginAt BoxTrial.VBox6706.target (floorOfK 4000 6706 BoxTrial.VBox6706.target) :=
  boxMarginAt_mono marginAt_6706 (by decide +kernel)
open private BoxTrial.VBox6707.whole_ok BoxTrial.VBox6707.node_checks BoxTrial.VBox6707.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6707
/-- archive line 6707: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6707 : BoxMarginAt BoxTrial.VBox6707.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6707.whole_ok BoxTrial.VBox6707.node_checks (by decide +kernel)
theorem marginK_6707 : BoxMarginAt BoxTrial.VBox6707.target (floorOfK 4000 6707 BoxTrial.VBox6707.target) :=
  boxMarginAt_mono marginAt_6707 (by decide +kernel)
open private BoxTrial.VBox6709.whole_ok BoxTrial.VBox6709.node_checks BoxTrial.VBox6709.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6709
/-- archive line 6709: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6709 : BoxMarginAt BoxTrial.VBox6709.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6709.whole_ok BoxTrial.VBox6709.node_checks (by decide +kernel)
theorem marginK_6709 : BoxMarginAt BoxTrial.VBox6709.target (floorOfK 4000 6709 BoxTrial.VBox6709.target) :=
  boxMarginAt_mono marginAt_6709 (by decide +kernel)
open private BoxTrial.VBox6710.whole_ok BoxTrial.VBox6710.node_checks BoxTrial.VBox6710.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6710
/-- archive line 6710: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6710 : BoxMarginAt BoxTrial.VBox6710.target (93/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6710.whole_ok BoxTrial.VBox6710.node_checks (by decide +kernel)
theorem marginK_6710 : BoxMarginAt BoxTrial.VBox6710.target (floorOfK 4000 6710 BoxTrial.VBox6710.target) :=
  boxMarginAt_mono marginAt_6710 (by decide +kernel)
open private BoxTrial.VBox6714.whole_ok BoxTrial.VBox6714.node_checks BoxTrial.VBox6714.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6714
/-- archive line 6714: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6714 : BoxMarginAt BoxTrial.VBox6714.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6714.whole_ok BoxTrial.VBox6714.node_checks (by decide +kernel)
theorem marginK_6714 : BoxMarginAt BoxTrial.VBox6714.target (floorOfK 4000 6714 BoxTrial.VBox6714.target) :=
  boxMarginAt_mono marginAt_6714 (by decide +kernel)
open private BoxTrial.VBox6715.whole_ok BoxTrial.VBox6715.node_checks BoxTrial.VBox6715.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6715
/-- archive line 6715: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6715 : BoxMarginAt BoxTrial.VBox6715.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6715.whole_ok BoxTrial.VBox6715.node_checks (by decide +kernel)
theorem marginK_6715 : BoxMarginAt BoxTrial.VBox6715.target (floorOfK 4000 6715 BoxTrial.VBox6715.target) :=
  boxMarginAt_mono marginAt_6715 (by decide +kernel)
open private BoxTrial.VBox6717.whole_ok BoxTrial.VBox6717.node_checks BoxTrial.VBox6717.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6717
/-- archive line 6717: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6717 : BoxMarginAt BoxTrial.VBox6717.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6717.whole_ok BoxTrial.VBox6717.node_checks (by decide +kernel)
theorem marginK_6717 : BoxMarginAt BoxTrial.VBox6717.target (floorOfK 4000 6717 BoxTrial.VBox6717.target) :=
  boxMarginAt_mono marginAt_6717 (by decide +kernel)
open private BoxTrial.VBox6719.whole_ok BoxTrial.VBox6719.node_checks BoxTrial.VBox6719.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6719
/-- archive line 6719: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6719 : BoxMarginAt BoxTrial.VBox6719.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6719.whole_ok BoxTrial.VBox6719.node_checks (by decide +kernel)
theorem marginK_6719 : BoxMarginAt BoxTrial.VBox6719.target (floorOfK 4000 6719 BoxTrial.VBox6719.target) :=
  boxMarginAt_mono marginAt_6719 (by decide +kernel)
open private BoxTrial.VBox6720.whole_ok BoxTrial.VBox6720.node_checks BoxTrial.VBox6720.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6720
/-- archive line 6720: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6720 : BoxMarginAt BoxTrial.VBox6720.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6720.whole_ok BoxTrial.VBox6720.node_checks (by decide +kernel)
theorem marginK_6720 : BoxMarginAt BoxTrial.VBox6720.target (floorOfK 4000 6720 BoxTrial.VBox6720.target) :=
  boxMarginAt_mono marginAt_6720 (by decide +kernel)
open private BoxTrial.VBox6724.whole_ok BoxTrial.VBox6724.node_checks BoxTrial.VBox6724.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6724
/-- archive line 6724: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6724 : BoxMarginAt BoxTrial.VBox6724.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6724.whole_ok BoxTrial.VBox6724.node_checks (by decide +kernel)
theorem marginK_6724 : BoxMarginAt BoxTrial.VBox6724.target (floorOfK 4000 6724 BoxTrial.VBox6724.target) :=
  boxMarginAt_mono marginAt_6724 (by decide +kernel)
open private BoxTrial.VBox6725.whole_ok BoxTrial.VBox6725.node_checks BoxTrial.VBox6725.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6725
/-- archive line 6725: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6725 : BoxMarginAt BoxTrial.VBox6725.target (3/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6725.whole_ok BoxTrial.VBox6725.node_checks (by decide +kernel)
theorem marginK_6725 : BoxMarginAt BoxTrial.VBox6725.target (floorOfK 4000 6725 BoxTrial.VBox6725.target) :=
  boxMarginAt_mono marginAt_6725 (by decide +kernel)
open private BoxTrial.VBox6727.whole_ok BoxTrial.VBox6727.node_checks BoxTrial.VBox6727.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6727
/-- archive line 6727: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6727 : BoxMarginAt BoxTrial.VBox6727.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6727.whole_ok BoxTrial.VBox6727.node_checks (by decide +kernel)
theorem marginK_6727 : BoxMarginAt BoxTrial.VBox6727.target (floorOfK 4000 6727 BoxTrial.VBox6727.target) :=
  boxMarginAt_mono marginAt_6727 (by decide +kernel)
open private BoxTrial.VBox6728.whole_ok BoxTrial.VBox6728.node_checks BoxTrial.VBox6728.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6728
/-- archive line 6728: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6728 : BoxMarginAt BoxTrial.VBox6728.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6728.whole_ok BoxTrial.VBox6728.node_checks (by decide +kernel)
theorem marginK_6728 : BoxMarginAt BoxTrial.VBox6728.target (floorOfK 4000 6728 BoxTrial.VBox6728.target) :=
  boxMarginAt_mono marginAt_6728 (by decide +kernel)
open private BoxTrial.VBox6731.whole_ok BoxTrial.VBox6731.node_checks BoxTrial.VBox6731.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6731
/-- archive line 6731: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6731 : BoxMarginAt BoxTrial.VBox6731.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6731.whole_ok BoxTrial.VBox6731.node_checks (by decide +kernel)
theorem marginK_6731 : BoxMarginAt BoxTrial.VBox6731.target (floorOfK 4000 6731 BoxTrial.VBox6731.target) :=
  boxMarginAt_mono marginAt_6731 (by decide +kernel)
open private BoxTrial.VBox6732.whole_ok BoxTrial.VBox6732.node_checks BoxTrial.VBox6732.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6732
/-- archive line 6732: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6732 : BoxMarginAt BoxTrial.VBox6732.target (33/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6732.whole_ok BoxTrial.VBox6732.node_checks (by decide +kernel)
theorem marginK_6732 : BoxMarginAt BoxTrial.VBox6732.target (floorOfK 4000 6732 BoxTrial.VBox6732.target) :=
  boxMarginAt_mono marginAt_6732 (by decide +kernel)
open private BoxTrial.VBox6734.whole_ok BoxTrial.VBox6734.node_checks BoxTrial.VBox6734.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6734
/-- archive line 6734: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6734 : BoxMarginAt BoxTrial.VBox6734.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6734.whole_ok BoxTrial.VBox6734.node_checks (by decide +kernel)
theorem marginK_6734 : BoxMarginAt BoxTrial.VBox6734.target (floorOfK 4000 6734 BoxTrial.VBox6734.target) :=
  boxMarginAt_mono marginAt_6734 (by decide +kernel)
open private BoxTrial.VBox6736.whole_ok BoxTrial.VBox6736.node_checks BoxTrial.VBox6736.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6736
/-- archive line 6736: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6736 : BoxMarginAt BoxTrial.VBox6736.target (33/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6736.whole_ok BoxTrial.VBox6736.node_checks (by decide +kernel)
theorem marginK_6736 : BoxMarginAt BoxTrial.VBox6736.target (floorOfK 4000 6736 BoxTrial.VBox6736.target) :=
  boxMarginAt_mono marginAt_6736 (by decide +kernel)
open private BoxTrial.VBox6737.whole_ok BoxTrial.VBox6737.node_checks BoxTrial.VBox6737.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6737
/-- archive line 6737: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6737 : BoxMarginAt BoxTrial.VBox6737.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6737.whole_ok BoxTrial.VBox6737.node_checks (by decide +kernel)
theorem marginK_6737 : BoxMarginAt BoxTrial.VBox6737.target (floorOfK 4000 6737 BoxTrial.VBox6737.target) :=
  boxMarginAt_mono marginAt_6737 (by decide +kernel)
open private BoxTrial.VBox6744.whole_ok BoxTrial.VBox6744.node_checks BoxTrial.VBox6744.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6744
/-- archive line 6744: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6744 : BoxMarginAt BoxTrial.VBox6744.target (1/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6744.whole_ok BoxTrial.VBox6744.node_checks (by decide +kernel)
theorem marginK_6744 : BoxMarginAt BoxTrial.VBox6744.target (floorOfK 4000 6744 BoxTrial.VBox6744.target) :=
  boxMarginAt_mono marginAt_6744 (by decide +kernel)
open private BoxTrial.VBox6745.whole_ok BoxTrial.VBox6745.node_checks BoxTrial.VBox6745.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6745
/-- archive line 6745: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6745 : BoxMarginAt BoxTrial.VBox6745.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6745.whole_ok BoxTrial.VBox6745.node_checks (by decide +kernel)
theorem marginK_6745 : BoxMarginAt BoxTrial.VBox6745.target (floorOfK 4000 6745 BoxTrial.VBox6745.target) :=
  boxMarginAt_mono marginAt_6745 (by decide +kernel)
open private BoxTrial.VBox6747.whole_ok BoxTrial.VBox6747.node_checks BoxTrial.VBox6747.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6747
/-- archive line 6747: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6747 : BoxMarginAt BoxTrial.VBox6747.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6747.whole_ok BoxTrial.VBox6747.node_checks (by decide +kernel)
theorem marginK_6747 : BoxMarginAt BoxTrial.VBox6747.target (floorOfK 4000 6747 BoxTrial.VBox6747.target) :=
  boxMarginAt_mono marginAt_6747 (by decide +kernel)
open private BoxTrial.VBox6748.whole_ok BoxTrial.VBox6748.node_checks BoxTrial.VBox6748.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6748
/-- archive line 6748: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6748 : BoxMarginAt BoxTrial.VBox6748.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6748.whole_ok BoxTrial.VBox6748.node_checks (by decide +kernel)
theorem marginK_6748 : BoxMarginAt BoxTrial.VBox6748.target (floorOfK 4000 6748 BoxTrial.VBox6748.target) :=
  boxMarginAt_mono marginAt_6748 (by decide +kernel)
open private BoxTrial.VBox6751.whole_ok BoxTrial.VBox6751.node_checks BoxTrial.VBox6751.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6751
/-- archive line 6751: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6751 : BoxMarginAt BoxTrial.VBox6751.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6751.whole_ok BoxTrial.VBox6751.node_checks (by decide +kernel)
theorem marginK_6751 : BoxMarginAt BoxTrial.VBox6751.target (floorOfK 4000 6751 BoxTrial.VBox6751.target) :=
  boxMarginAt_mono marginAt_6751 (by decide +kernel)
open private BoxTrial.VBox6752.whole_ok BoxTrial.VBox6752.node_checks BoxTrial.VBox6752.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6752
/-- archive line 6752: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6752 : BoxMarginAt BoxTrial.VBox6752.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6752.whole_ok BoxTrial.VBox6752.node_checks (by decide +kernel)
theorem marginK_6752 : BoxMarginAt BoxTrial.VBox6752.target (floorOfK 4000 6752 BoxTrial.VBox6752.target) :=
  boxMarginAt_mono marginAt_6752 (by decide +kernel)
open private BoxTrial.VBox6754.whole_ok BoxTrial.VBox6754.node_checks BoxTrial.VBox6754.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6754
/-- archive line 6754: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6754 : BoxMarginAt BoxTrial.VBox6754.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6754.whole_ok BoxTrial.VBox6754.node_checks (by decide +kernel)
theorem marginK_6754 : BoxMarginAt BoxTrial.VBox6754.target (floorOfK 4000 6754 BoxTrial.VBox6754.target) :=
  boxMarginAt_mono marginAt_6754 (by decide +kernel)
open private BoxTrial.VBox6756.whole_ok BoxTrial.VBox6756.node_checks BoxTrial.VBox6756.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6756
/-- archive line 6756: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6756 : BoxMarginAt BoxTrial.VBox6756.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6756.whole_ok BoxTrial.VBox6756.node_checks (by decide +kernel)
theorem marginK_6756 : BoxMarginAt BoxTrial.VBox6756.target (floorOfK 4000 6756 BoxTrial.VBox6756.target) :=
  boxMarginAt_mono marginAt_6756 (by decide +kernel)
open private BoxTrial.VBox6757.whole_ok BoxTrial.VBox6757.node_checks BoxTrial.VBox6757.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6757
/-- archive line 6757: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6757 : BoxMarginAt BoxTrial.VBox6757.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6757.whole_ok BoxTrial.VBox6757.node_checks (by decide +kernel)
theorem marginK_6757 : BoxMarginAt BoxTrial.VBox6757.target (floorOfK 4000 6757 BoxTrial.VBox6757.target) :=
  boxMarginAt_mono marginAt_6757 (by decide +kernel)
open private BoxTrial.VBox6762.whole_ok BoxTrial.VBox6762.node_checks BoxTrial.VBox6762.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6762
/-- archive line 6762: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6762 : BoxMarginAt BoxTrial.VBox6762.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6762.whole_ok BoxTrial.VBox6762.node_checks (by decide +kernel)
theorem marginK_6762 : BoxMarginAt BoxTrial.VBox6762.target (floorOfK 4000 6762 BoxTrial.VBox6762.target) :=
  boxMarginAt_mono marginAt_6762 (by decide +kernel)
open private BoxTrial.VBox6763.whole_ok BoxTrial.VBox6763.node_checks BoxTrial.VBox6763.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6763
/-- archive line 6763: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6763 : BoxMarginAt BoxTrial.VBox6763.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6763.whole_ok BoxTrial.VBox6763.node_checks (by decide +kernel)
theorem marginK_6763 : BoxMarginAt BoxTrial.VBox6763.target (floorOfK 4000 6763 BoxTrial.VBox6763.target) :=
  boxMarginAt_mono marginAt_6763 (by decide +kernel)
open private BoxTrial.VBox6765.whole_ok BoxTrial.VBox6765.node_checks BoxTrial.VBox6765.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6765
/-- archive line 6765: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6765 : BoxMarginAt BoxTrial.VBox6765.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6765.whole_ok BoxTrial.VBox6765.node_checks (by decide +kernel)
theorem marginK_6765 : BoxMarginAt BoxTrial.VBox6765.target (floorOfK 4000 6765 BoxTrial.VBox6765.target) :=
  boxMarginAt_mono marginAt_6765 (by decide +kernel)
open private BoxTrial.VBox6767.whole_ok BoxTrial.VBox6767.node_checks BoxTrial.VBox6767.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6767
/-- archive line 6767: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6767 : BoxMarginAt BoxTrial.VBox6767.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6767.whole_ok BoxTrial.VBox6767.node_checks (by decide +kernel)
theorem marginK_6767 : BoxMarginAt BoxTrial.VBox6767.target (floorOfK 4000 6767 BoxTrial.VBox6767.target) :=
  boxMarginAt_mono marginAt_6767 (by decide +kernel)
open private BoxTrial.VBox6768.whole_ok BoxTrial.VBox6768.node_checks BoxTrial.VBox6768.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6768
/-- archive line 6768: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6768 : BoxMarginAt BoxTrial.VBox6768.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6768.whole_ok BoxTrial.VBox6768.node_checks (by decide +kernel)
theorem marginK_6768 : BoxMarginAt BoxTrial.VBox6768.target (floorOfK 4000 6768 BoxTrial.VBox6768.target) :=
  boxMarginAt_mono marginAt_6768 (by decide +kernel)
open private BoxTrial.VBox6772.whole_ok BoxTrial.VBox6772.node_checks BoxTrial.VBox6772.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6772
/-- archive line 6772: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6772 : BoxMarginAt BoxTrial.VBox6772.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6772.whole_ok BoxTrial.VBox6772.node_checks (by decide +kernel)
theorem marginK_6772 : BoxMarginAt BoxTrial.VBox6772.target (floorOfK 4000 6772 BoxTrial.VBox6772.target) :=
  boxMarginAt_mono marginAt_6772 (by decide +kernel)
open private BoxTrial.VBox6773.whole_ok BoxTrial.VBox6773.node_checks BoxTrial.VBox6773.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6773
/-- archive line 6773: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6773 : BoxMarginAt BoxTrial.VBox6773.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6773.whole_ok BoxTrial.VBox6773.node_checks (by decide +kernel)
theorem marginK_6773 : BoxMarginAt BoxTrial.VBox6773.target (floorOfK 4000 6773 BoxTrial.VBox6773.target) :=
  boxMarginAt_mono marginAt_6773 (by decide +kernel)
open private BoxTrial.VBox6775.whole_ok BoxTrial.VBox6775.node_checks BoxTrial.VBox6775.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6775
/-- archive line 6775: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6775 : BoxMarginAt BoxTrial.VBox6775.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6775.whole_ok BoxTrial.VBox6775.node_checks (by decide +kernel)
theorem marginK_6775 : BoxMarginAt BoxTrial.VBox6775.target (floorOfK 4000 6775 BoxTrial.VBox6775.target) :=
  boxMarginAt_mono marginAt_6775 (by decide +kernel)
open private BoxTrial.VBox6776.whole_ok BoxTrial.VBox6776.node_checks BoxTrial.VBox6776.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6776
/-- archive line 6776: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6776 : BoxMarginAt BoxTrial.VBox6776.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6776.whole_ok BoxTrial.VBox6776.node_checks (by decide +kernel)
theorem marginK_6776 : BoxMarginAt BoxTrial.VBox6776.target (floorOfK 4000 6776 BoxTrial.VBox6776.target) :=
  boxMarginAt_mono marginAt_6776 (by decide +kernel)
open private BoxTrial.VBox6779.whole_ok BoxTrial.VBox6779.node_checks BoxTrial.VBox6779.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6779
/-- archive line 6779: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6779 : BoxMarginAt BoxTrial.VBox6779.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6779.whole_ok BoxTrial.VBox6779.node_checks (by decide +kernel)
theorem marginK_6779 : BoxMarginAt BoxTrial.VBox6779.target (floorOfK 4000 6779 BoxTrial.VBox6779.target) :=
  boxMarginAt_mono marginAt_6779 (by decide +kernel)
open private BoxTrial.VBox6780.whole_ok BoxTrial.VBox6780.node_checks BoxTrial.VBox6780.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6780
/-- archive line 6780: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6780 : BoxMarginAt BoxTrial.VBox6780.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6780.whole_ok BoxTrial.VBox6780.node_checks (by decide +kernel)
theorem marginK_6780 : BoxMarginAt BoxTrial.VBox6780.target (floorOfK 4000 6780 BoxTrial.VBox6780.target) :=
  boxMarginAt_mono marginAt_6780 (by decide +kernel)
open private BoxTrial.VBox6782.whole_ok BoxTrial.VBox6782.node_checks BoxTrial.VBox6782.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6782
/-- archive line 6782: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6782 : BoxMarginAt BoxTrial.VBox6782.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6782.whole_ok BoxTrial.VBox6782.node_checks (by decide +kernel)
theorem marginK_6782 : BoxMarginAt BoxTrial.VBox6782.target (floorOfK 4000 6782 BoxTrial.VBox6782.target) :=
  boxMarginAt_mono marginAt_6782 (by decide +kernel)
open private BoxTrial.VBox6783.whole_ok BoxTrial.VBox6783.node_checks BoxTrial.VBox6783.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6783
/-- archive line 6783: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6783 : BoxMarginAt BoxTrial.VBox6783.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6783.whole_ok BoxTrial.VBox6783.node_checks (by decide +kernel)
theorem marginK_6783 : BoxMarginAt BoxTrial.VBox6783.target (floorOfK 4000 6783 BoxTrial.VBox6783.target) :=
  boxMarginAt_mono marginAt_6783 (by decide +kernel)
open private BoxTrial.VBox6787.whole_ok BoxTrial.VBox6787.node_checks BoxTrial.VBox6787.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6787
/-- archive line 6787: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6787 : BoxMarginAt BoxTrial.VBox6787.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6787.whole_ok BoxTrial.VBox6787.node_checks (by decide +kernel)
theorem marginK_6787 : BoxMarginAt BoxTrial.VBox6787.target (floorOfK 4000 6787 BoxTrial.VBox6787.target) :=
  boxMarginAt_mono marginAt_6787 (by decide +kernel)
open private BoxTrial.VBox6789.whole_ok BoxTrial.VBox6789.node_checks BoxTrial.VBox6789.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6789
/-- archive line 6789: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6789 : BoxMarginAt BoxTrial.VBox6789.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox6789.whole_ok BoxTrial.VBox6789.node_checks (by decide +kernel)
theorem marginK_6789 : BoxMarginAt BoxTrial.VBox6789.target (floorOfK 4000 6789 BoxTrial.VBox6789.target) :=
  boxMarginAt_mono marginAt_6789 (by decide +kernel)
open private BoxTrial.VBox6790.whole_ok BoxTrial.VBox6790.node_checks BoxTrial.VBox6790.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6790
/-- archive line 6790: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6790 : BoxMarginAt BoxTrial.VBox6790.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6790.whole_ok BoxTrial.VBox6790.node_checks (by decide +kernel)
theorem marginK_6790 : BoxMarginAt BoxTrial.VBox6790.target (floorOfK 4000 6790 BoxTrial.VBox6790.target) :=
  boxMarginAt_mono marginAt_6790 (by decide +kernel)
open private BoxTrial.VBox6793.whole_ok BoxTrial.VBox6793.node_checks BoxTrial.VBox6793.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6793
/-- archive line 6793: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6793 : BoxMarginAt BoxTrial.VBox6793.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6793.whole_ok BoxTrial.VBox6793.node_checks (by decide +kernel)
theorem marginK_6793 : BoxMarginAt BoxTrial.VBox6793.target (floorOfK 4000 6793 BoxTrial.VBox6793.target) :=
  boxMarginAt_mono marginAt_6793 (by decide +kernel)
open private BoxTrial.VBox6794.whole_ok BoxTrial.VBox6794.node_checks BoxTrial.VBox6794.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6794
/-- archive line 6794: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6794 : BoxMarginAt BoxTrial.VBox6794.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6794.whole_ok BoxTrial.VBox6794.node_checks (by decide +kernel)
theorem marginK_6794 : BoxMarginAt BoxTrial.VBox6794.target (floorOfK 4000 6794 BoxTrial.VBox6794.target) :=
  boxMarginAt_mono marginAt_6794 (by decide +kernel)
open private BoxTrial.VBox6796.whole_ok BoxTrial.VBox6796.node_checks BoxTrial.VBox6796.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6796
/-- archive line 6796: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6796 : BoxMarginAt BoxTrial.VBox6796.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6796.whole_ok BoxTrial.VBox6796.node_checks (by decide +kernel)
theorem marginK_6796 : BoxMarginAt BoxTrial.VBox6796.target (floorOfK 4000 6796 BoxTrial.VBox6796.target) :=
  boxMarginAt_mono marginAt_6796 (by decide +kernel)
open private BoxTrial.VBox6797.whole_ok BoxTrial.VBox6797.node_checks BoxTrial.VBox6797.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6797
/-- archive line 6797: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6797 : BoxMarginAt BoxTrial.VBox6797.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6797.whole_ok BoxTrial.VBox6797.node_checks (by decide +kernel)
theorem marginK_6797 : BoxMarginAt BoxTrial.VBox6797.target (floorOfK 4000 6797 BoxTrial.VBox6797.target) :=
  boxMarginAt_mono marginAt_6797 (by decide +kernel)
end BoxTrial.VAt_c048
