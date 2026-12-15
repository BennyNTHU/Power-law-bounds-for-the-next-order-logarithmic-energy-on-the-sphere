import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5659
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5666
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5672
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5687
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5688
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5690
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5694
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5695
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5697
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5706
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5708
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5709
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5711
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5715
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5732
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5733
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5735
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5736
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5739
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5740
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5742
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5743
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5747
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5749
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5752
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5756
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5763
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5764
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5766
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5770
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5779
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5780
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5782
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5783
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5786
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5787
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5789
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5790
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5794
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5799
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5806
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5811
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5825
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5826
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5828
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5832
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5833
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5835
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5844
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5845
namespace BoxTrial.VAt_c041
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox5659.whole_ok BoxTrial.VBox5659.node_checks BoxTrial.VBox5659.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5659
/-- archive line 5659: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5659 : BoxMarginAt BoxTrial.VBox5659.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5659.whole_ok BoxTrial.VBox5659.node_checks (by decide +kernel)
theorem marginK_5659 : BoxMarginAt BoxTrial.VBox5659.target (floorOfK 4000 5659 BoxTrial.VBox5659.target) :=
  boxMarginAt_mono marginAt_5659 (by decide +kernel)
open private BoxTrial.VBox5666.whole_ok BoxTrial.VBox5666.node_checks BoxTrial.VBox5666.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5666
/-- archive line 5666: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5666 : BoxMarginAt BoxTrial.VBox5666.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5666.whole_ok BoxTrial.VBox5666.node_checks (by decide +kernel)
theorem marginK_5666 : BoxMarginAt BoxTrial.VBox5666.target (floorOfK 4000 5666 BoxTrial.VBox5666.target) :=
  boxMarginAt_mono marginAt_5666 (by decide +kernel)
open private BoxTrial.VBox5672.whole_ok BoxTrial.VBox5672.node_checks BoxTrial.VBox5672.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5672
/-- archive line 5672: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5672 : BoxMarginAt BoxTrial.VBox5672.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5672.whole_ok BoxTrial.VBox5672.node_checks (by decide +kernel)
theorem marginK_5672 : BoxMarginAt BoxTrial.VBox5672.target (floorOfK 4000 5672 BoxTrial.VBox5672.target) :=
  boxMarginAt_mono marginAt_5672 (by decide +kernel)
open private BoxTrial.VBox5687.whole_ok BoxTrial.VBox5687.node_checks BoxTrial.VBox5687.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5687
/-- archive line 5687: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5687 : BoxMarginAt BoxTrial.VBox5687.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5687.whole_ok BoxTrial.VBox5687.node_checks (by decide +kernel)
theorem marginK_5687 : BoxMarginAt BoxTrial.VBox5687.target (floorOfK 4000 5687 BoxTrial.VBox5687.target) :=
  boxMarginAt_mono marginAt_5687 (by decide +kernel)
open private BoxTrial.VBox5688.whole_ok BoxTrial.VBox5688.node_checks BoxTrial.VBox5688.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5688
/-- archive line 5688: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5688 : BoxMarginAt BoxTrial.VBox5688.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5688.whole_ok BoxTrial.VBox5688.node_checks (by decide +kernel)
theorem marginK_5688 : BoxMarginAt BoxTrial.VBox5688.target (floorOfK 4000 5688 BoxTrial.VBox5688.target) :=
  boxMarginAt_mono marginAt_5688 (by decide +kernel)
open private BoxTrial.VBox5690.whole_ok BoxTrial.VBox5690.node_checks BoxTrial.VBox5690.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5690
/-- archive line 5690: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5690 : BoxMarginAt BoxTrial.VBox5690.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5690.whole_ok BoxTrial.VBox5690.node_checks (by decide +kernel)
theorem marginK_5690 : BoxMarginAt BoxTrial.VBox5690.target (floorOfK 4000 5690 BoxTrial.VBox5690.target) :=
  boxMarginAt_mono marginAt_5690 (by decide +kernel)
open private BoxTrial.VBox5694.whole_ok BoxTrial.VBox5694.node_checks BoxTrial.VBox5694.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5694
/-- archive line 5694: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5694 : BoxMarginAt BoxTrial.VBox5694.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5694.whole_ok BoxTrial.VBox5694.node_checks (by decide +kernel)
theorem marginK_5694 : BoxMarginAt BoxTrial.VBox5694.target (floorOfK 4000 5694 BoxTrial.VBox5694.target) :=
  boxMarginAt_mono marginAt_5694 (by decide +kernel)
open private BoxTrial.VBox5695.whole_ok BoxTrial.VBox5695.node_checks BoxTrial.VBox5695.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5695
/-- archive line 5695: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5695 : BoxMarginAt BoxTrial.VBox5695.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5695.whole_ok BoxTrial.VBox5695.node_checks (by decide +kernel)
theorem marginK_5695 : BoxMarginAt BoxTrial.VBox5695.target (floorOfK 4000 5695 BoxTrial.VBox5695.target) :=
  boxMarginAt_mono marginAt_5695 (by decide +kernel)
open private BoxTrial.VBox5697.whole_ok BoxTrial.VBox5697.node_checks BoxTrial.VBox5697.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5697
/-- archive line 5697: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5697 : BoxMarginAt BoxTrial.VBox5697.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5697.whole_ok BoxTrial.VBox5697.node_checks (by decide +kernel)
theorem marginK_5697 : BoxMarginAt BoxTrial.VBox5697.target (floorOfK 4000 5697 BoxTrial.VBox5697.target) :=
  boxMarginAt_mono marginAt_5697 (by decide +kernel)
open private BoxTrial.VBox5706.whole_ok BoxTrial.VBox5706.node_checks BoxTrial.VBox5706.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5706
/-- archive line 5706: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5706 : BoxMarginAt BoxTrial.VBox5706.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5706.whole_ok BoxTrial.VBox5706.node_checks (by decide +kernel)
theorem marginK_5706 : BoxMarginAt BoxTrial.VBox5706.target (floorOfK 4000 5706 BoxTrial.VBox5706.target) :=
  boxMarginAt_mono marginAt_5706 (by decide +kernel)
open private BoxTrial.VBox5708.whole_ok BoxTrial.VBox5708.node_checks BoxTrial.VBox5708.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5708
/-- archive line 5708: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5708 : BoxMarginAt BoxTrial.VBox5708.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5708.whole_ok BoxTrial.VBox5708.node_checks (by decide +kernel)
theorem marginK_5708 : BoxMarginAt BoxTrial.VBox5708.target (floorOfK 4000 5708 BoxTrial.VBox5708.target) :=
  boxMarginAt_mono marginAt_5708 (by decide +kernel)
open private BoxTrial.VBox5709.whole_ok BoxTrial.VBox5709.node_checks BoxTrial.VBox5709.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5709
/-- archive line 5709: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5709 : BoxMarginAt BoxTrial.VBox5709.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5709.whole_ok BoxTrial.VBox5709.node_checks (by decide +kernel)
theorem marginK_5709 : BoxMarginAt BoxTrial.VBox5709.target (floorOfK 4000 5709 BoxTrial.VBox5709.target) :=
  boxMarginAt_mono marginAt_5709 (by decide +kernel)
open private BoxTrial.VBox5711.whole_ok BoxTrial.VBox5711.node_checks BoxTrial.VBox5711.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5711
/-- archive line 5711: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5711 : BoxMarginAt BoxTrial.VBox5711.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5711.whole_ok BoxTrial.VBox5711.node_checks (by decide +kernel)
theorem marginK_5711 : BoxMarginAt BoxTrial.VBox5711.target (floorOfK 4000 5711 BoxTrial.VBox5711.target) :=
  boxMarginAt_mono marginAt_5711 (by decide +kernel)
open private BoxTrial.VBox5715.whole_ok BoxTrial.VBox5715.node_checks BoxTrial.VBox5715.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5715
/-- archive line 5715: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5715 : BoxMarginAt BoxTrial.VBox5715.target (19/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5715.whole_ok BoxTrial.VBox5715.node_checks (by decide +kernel)
theorem marginK_5715 : BoxMarginAt BoxTrial.VBox5715.target (floorOfK 4000 5715 BoxTrial.VBox5715.target) :=
  boxMarginAt_mono marginAt_5715 (by decide +kernel)
open private BoxTrial.VBox5732.whole_ok BoxTrial.VBox5732.node_checks BoxTrial.VBox5732.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5732
/-- archive line 5732: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5732 : BoxMarginAt BoxTrial.VBox5732.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5732.whole_ok BoxTrial.VBox5732.node_checks (by decide +kernel)
theorem marginK_5732 : BoxMarginAt BoxTrial.VBox5732.target (floorOfK 4000 5732 BoxTrial.VBox5732.target) :=
  boxMarginAt_mono marginAt_5732 (by decide +kernel)
open private BoxTrial.VBox5733.whole_ok BoxTrial.VBox5733.node_checks BoxTrial.VBox5733.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5733
/-- archive line 5733: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5733 : BoxMarginAt BoxTrial.VBox5733.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5733.whole_ok BoxTrial.VBox5733.node_checks (by decide +kernel)
theorem marginK_5733 : BoxMarginAt BoxTrial.VBox5733.target (floorOfK 4000 5733 BoxTrial.VBox5733.target) :=
  boxMarginAt_mono marginAt_5733 (by decide +kernel)
open private BoxTrial.VBox5735.whole_ok BoxTrial.VBox5735.node_checks BoxTrial.VBox5735.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5735
/-- archive line 5735: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5735 : BoxMarginAt BoxTrial.VBox5735.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5735.whole_ok BoxTrial.VBox5735.node_checks (by decide +kernel)
theorem marginK_5735 : BoxMarginAt BoxTrial.VBox5735.target (floorOfK 4000 5735 BoxTrial.VBox5735.target) :=
  boxMarginAt_mono marginAt_5735 (by decide +kernel)
open private BoxTrial.VBox5736.whole_ok BoxTrial.VBox5736.node_checks BoxTrial.VBox5736.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5736
/-- archive line 5736: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5736 : BoxMarginAt BoxTrial.VBox5736.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5736.whole_ok BoxTrial.VBox5736.node_checks (by decide +kernel)
theorem marginK_5736 : BoxMarginAt BoxTrial.VBox5736.target (floorOfK 4000 5736 BoxTrial.VBox5736.target) :=
  boxMarginAt_mono marginAt_5736 (by decide +kernel)
open private BoxTrial.VBox5739.whole_ok BoxTrial.VBox5739.node_checks BoxTrial.VBox5739.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5739
/-- archive line 5739: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5739 : BoxMarginAt BoxTrial.VBox5739.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5739.whole_ok BoxTrial.VBox5739.node_checks (by decide +kernel)
theorem marginK_5739 : BoxMarginAt BoxTrial.VBox5739.target (floorOfK 4000 5739 BoxTrial.VBox5739.target) :=
  boxMarginAt_mono marginAt_5739 (by decide +kernel)
open private BoxTrial.VBox5740.whole_ok BoxTrial.VBox5740.node_checks BoxTrial.VBox5740.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5740
/-- archive line 5740: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5740 : BoxMarginAt BoxTrial.VBox5740.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5740.whole_ok BoxTrial.VBox5740.node_checks (by decide +kernel)
theorem marginK_5740 : BoxMarginAt BoxTrial.VBox5740.target (floorOfK 4000 5740 BoxTrial.VBox5740.target) :=
  boxMarginAt_mono marginAt_5740 (by decide +kernel)
open private BoxTrial.VBox5742.whole_ok BoxTrial.VBox5742.node_checks BoxTrial.VBox5742.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5742
/-- archive line 5742: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5742 : BoxMarginAt BoxTrial.VBox5742.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5742.whole_ok BoxTrial.VBox5742.node_checks (by decide +kernel)
theorem marginK_5742 : BoxMarginAt BoxTrial.VBox5742.target (floorOfK 4000 5742 BoxTrial.VBox5742.target) :=
  boxMarginAt_mono marginAt_5742 (by decide +kernel)
open private BoxTrial.VBox5743.whole_ok BoxTrial.VBox5743.node_checks BoxTrial.VBox5743.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5743
/-- archive line 5743: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5743 : BoxMarginAt BoxTrial.VBox5743.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5743.whole_ok BoxTrial.VBox5743.node_checks (by decide +kernel)
theorem marginK_5743 : BoxMarginAt BoxTrial.VBox5743.target (floorOfK 4000 5743 BoxTrial.VBox5743.target) :=
  boxMarginAt_mono marginAt_5743 (by decide +kernel)
open private BoxTrial.VBox5747.whole_ok BoxTrial.VBox5747.node_checks BoxTrial.VBox5747.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5747
/-- archive line 5747: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5747 : BoxMarginAt BoxTrial.VBox5747.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5747.whole_ok BoxTrial.VBox5747.node_checks (by decide +kernel)
theorem marginK_5747 : BoxMarginAt BoxTrial.VBox5747.target (floorOfK 4000 5747 BoxTrial.VBox5747.target) :=
  boxMarginAt_mono marginAt_5747 (by decide +kernel)
open private BoxTrial.VBox5749.whole_ok BoxTrial.VBox5749.node_checks BoxTrial.VBox5749.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5749
/-- archive line 5749: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5749 : BoxMarginAt BoxTrial.VBox5749.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5749.whole_ok BoxTrial.VBox5749.node_checks (by decide +kernel)
theorem marginK_5749 : BoxMarginAt BoxTrial.VBox5749.target (floorOfK 4000 5749 BoxTrial.VBox5749.target) :=
  boxMarginAt_mono marginAt_5749 (by decide +kernel)
open private BoxTrial.VBox5752.whole_ok BoxTrial.VBox5752.node_checks BoxTrial.VBox5752.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5752
/-- archive line 5752: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5752 : BoxMarginAt BoxTrial.VBox5752.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5752.whole_ok BoxTrial.VBox5752.node_checks (by decide +kernel)
theorem marginK_5752 : BoxMarginAt BoxTrial.VBox5752.target (floorOfK 4000 5752 BoxTrial.VBox5752.target) :=
  boxMarginAt_mono marginAt_5752 (by decide +kernel)
open private BoxTrial.VBox5756.whole_ok BoxTrial.VBox5756.node_checks BoxTrial.VBox5756.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5756
/-- archive line 5756: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5756 : BoxMarginAt BoxTrial.VBox5756.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5756.whole_ok BoxTrial.VBox5756.node_checks (by decide +kernel)
theorem marginK_5756 : BoxMarginAt BoxTrial.VBox5756.target (floorOfK 4000 5756 BoxTrial.VBox5756.target) :=
  boxMarginAt_mono marginAt_5756 (by decide +kernel)
open private BoxTrial.VBox5763.whole_ok BoxTrial.VBox5763.node_checks BoxTrial.VBox5763.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5763
/-- archive line 5763: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5763 : BoxMarginAt BoxTrial.VBox5763.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5763.whole_ok BoxTrial.VBox5763.node_checks (by decide +kernel)
theorem marginK_5763 : BoxMarginAt BoxTrial.VBox5763.target (floorOfK 4000 5763 BoxTrial.VBox5763.target) :=
  boxMarginAt_mono marginAt_5763 (by decide +kernel)
open private BoxTrial.VBox5764.whole_ok BoxTrial.VBox5764.node_checks BoxTrial.VBox5764.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5764
/-- archive line 5764: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5764 : BoxMarginAt BoxTrial.VBox5764.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox5764.whole_ok BoxTrial.VBox5764.node_checks (by decide +kernel)
theorem marginK_5764 : BoxMarginAt BoxTrial.VBox5764.target (floorOfK 4000 5764 BoxTrial.VBox5764.target) :=
  boxMarginAt_mono marginAt_5764 (by decide +kernel)
open private BoxTrial.VBox5766.whole_ok BoxTrial.VBox5766.node_checks BoxTrial.VBox5766.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5766
/-- archive line 5766: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5766 : BoxMarginAt BoxTrial.VBox5766.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5766.whole_ok BoxTrial.VBox5766.node_checks (by decide +kernel)
theorem marginK_5766 : BoxMarginAt BoxTrial.VBox5766.target (floorOfK 4000 5766 BoxTrial.VBox5766.target) :=
  boxMarginAt_mono marginAt_5766 (by decide +kernel)
open private BoxTrial.VBox5770.whole_ok BoxTrial.VBox5770.node_checks BoxTrial.VBox5770.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5770
/-- archive line 5770: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5770 : BoxMarginAt BoxTrial.VBox5770.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5770.whole_ok BoxTrial.VBox5770.node_checks (by decide +kernel)
theorem marginK_5770 : BoxMarginAt BoxTrial.VBox5770.target (floorOfK 4000 5770 BoxTrial.VBox5770.target) :=
  boxMarginAt_mono marginAt_5770 (by decide +kernel)
open private BoxTrial.VBox5779.whole_ok BoxTrial.VBox5779.node_checks BoxTrial.VBox5779.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5779
/-- archive line 5779: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5779 : BoxMarginAt BoxTrial.VBox5779.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5779.whole_ok BoxTrial.VBox5779.node_checks (by decide +kernel)
theorem marginK_5779 : BoxMarginAt BoxTrial.VBox5779.target (floorOfK 4000 5779 BoxTrial.VBox5779.target) :=
  boxMarginAt_mono marginAt_5779 (by decide +kernel)
open private BoxTrial.VBox5780.whole_ok BoxTrial.VBox5780.node_checks BoxTrial.VBox5780.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5780
/-- archive line 5780: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5780 : BoxMarginAt BoxTrial.VBox5780.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5780.whole_ok BoxTrial.VBox5780.node_checks (by decide +kernel)
theorem marginK_5780 : BoxMarginAt BoxTrial.VBox5780.target (floorOfK 4000 5780 BoxTrial.VBox5780.target) :=
  boxMarginAt_mono marginAt_5780 (by decide +kernel)
open private BoxTrial.VBox5782.whole_ok BoxTrial.VBox5782.node_checks BoxTrial.VBox5782.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5782
/-- archive line 5782: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5782 : BoxMarginAt BoxTrial.VBox5782.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5782.whole_ok BoxTrial.VBox5782.node_checks (by decide +kernel)
theorem marginK_5782 : BoxMarginAt BoxTrial.VBox5782.target (floorOfK 4000 5782 BoxTrial.VBox5782.target) :=
  boxMarginAt_mono marginAt_5782 (by decide +kernel)
open private BoxTrial.VBox5783.whole_ok BoxTrial.VBox5783.node_checks BoxTrial.VBox5783.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5783
/-- archive line 5783: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5783 : BoxMarginAt BoxTrial.VBox5783.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5783.whole_ok BoxTrial.VBox5783.node_checks (by decide +kernel)
theorem marginK_5783 : BoxMarginAt BoxTrial.VBox5783.target (floorOfK 4000 5783 BoxTrial.VBox5783.target) :=
  boxMarginAt_mono marginAt_5783 (by decide +kernel)
open private BoxTrial.VBox5786.whole_ok BoxTrial.VBox5786.node_checks BoxTrial.VBox5786.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5786
/-- archive line 5786: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5786 : BoxMarginAt BoxTrial.VBox5786.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5786.whole_ok BoxTrial.VBox5786.node_checks (by decide +kernel)
theorem marginK_5786 : BoxMarginAt BoxTrial.VBox5786.target (floorOfK 4000 5786 BoxTrial.VBox5786.target) :=
  boxMarginAt_mono marginAt_5786 (by decide +kernel)
open private BoxTrial.VBox5787.whole_ok BoxTrial.VBox5787.node_checks BoxTrial.VBox5787.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5787
/-- archive line 5787: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5787 : BoxMarginAt BoxTrial.VBox5787.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5787.whole_ok BoxTrial.VBox5787.node_checks (by decide +kernel)
theorem marginK_5787 : BoxMarginAt BoxTrial.VBox5787.target (floorOfK 4000 5787 BoxTrial.VBox5787.target) :=
  boxMarginAt_mono marginAt_5787 (by decide +kernel)
open private BoxTrial.VBox5789.whole_ok BoxTrial.VBox5789.node_checks BoxTrial.VBox5789.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5789
/-- archive line 5789: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5789 : BoxMarginAt BoxTrial.VBox5789.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5789.whole_ok BoxTrial.VBox5789.node_checks (by decide +kernel)
theorem marginK_5789 : BoxMarginAt BoxTrial.VBox5789.target (floorOfK 4000 5789 BoxTrial.VBox5789.target) :=
  boxMarginAt_mono marginAt_5789 (by decide +kernel)
open private BoxTrial.VBox5790.whole_ok BoxTrial.VBox5790.node_checks BoxTrial.VBox5790.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5790
/-- archive line 5790: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5790 : BoxMarginAt BoxTrial.VBox5790.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5790.whole_ok BoxTrial.VBox5790.node_checks (by decide +kernel)
theorem marginK_5790 : BoxMarginAt BoxTrial.VBox5790.target (floorOfK 4000 5790 BoxTrial.VBox5790.target) :=
  boxMarginAt_mono marginAt_5790 (by decide +kernel)
open private BoxTrial.VBox5794.whole_ok BoxTrial.VBox5794.node_checks BoxTrial.VBox5794.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5794
/-- archive line 5794: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5794 : BoxMarginAt BoxTrial.VBox5794.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5794.whole_ok BoxTrial.VBox5794.node_checks (by decide +kernel)
theorem marginK_5794 : BoxMarginAt BoxTrial.VBox5794.target (floorOfK 4000 5794 BoxTrial.VBox5794.target) :=
  boxMarginAt_mono marginAt_5794 (by decide +kernel)
open private BoxTrial.VBox5799.whole_ok BoxTrial.VBox5799.node_checks BoxTrial.VBox5799.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5799
/-- archive line 5799: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5799 : BoxMarginAt BoxTrial.VBox5799.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5799.whole_ok BoxTrial.VBox5799.node_checks (by decide +kernel)
theorem marginK_5799 : BoxMarginAt BoxTrial.VBox5799.target (floorOfK 4000 5799 BoxTrial.VBox5799.target) :=
  boxMarginAt_mono marginAt_5799 (by decide +kernel)
open private BoxTrial.VBox5806.whole_ok BoxTrial.VBox5806.node_checks BoxTrial.VBox5806.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5806
/-- archive line 5806: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5806 : BoxMarginAt BoxTrial.VBox5806.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5806.whole_ok BoxTrial.VBox5806.node_checks (by decide +kernel)
theorem marginK_5806 : BoxMarginAt BoxTrial.VBox5806.target (floorOfK 4000 5806 BoxTrial.VBox5806.target) :=
  boxMarginAt_mono marginAt_5806 (by decide +kernel)
open private BoxTrial.VBox5811.whole_ok BoxTrial.VBox5811.node_checks BoxTrial.VBox5811.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5811
/-- archive line 5811: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5811 : BoxMarginAt BoxTrial.VBox5811.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5811.whole_ok BoxTrial.VBox5811.node_checks (by decide +kernel)
theorem marginK_5811 : BoxMarginAt BoxTrial.VBox5811.target (floorOfK 4000 5811 BoxTrial.VBox5811.target) :=
  boxMarginAt_mono marginAt_5811 (by decide +kernel)
open private BoxTrial.VBox5825.whole_ok BoxTrial.VBox5825.node_checks BoxTrial.VBox5825.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5825
/-- archive line 5825: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5825 : BoxMarginAt BoxTrial.VBox5825.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5825.whole_ok BoxTrial.VBox5825.node_checks (by decide +kernel)
theorem marginK_5825 : BoxMarginAt BoxTrial.VBox5825.target (floorOfK 4000 5825 BoxTrial.VBox5825.target) :=
  boxMarginAt_mono marginAt_5825 (by decide +kernel)
open private BoxTrial.VBox5826.whole_ok BoxTrial.VBox5826.node_checks BoxTrial.VBox5826.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5826
/-- archive line 5826: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5826 : BoxMarginAt BoxTrial.VBox5826.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5826.whole_ok BoxTrial.VBox5826.node_checks (by decide +kernel)
theorem marginK_5826 : BoxMarginAt BoxTrial.VBox5826.target (floorOfK 4000 5826 BoxTrial.VBox5826.target) :=
  boxMarginAt_mono marginAt_5826 (by decide +kernel)
open private BoxTrial.VBox5828.whole_ok BoxTrial.VBox5828.node_checks BoxTrial.VBox5828.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5828
/-- archive line 5828: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5828 : BoxMarginAt BoxTrial.VBox5828.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5828.whole_ok BoxTrial.VBox5828.node_checks (by decide +kernel)
theorem marginK_5828 : BoxMarginAt BoxTrial.VBox5828.target (floorOfK 4000 5828 BoxTrial.VBox5828.target) :=
  boxMarginAt_mono marginAt_5828 (by decide +kernel)
open private BoxTrial.VBox5832.whole_ok BoxTrial.VBox5832.node_checks BoxTrial.VBox5832.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5832
/-- archive line 5832: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5832 : BoxMarginAt BoxTrial.VBox5832.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5832.whole_ok BoxTrial.VBox5832.node_checks (by decide +kernel)
theorem marginK_5832 : BoxMarginAt BoxTrial.VBox5832.target (floorOfK 4000 5832 BoxTrial.VBox5832.target) :=
  boxMarginAt_mono marginAt_5832 (by decide +kernel)
open private BoxTrial.VBox5833.whole_ok BoxTrial.VBox5833.node_checks BoxTrial.VBox5833.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5833
/-- archive line 5833: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5833 : BoxMarginAt BoxTrial.VBox5833.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5833.whole_ok BoxTrial.VBox5833.node_checks (by decide +kernel)
theorem marginK_5833 : BoxMarginAt BoxTrial.VBox5833.target (floorOfK 4000 5833 BoxTrial.VBox5833.target) :=
  boxMarginAt_mono marginAt_5833 (by decide +kernel)
open private BoxTrial.VBox5835.whole_ok BoxTrial.VBox5835.node_checks BoxTrial.VBox5835.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5835
/-- archive line 5835: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5835 : BoxMarginAt BoxTrial.VBox5835.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5835.whole_ok BoxTrial.VBox5835.node_checks (by decide +kernel)
theorem marginK_5835 : BoxMarginAt BoxTrial.VBox5835.target (floorOfK 4000 5835 BoxTrial.VBox5835.target) :=
  boxMarginAt_mono marginAt_5835 (by decide +kernel)
open private BoxTrial.VBox5844.whole_ok BoxTrial.VBox5844.node_checks BoxTrial.VBox5844.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5844
/-- archive line 5844: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5844 : BoxMarginAt BoxTrial.VBox5844.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5844.whole_ok BoxTrial.VBox5844.node_checks (by decide +kernel)
theorem marginK_5844 : BoxMarginAt BoxTrial.VBox5844.target (floorOfK 4000 5844 BoxTrial.VBox5844.target) :=
  boxMarginAt_mono marginAt_5844 (by decide +kernel)
open private BoxTrial.VBox5845.whole_ok BoxTrial.VBox5845.node_checks BoxTrial.VBox5845.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5845
/-- archive line 5845: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5845 : BoxMarginAt BoxTrial.VBox5845.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5845.whole_ok BoxTrial.VBox5845.node_checks (by decide +kernel)
theorem marginK_5845 : BoxMarginAt BoxTrial.VBox5845.target (floorOfK 4000 5845 BoxTrial.VBox5845.target) :=
  boxMarginAt_mono marginAt_5845 (by decide +kernel)
end BoxTrial.VAt_c041
