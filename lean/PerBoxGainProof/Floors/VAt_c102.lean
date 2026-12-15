import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16681
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16682
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16686
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16687
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16690
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16695
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16702
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16705
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16710
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16715
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16724
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16725
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16727
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16728
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16731
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16732
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16734
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16739
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16747
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16760
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16763
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16767
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16770
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16774
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16775
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16777
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16781
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16788
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16789
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16791
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16795
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16805
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16808
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16812
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16819
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16827
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16840
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16841
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16843
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16844
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16847
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16849
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16850
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16852
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16854
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16855
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16860
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16861
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16863
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16864
namespace BoxTrial.VAt_c102
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox16681.whole_ok BoxTrial.VBox16681.node_checks BoxTrial.VBox16681.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16681
/-- archive line 16681: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16681 : BoxMarginAt BoxTrial.VBox16681.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16681.whole_ok BoxTrial.VBox16681.node_checks (by decide +kernel)
theorem marginK_16681 : BoxMarginAt BoxTrial.VBox16681.target (floorOfK 4000 16681 BoxTrial.VBox16681.target) :=
  boxMarginAt_mono marginAt_16681 (by decide +kernel)
open private BoxTrial.VBox16682.whole_ok BoxTrial.VBox16682.node_checks BoxTrial.VBox16682.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16682
/-- archive line 16682: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16682 : BoxMarginAt BoxTrial.VBox16682.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16682.whole_ok BoxTrial.VBox16682.node_checks (by decide +kernel)
theorem marginK_16682 : BoxMarginAt BoxTrial.VBox16682.target (floorOfK 4000 16682 BoxTrial.VBox16682.target) :=
  boxMarginAt_mono marginAt_16682 (by decide +kernel)
open private BoxTrial.VBox16686.whole_ok BoxTrial.VBox16686.node_checks BoxTrial.VBox16686.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16686
/-- archive line 16686: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16686 : BoxMarginAt BoxTrial.VBox16686.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16686.whole_ok BoxTrial.VBox16686.node_checks (by decide +kernel)
theorem marginK_16686 : BoxMarginAt BoxTrial.VBox16686.target (floorOfK 4000 16686 BoxTrial.VBox16686.target) :=
  boxMarginAt_mono marginAt_16686 (by decide +kernel)
open private BoxTrial.VBox16687.whole_ok BoxTrial.VBox16687.node_checks BoxTrial.VBox16687.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16687
/-- archive line 16687: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16687 : BoxMarginAt BoxTrial.VBox16687.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16687.whole_ok BoxTrial.VBox16687.node_checks (by decide +kernel)
theorem marginK_16687 : BoxMarginAt BoxTrial.VBox16687.target (floorOfK 4000 16687 BoxTrial.VBox16687.target) :=
  boxMarginAt_mono marginAt_16687 (by decide +kernel)
open private BoxTrial.VBox16690.whole_ok BoxTrial.VBox16690.node_checks BoxTrial.VBox16690.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16690
/-- archive line 16690: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16690 : BoxMarginAt BoxTrial.VBox16690.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16690.whole_ok BoxTrial.VBox16690.node_checks (by decide +kernel)
theorem marginK_16690 : BoxMarginAt BoxTrial.VBox16690.target (floorOfK 4000 16690 BoxTrial.VBox16690.target) :=
  boxMarginAt_mono marginAt_16690 (by decide +kernel)
open private BoxTrial.VBox16695.whole_ok BoxTrial.VBox16695.node_checks BoxTrial.VBox16695.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16695
/-- archive line 16695: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16695 : BoxMarginAt BoxTrial.VBox16695.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16695.whole_ok BoxTrial.VBox16695.node_checks (by decide +kernel)
theorem marginK_16695 : BoxMarginAt BoxTrial.VBox16695.target (floorOfK 4000 16695 BoxTrial.VBox16695.target) :=
  boxMarginAt_mono marginAt_16695 (by decide +kernel)
open private BoxTrial.VBox16702.whole_ok BoxTrial.VBox16702.node_checks BoxTrial.VBox16702.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16702
/-- archive line 16702: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16702 : BoxMarginAt BoxTrial.VBox16702.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16702.whole_ok BoxTrial.VBox16702.node_checks (by decide +kernel)
theorem marginK_16702 : BoxMarginAt BoxTrial.VBox16702.target (floorOfK 4000 16702 BoxTrial.VBox16702.target) :=
  boxMarginAt_mono marginAt_16702 (by decide +kernel)
open private BoxTrial.VBox16705.whole_ok BoxTrial.VBox16705.node_checks BoxTrial.VBox16705.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16705
/-- archive line 16705: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16705 : BoxMarginAt BoxTrial.VBox16705.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16705.whole_ok BoxTrial.VBox16705.node_checks (by decide +kernel)
theorem marginK_16705 : BoxMarginAt BoxTrial.VBox16705.target (floorOfK 4000 16705 BoxTrial.VBox16705.target) :=
  boxMarginAt_mono marginAt_16705 (by decide +kernel)
open private BoxTrial.VBox16710.whole_ok BoxTrial.VBox16710.node_checks BoxTrial.VBox16710.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16710
/-- archive line 16710: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16710 : BoxMarginAt BoxTrial.VBox16710.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox16710.whole_ok BoxTrial.VBox16710.node_checks (by decide +kernel)
theorem marginK_16710 : BoxMarginAt BoxTrial.VBox16710.target (floorOfK 4000 16710 BoxTrial.VBox16710.target) :=
  boxMarginAt_mono marginAt_16710 (by decide +kernel)
open private BoxTrial.VBox16715.whole_ok BoxTrial.VBox16715.node_checks BoxTrial.VBox16715.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16715
/-- archive line 16715: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16715 : BoxMarginAt BoxTrial.VBox16715.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16715.whole_ok BoxTrial.VBox16715.node_checks (by decide +kernel)
theorem marginK_16715 : BoxMarginAt BoxTrial.VBox16715.target (floorOfK 4000 16715 BoxTrial.VBox16715.target) :=
  boxMarginAt_mono marginAt_16715 (by decide +kernel)
open private BoxTrial.VBox16724.whole_ok BoxTrial.VBox16724.node_checks BoxTrial.VBox16724.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16724
/-- archive line 16724: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16724 : BoxMarginAt BoxTrial.VBox16724.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox16724.whole_ok BoxTrial.VBox16724.node_checks (by decide +kernel)
theorem marginK_16724 : BoxMarginAt BoxTrial.VBox16724.target (floorOfK 4000 16724 BoxTrial.VBox16724.target) :=
  boxMarginAt_mono marginAt_16724 (by decide +kernel)
open private BoxTrial.VBox16725.whole_ok BoxTrial.VBox16725.node_checks BoxTrial.VBox16725.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16725
/-- archive line 16725: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16725 : BoxMarginAt BoxTrial.VBox16725.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16725.whole_ok BoxTrial.VBox16725.node_checks (by decide +kernel)
theorem marginK_16725 : BoxMarginAt BoxTrial.VBox16725.target (floorOfK 4000 16725 BoxTrial.VBox16725.target) :=
  boxMarginAt_mono marginAt_16725 (by decide +kernel)
open private BoxTrial.VBox16727.whole_ok BoxTrial.VBox16727.node_checks BoxTrial.VBox16727.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16727
/-- archive line 16727: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16727 : BoxMarginAt BoxTrial.VBox16727.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16727.whole_ok BoxTrial.VBox16727.node_checks (by decide +kernel)
theorem marginK_16727 : BoxMarginAt BoxTrial.VBox16727.target (floorOfK 4000 16727 BoxTrial.VBox16727.target) :=
  boxMarginAt_mono marginAt_16727 (by decide +kernel)
open private BoxTrial.VBox16728.whole_ok BoxTrial.VBox16728.node_checks BoxTrial.VBox16728.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16728
/-- archive line 16728: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16728 : BoxMarginAt BoxTrial.VBox16728.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16728.whole_ok BoxTrial.VBox16728.node_checks (by decide +kernel)
theorem marginK_16728 : BoxMarginAt BoxTrial.VBox16728.target (floorOfK 4000 16728 BoxTrial.VBox16728.target) :=
  boxMarginAt_mono marginAt_16728 (by decide +kernel)
open private BoxTrial.VBox16731.whole_ok BoxTrial.VBox16731.node_checks BoxTrial.VBox16731.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16731
/-- archive line 16731: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16731 : BoxMarginAt BoxTrial.VBox16731.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16731.whole_ok BoxTrial.VBox16731.node_checks (by decide +kernel)
theorem marginK_16731 : BoxMarginAt BoxTrial.VBox16731.target (floorOfK 4000 16731 BoxTrial.VBox16731.target) :=
  boxMarginAt_mono marginAt_16731 (by decide +kernel)
open private BoxTrial.VBox16732.whole_ok BoxTrial.VBox16732.node_checks BoxTrial.VBox16732.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16732
/-- archive line 16732: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16732 : BoxMarginAt BoxTrial.VBox16732.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16732.whole_ok BoxTrial.VBox16732.node_checks (by decide +kernel)
theorem marginK_16732 : BoxMarginAt BoxTrial.VBox16732.target (floorOfK 4000 16732 BoxTrial.VBox16732.target) :=
  boxMarginAt_mono marginAt_16732 (by decide +kernel)
open private BoxTrial.VBox16734.whole_ok BoxTrial.VBox16734.node_checks BoxTrial.VBox16734.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16734
/-- archive line 16734: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16734 : BoxMarginAt BoxTrial.VBox16734.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16734.whole_ok BoxTrial.VBox16734.node_checks (by decide +kernel)
theorem marginK_16734 : BoxMarginAt BoxTrial.VBox16734.target (floorOfK 4000 16734 BoxTrial.VBox16734.target) :=
  boxMarginAt_mono marginAt_16734 (by decide +kernel)
open private BoxTrial.VBox16739.whole_ok BoxTrial.VBox16739.node_checks BoxTrial.VBox16739.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16739
/-- archive line 16739: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16739 : BoxMarginAt BoxTrial.VBox16739.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16739.whole_ok BoxTrial.VBox16739.node_checks (by decide +kernel)
theorem marginK_16739 : BoxMarginAt BoxTrial.VBox16739.target (floorOfK 4000 16739 BoxTrial.VBox16739.target) :=
  boxMarginAt_mono marginAt_16739 (by decide +kernel)
open private BoxTrial.VBox16747.whole_ok BoxTrial.VBox16747.node_checks BoxTrial.VBox16747.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16747
/-- archive line 16747: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16747 : BoxMarginAt BoxTrial.VBox16747.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16747.whole_ok BoxTrial.VBox16747.node_checks (by decide +kernel)
theorem marginK_16747 : BoxMarginAt BoxTrial.VBox16747.target (floorOfK 4000 16747 BoxTrial.VBox16747.target) :=
  boxMarginAt_mono marginAt_16747 (by decide +kernel)
open private BoxTrial.VBox16760.whole_ok BoxTrial.VBox16760.node_checks BoxTrial.VBox16760.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16760
/-- archive line 16760: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16760 : BoxMarginAt BoxTrial.VBox16760.target (89/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16760.whole_ok BoxTrial.VBox16760.node_checks (by decide +kernel)
theorem marginK_16760 : BoxMarginAt BoxTrial.VBox16760.target (floorOfK 4000 16760 BoxTrial.VBox16760.target) :=
  boxMarginAt_mono marginAt_16760 (by decide +kernel)
open private BoxTrial.VBox16763.whole_ok BoxTrial.VBox16763.node_checks BoxTrial.VBox16763.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16763
/-- archive line 16763: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16763 : BoxMarginAt BoxTrial.VBox16763.target (93/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16763.whole_ok BoxTrial.VBox16763.node_checks (by decide +kernel)
theorem marginK_16763 : BoxMarginAt BoxTrial.VBox16763.target (floorOfK 4000 16763 BoxTrial.VBox16763.target) :=
  boxMarginAt_mono marginAt_16763 (by decide +kernel)
open private BoxTrial.VBox16767.whole_ok BoxTrial.VBox16767.node_checks BoxTrial.VBox16767.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16767
/-- archive line 16767: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16767 : BoxMarginAt BoxTrial.VBox16767.target (23/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16767.whole_ok BoxTrial.VBox16767.node_checks (by decide +kernel)
theorem marginK_16767 : BoxMarginAt BoxTrial.VBox16767.target (floorOfK 4000 16767 BoxTrial.VBox16767.target) :=
  boxMarginAt_mono marginAt_16767 (by decide +kernel)
open private BoxTrial.VBox16770.whole_ok BoxTrial.VBox16770.node_checks BoxTrial.VBox16770.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16770
/-- archive line 16770: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16770 : BoxMarginAt BoxTrial.VBox16770.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16770.whole_ok BoxTrial.VBox16770.node_checks (by decide +kernel)
theorem marginK_16770 : BoxMarginAt BoxTrial.VBox16770.target (floorOfK 4000 16770 BoxTrial.VBox16770.target) :=
  boxMarginAt_mono marginAt_16770 (by decide +kernel)
open private BoxTrial.VBox16774.whole_ok BoxTrial.VBox16774.node_checks BoxTrial.VBox16774.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16774
/-- archive line 16774: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16774 : BoxMarginAt BoxTrial.VBox16774.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16774.whole_ok BoxTrial.VBox16774.node_checks (by decide +kernel)
theorem marginK_16774 : BoxMarginAt BoxTrial.VBox16774.target (floorOfK 4000 16774 BoxTrial.VBox16774.target) :=
  boxMarginAt_mono marginAt_16774 (by decide +kernel)
open private BoxTrial.VBox16775.whole_ok BoxTrial.VBox16775.node_checks BoxTrial.VBox16775.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16775
/-- archive line 16775: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16775 : BoxMarginAt BoxTrial.VBox16775.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16775.whole_ok BoxTrial.VBox16775.node_checks (by decide +kernel)
theorem marginK_16775 : BoxMarginAt BoxTrial.VBox16775.target (floorOfK 4000 16775 BoxTrial.VBox16775.target) :=
  boxMarginAt_mono marginAt_16775 (by decide +kernel)
open private BoxTrial.VBox16777.whole_ok BoxTrial.VBox16777.node_checks BoxTrial.VBox16777.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16777
/-- archive line 16777: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16777 : BoxMarginAt BoxTrial.VBox16777.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16777.whole_ok BoxTrial.VBox16777.node_checks (by decide +kernel)
theorem marginK_16777 : BoxMarginAt BoxTrial.VBox16777.target (floorOfK 4000 16777 BoxTrial.VBox16777.target) :=
  boxMarginAt_mono marginAt_16777 (by decide +kernel)
open private BoxTrial.VBox16781.whole_ok BoxTrial.VBox16781.node_checks BoxTrial.VBox16781.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16781
/-- archive line 16781: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16781 : BoxMarginAt BoxTrial.VBox16781.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16781.whole_ok BoxTrial.VBox16781.node_checks (by decide +kernel)
theorem marginK_16781 : BoxMarginAt BoxTrial.VBox16781.target (floorOfK 4000 16781 BoxTrial.VBox16781.target) :=
  boxMarginAt_mono marginAt_16781 (by decide +kernel)
open private BoxTrial.VBox16788.whole_ok BoxTrial.VBox16788.node_checks BoxTrial.VBox16788.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16788
/-- archive line 16788: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16788 : BoxMarginAt BoxTrial.VBox16788.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16788.whole_ok BoxTrial.VBox16788.node_checks (by decide +kernel)
theorem marginK_16788 : BoxMarginAt BoxTrial.VBox16788.target (floorOfK 4000 16788 BoxTrial.VBox16788.target) :=
  boxMarginAt_mono marginAt_16788 (by decide +kernel)
open private BoxTrial.VBox16789.whole_ok BoxTrial.VBox16789.node_checks BoxTrial.VBox16789.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16789
/-- archive line 16789: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16789 : BoxMarginAt BoxTrial.VBox16789.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16789.whole_ok BoxTrial.VBox16789.node_checks (by decide +kernel)
theorem marginK_16789 : BoxMarginAt BoxTrial.VBox16789.target (floorOfK 4000 16789 BoxTrial.VBox16789.target) :=
  boxMarginAt_mono marginAt_16789 (by decide +kernel)
open private BoxTrial.VBox16791.whole_ok BoxTrial.VBox16791.node_checks BoxTrial.VBox16791.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16791
/-- archive line 16791: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16791 : BoxMarginAt BoxTrial.VBox16791.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16791.whole_ok BoxTrial.VBox16791.node_checks (by decide +kernel)
theorem marginK_16791 : BoxMarginAt BoxTrial.VBox16791.target (floorOfK 4000 16791 BoxTrial.VBox16791.target) :=
  boxMarginAt_mono marginAt_16791 (by decide +kernel)
open private BoxTrial.VBox16795.whole_ok BoxTrial.VBox16795.node_checks BoxTrial.VBox16795.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16795
/-- archive line 16795: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16795 : BoxMarginAt BoxTrial.VBox16795.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16795.whole_ok BoxTrial.VBox16795.node_checks (by decide +kernel)
theorem marginK_16795 : BoxMarginAt BoxTrial.VBox16795.target (floorOfK 4000 16795 BoxTrial.VBox16795.target) :=
  boxMarginAt_mono marginAt_16795 (by decide +kernel)
open private BoxTrial.VBox16805.whole_ok BoxTrial.VBox16805.node_checks BoxTrial.VBox16805.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16805
/-- archive line 16805: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16805 : BoxMarginAt BoxTrial.VBox16805.target (19/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16805.whole_ok BoxTrial.VBox16805.node_checks (by decide +kernel)
theorem marginK_16805 : BoxMarginAt BoxTrial.VBox16805.target (floorOfK 4000 16805 BoxTrial.VBox16805.target) :=
  boxMarginAt_mono marginAt_16805 (by decide +kernel)
open private BoxTrial.VBox16808.whole_ok BoxTrial.VBox16808.node_checks BoxTrial.VBox16808.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16808
/-- archive line 16808: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16808 : BoxMarginAt BoxTrial.VBox16808.target (99/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16808.whole_ok BoxTrial.VBox16808.node_checks (by decide +kernel)
theorem marginK_16808 : BoxMarginAt BoxTrial.VBox16808.target (floorOfK 4000 16808 BoxTrial.VBox16808.target) :=
  boxMarginAt_mono marginAt_16808 (by decide +kernel)
open private BoxTrial.VBox16812.whole_ok BoxTrial.VBox16812.node_checks BoxTrial.VBox16812.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16812
/-- archive line 16812: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16812 : BoxMarginAt BoxTrial.VBox16812.target (49/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16812.whole_ok BoxTrial.VBox16812.node_checks (by decide +kernel)
theorem marginK_16812 : BoxMarginAt BoxTrial.VBox16812.target (floorOfK 4000 16812 BoxTrial.VBox16812.target) :=
  boxMarginAt_mono marginAt_16812 (by decide +kernel)
open private BoxTrial.VBox16819.whole_ok BoxTrial.VBox16819.node_checks BoxTrial.VBox16819.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16819
/-- archive line 16819: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16819 : BoxMarginAt BoxTrial.VBox16819.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16819.whole_ok BoxTrial.VBox16819.node_checks (by decide +kernel)
theorem marginK_16819 : BoxMarginAt BoxTrial.VBox16819.target (floorOfK 4000 16819 BoxTrial.VBox16819.target) :=
  boxMarginAt_mono marginAt_16819 (by decide +kernel)
open private BoxTrial.VBox16827.whole_ok BoxTrial.VBox16827.node_checks BoxTrial.VBox16827.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16827
/-- archive line 16827: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16827 : BoxMarginAt BoxTrial.VBox16827.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16827.whole_ok BoxTrial.VBox16827.node_checks (by decide +kernel)
theorem marginK_16827 : BoxMarginAt BoxTrial.VBox16827.target (floorOfK 4000 16827 BoxTrial.VBox16827.target) :=
  boxMarginAt_mono marginAt_16827 (by decide +kernel)
open private BoxTrial.VBox16840.whole_ok BoxTrial.VBox16840.node_checks BoxTrial.VBox16840.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16840
/-- archive line 16840: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16840 : BoxMarginAt BoxTrial.VBox16840.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox16840.whole_ok BoxTrial.VBox16840.node_checks (by decide +kernel)
theorem marginK_16840 : BoxMarginAt BoxTrial.VBox16840.target (floorOfK 4000 16840 BoxTrial.VBox16840.target) :=
  boxMarginAt_mono marginAt_16840 (by decide +kernel)
open private BoxTrial.VBox16841.whole_ok BoxTrial.VBox16841.node_checks BoxTrial.VBox16841.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16841
/-- archive line 16841: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16841 : BoxMarginAt BoxTrial.VBox16841.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16841.whole_ok BoxTrial.VBox16841.node_checks (by decide +kernel)
theorem marginK_16841 : BoxMarginAt BoxTrial.VBox16841.target (floorOfK 4000 16841 BoxTrial.VBox16841.target) :=
  boxMarginAt_mono marginAt_16841 (by decide +kernel)
open private BoxTrial.VBox16843.whole_ok BoxTrial.VBox16843.node_checks BoxTrial.VBox16843.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16843
/-- archive line 16843: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16843 : BoxMarginAt BoxTrial.VBox16843.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16843.whole_ok BoxTrial.VBox16843.node_checks (by decide +kernel)
theorem marginK_16843 : BoxMarginAt BoxTrial.VBox16843.target (floorOfK 4000 16843 BoxTrial.VBox16843.target) :=
  boxMarginAt_mono marginAt_16843 (by decide +kernel)
open private BoxTrial.VBox16844.whole_ok BoxTrial.VBox16844.node_checks BoxTrial.VBox16844.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16844
/-- archive line 16844: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16844 : BoxMarginAt BoxTrial.VBox16844.target (93/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16844.whole_ok BoxTrial.VBox16844.node_checks (by decide +kernel)
theorem marginK_16844 : BoxMarginAt BoxTrial.VBox16844.target (floorOfK 4000 16844 BoxTrial.VBox16844.target) :=
  boxMarginAt_mono marginAt_16844 (by decide +kernel)
open private BoxTrial.VBox16847.whole_ok BoxTrial.VBox16847.node_checks BoxTrial.VBox16847.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16847
/-- archive line 16847: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16847 : BoxMarginAt BoxTrial.VBox16847.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16847.whole_ok BoxTrial.VBox16847.node_checks (by decide +kernel)
theorem marginK_16847 : BoxMarginAt BoxTrial.VBox16847.target (floorOfK 4000 16847 BoxTrial.VBox16847.target) :=
  boxMarginAt_mono marginAt_16847 (by decide +kernel)
open private BoxTrial.VBox16849.whole_ok BoxTrial.VBox16849.node_checks BoxTrial.VBox16849.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16849
/-- archive line 16849: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16849 : BoxMarginAt BoxTrial.VBox16849.target (47/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16849.whole_ok BoxTrial.VBox16849.node_checks (by decide +kernel)
theorem marginK_16849 : BoxMarginAt BoxTrial.VBox16849.target (floorOfK 4000 16849 BoxTrial.VBox16849.target) :=
  boxMarginAt_mono marginAt_16849 (by decide +kernel)
open private BoxTrial.VBox16850.whole_ok BoxTrial.VBox16850.node_checks BoxTrial.VBox16850.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16850
/-- archive line 16850: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16850 : BoxMarginAt BoxTrial.VBox16850.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16850.whole_ok BoxTrial.VBox16850.node_checks (by decide +kernel)
theorem marginK_16850 : BoxMarginAt BoxTrial.VBox16850.target (floorOfK 4000 16850 BoxTrial.VBox16850.target) :=
  boxMarginAt_mono marginAt_16850 (by decide +kernel)
open private BoxTrial.VBox16852.whole_ok BoxTrial.VBox16852.node_checks BoxTrial.VBox16852.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16852
/-- archive line 16852: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16852 : BoxMarginAt BoxTrial.VBox16852.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16852.whole_ok BoxTrial.VBox16852.node_checks (by decide +kernel)
theorem marginK_16852 : BoxMarginAt BoxTrial.VBox16852.target (floorOfK 4000 16852 BoxTrial.VBox16852.target) :=
  boxMarginAt_mono marginAt_16852 (by decide +kernel)
open private BoxTrial.VBox16854.whole_ok BoxTrial.VBox16854.node_checks BoxTrial.VBox16854.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16854
/-- archive line 16854: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16854 : BoxMarginAt BoxTrial.VBox16854.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16854.whole_ok BoxTrial.VBox16854.node_checks (by decide +kernel)
theorem marginK_16854 : BoxMarginAt BoxTrial.VBox16854.target (floorOfK 4000 16854 BoxTrial.VBox16854.target) :=
  boxMarginAt_mono marginAt_16854 (by decide +kernel)
open private BoxTrial.VBox16855.whole_ok BoxTrial.VBox16855.node_checks BoxTrial.VBox16855.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16855
/-- archive line 16855: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16855 : BoxMarginAt BoxTrial.VBox16855.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16855.whole_ok BoxTrial.VBox16855.node_checks (by decide +kernel)
theorem marginK_16855 : BoxMarginAt BoxTrial.VBox16855.target (floorOfK 4000 16855 BoxTrial.VBox16855.target) :=
  boxMarginAt_mono marginAt_16855 (by decide +kernel)
open private BoxTrial.VBox16860.whole_ok BoxTrial.VBox16860.node_checks BoxTrial.VBox16860.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16860
/-- archive line 16860: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16860 : BoxMarginAt BoxTrial.VBox16860.target (79/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16860.whole_ok BoxTrial.VBox16860.node_checks (by decide +kernel)
theorem marginK_16860 : BoxMarginAt BoxTrial.VBox16860.target (floorOfK 4000 16860 BoxTrial.VBox16860.target) :=
  boxMarginAt_mono marginAt_16860 (by decide +kernel)
open private BoxTrial.VBox16861.whole_ok BoxTrial.VBox16861.node_checks BoxTrial.VBox16861.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16861
/-- archive line 16861: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16861 : BoxMarginAt BoxTrial.VBox16861.target (7/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16861.whole_ok BoxTrial.VBox16861.node_checks (by decide +kernel)
theorem marginK_16861 : BoxMarginAt BoxTrial.VBox16861.target (floorOfK 4000 16861 BoxTrial.VBox16861.target) :=
  boxMarginAt_mono marginAt_16861 (by decide +kernel)
open private BoxTrial.VBox16863.whole_ok BoxTrial.VBox16863.node_checks BoxTrial.VBox16863.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16863
/-- archive line 16863: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16863 : BoxMarginAt BoxTrial.VBox16863.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16863.whole_ok BoxTrial.VBox16863.node_checks (by decide +kernel)
theorem marginK_16863 : BoxMarginAt BoxTrial.VBox16863.target (floorOfK 4000 16863 BoxTrial.VBox16863.target) :=
  boxMarginAt_mono marginAt_16863 (by decide +kernel)
open private BoxTrial.VBox16864.whole_ok BoxTrial.VBox16864.node_checks BoxTrial.VBox16864.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16864
/-- archive line 16864: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16864 : BoxMarginAt BoxTrial.VBox16864.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16864.whole_ok BoxTrial.VBox16864.node_checks (by decide +kernel)
theorem marginK_16864 : BoxMarginAt BoxTrial.VBox16864.target (floorOfK 4000 16864 BoxTrial.VBox16864.target) :=
  boxMarginAt_mono marginAt_16864 (by decide +kernel)
end BoxTrial.VAt_c102
