import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7710
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7711
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7713
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7714
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7718
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7721
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7725
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7726
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7728
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7729
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7819
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7820
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7822
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7826
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7827
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7829
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7854
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7861
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7868
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7873
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7901
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7904
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7916
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7921
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7922
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7926
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7929
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7943
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7944
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7946
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7947
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7950
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7951
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7953
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7954
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7958
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7965
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7967
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7968
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7970
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7972
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7978
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7979
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7981
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7982
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7985
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7986
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7988
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7989
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7998
namespace BoxTrial.VAt_c057
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox7710.whole_ok BoxTrial.VBox7710.node_checks BoxTrial.VBox7710.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7710
/-- archive line 7710: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7710 : BoxMarginAt BoxTrial.VBox7710.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7710.whole_ok BoxTrial.VBox7710.node_checks (by decide +kernel)
theorem marginK_7710 : BoxMarginAt BoxTrial.VBox7710.target (floorOfK 4000 7710 BoxTrial.VBox7710.target) :=
  boxMarginAt_mono marginAt_7710 (by decide +kernel)
open private BoxTrial.VBox7711.whole_ok BoxTrial.VBox7711.node_checks BoxTrial.VBox7711.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7711
/-- archive line 7711: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7711 : BoxMarginAt BoxTrial.VBox7711.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7711.whole_ok BoxTrial.VBox7711.node_checks (by decide +kernel)
theorem marginK_7711 : BoxMarginAt BoxTrial.VBox7711.target (floorOfK 4000 7711 BoxTrial.VBox7711.target) :=
  boxMarginAt_mono marginAt_7711 (by decide +kernel)
open private BoxTrial.VBox7713.whole_ok BoxTrial.VBox7713.node_checks BoxTrial.VBox7713.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7713
/-- archive line 7713: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7713 : BoxMarginAt BoxTrial.VBox7713.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7713.whole_ok BoxTrial.VBox7713.node_checks (by decide +kernel)
theorem marginK_7713 : BoxMarginAt BoxTrial.VBox7713.target (floorOfK 4000 7713 BoxTrial.VBox7713.target) :=
  boxMarginAt_mono marginAt_7713 (by decide +kernel)
open private BoxTrial.VBox7714.whole_ok BoxTrial.VBox7714.node_checks BoxTrial.VBox7714.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7714
/-- archive line 7714: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7714 : BoxMarginAt BoxTrial.VBox7714.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7714.whole_ok BoxTrial.VBox7714.node_checks (by decide +kernel)
theorem marginK_7714 : BoxMarginAt BoxTrial.VBox7714.target (floorOfK 4000 7714 BoxTrial.VBox7714.target) :=
  boxMarginAt_mono marginAt_7714 (by decide +kernel)
open private BoxTrial.VBox7718.whole_ok BoxTrial.VBox7718.node_checks BoxTrial.VBox7718.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7718
/-- archive line 7718: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7718 : BoxMarginAt BoxTrial.VBox7718.target (99/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7718.whole_ok BoxTrial.VBox7718.node_checks (by decide +kernel)
theorem marginK_7718 : BoxMarginAt BoxTrial.VBox7718.target (floorOfK 4000 7718 BoxTrial.VBox7718.target) :=
  boxMarginAt_mono marginAt_7718 (by decide +kernel)
open private BoxTrial.VBox7721.whole_ok BoxTrial.VBox7721.node_checks BoxTrial.VBox7721.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7721
/-- archive line 7721: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7721 : BoxMarginAt BoxTrial.VBox7721.target (51/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7721.whole_ok BoxTrial.VBox7721.node_checks (by decide +kernel)
theorem marginK_7721 : BoxMarginAt BoxTrial.VBox7721.target (floorOfK 4000 7721 BoxTrial.VBox7721.target) :=
  boxMarginAt_mono marginAt_7721 (by decide +kernel)
open private BoxTrial.VBox7725.whole_ok BoxTrial.VBox7725.node_checks BoxTrial.VBox7725.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7725
/-- archive line 7725: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7725 : BoxMarginAt BoxTrial.VBox7725.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7725.whole_ok BoxTrial.VBox7725.node_checks (by decide +kernel)
theorem marginK_7725 : BoxMarginAt BoxTrial.VBox7725.target (floorOfK 4000 7725 BoxTrial.VBox7725.target) :=
  boxMarginAt_mono marginAt_7725 (by decide +kernel)
open private BoxTrial.VBox7726.whole_ok BoxTrial.VBox7726.node_checks BoxTrial.VBox7726.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7726
/-- archive line 7726: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7726 : BoxMarginAt BoxTrial.VBox7726.target (11/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7726.whole_ok BoxTrial.VBox7726.node_checks (by decide +kernel)
theorem marginK_7726 : BoxMarginAt BoxTrial.VBox7726.target (floorOfK 4000 7726 BoxTrial.VBox7726.target) :=
  boxMarginAt_mono marginAt_7726 (by decide +kernel)
open private BoxTrial.VBox7728.whole_ok BoxTrial.VBox7728.node_checks BoxTrial.VBox7728.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7728
/-- archive line 7728: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7728 : BoxMarginAt BoxTrial.VBox7728.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7728.whole_ok BoxTrial.VBox7728.node_checks (by decide +kernel)
theorem marginK_7728 : BoxMarginAt BoxTrial.VBox7728.target (floorOfK 4000 7728 BoxTrial.VBox7728.target) :=
  boxMarginAt_mono marginAt_7728 (by decide +kernel)
open private BoxTrial.VBox7729.whole_ok BoxTrial.VBox7729.node_checks BoxTrial.VBox7729.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7729
/-- archive line 7729: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7729 : BoxMarginAt BoxTrial.VBox7729.target (43/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7729.whole_ok BoxTrial.VBox7729.node_checks (by decide +kernel)
theorem marginK_7729 : BoxMarginAt BoxTrial.VBox7729.target (floorOfK 4000 7729 BoxTrial.VBox7729.target) :=
  boxMarginAt_mono marginAt_7729 (by decide +kernel)
open private BoxTrial.VBox7819.whole_ok BoxTrial.VBox7819.node_checks BoxTrial.VBox7819.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7819
/-- archive line 7819: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7819 : BoxMarginAt BoxTrial.VBox7819.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7819.whole_ok BoxTrial.VBox7819.node_checks (by decide +kernel)
theorem marginK_7819 : BoxMarginAt BoxTrial.VBox7819.target (floorOfK 4000 7819 BoxTrial.VBox7819.target) :=
  boxMarginAt_mono marginAt_7819 (by decide +kernel)
open private BoxTrial.VBox7820.whole_ok BoxTrial.VBox7820.node_checks BoxTrial.VBox7820.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7820
/-- archive line 7820: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7820 : BoxMarginAt BoxTrial.VBox7820.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7820.whole_ok BoxTrial.VBox7820.node_checks (by decide +kernel)
theorem marginK_7820 : BoxMarginAt BoxTrial.VBox7820.target (floorOfK 4000 7820 BoxTrial.VBox7820.target) :=
  boxMarginAt_mono marginAt_7820 (by decide +kernel)
open private BoxTrial.VBox7822.whole_ok BoxTrial.VBox7822.node_checks BoxTrial.VBox7822.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7822
/-- archive line 7822: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7822 : BoxMarginAt BoxTrial.VBox7822.target (21/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7822.whole_ok BoxTrial.VBox7822.node_checks (by decide +kernel)
theorem marginK_7822 : BoxMarginAt BoxTrial.VBox7822.target (floorOfK 4000 7822 BoxTrial.VBox7822.target) :=
  boxMarginAt_mono marginAt_7822 (by decide +kernel)
open private BoxTrial.VBox7826.whole_ok BoxTrial.VBox7826.node_checks BoxTrial.VBox7826.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7826
/-- archive line 7826: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7826 : BoxMarginAt BoxTrial.VBox7826.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7826.whole_ok BoxTrial.VBox7826.node_checks (by decide +kernel)
theorem marginK_7826 : BoxMarginAt BoxTrial.VBox7826.target (floorOfK 4000 7826 BoxTrial.VBox7826.target) :=
  boxMarginAt_mono marginAt_7826 (by decide +kernel)
open private BoxTrial.VBox7827.whole_ok BoxTrial.VBox7827.node_checks BoxTrial.VBox7827.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7827
/-- archive line 7827: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7827 : BoxMarginAt BoxTrial.VBox7827.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7827.whole_ok BoxTrial.VBox7827.node_checks (by decide +kernel)
theorem marginK_7827 : BoxMarginAt BoxTrial.VBox7827.target (floorOfK 4000 7827 BoxTrial.VBox7827.target) :=
  boxMarginAt_mono marginAt_7827 (by decide +kernel)
open private BoxTrial.VBox7829.whole_ok BoxTrial.VBox7829.node_checks BoxTrial.VBox7829.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7829
/-- archive line 7829: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7829 : BoxMarginAt BoxTrial.VBox7829.target (97/10000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7829.whole_ok BoxTrial.VBox7829.node_checks (by decide +kernel)
theorem marginK_7829 : BoxMarginAt BoxTrial.VBox7829.target (floorOfK 4000 7829 BoxTrial.VBox7829.target) :=
  boxMarginAt_mono marginAt_7829 (by decide +kernel)
open private BoxTrial.VBox7854.whole_ok BoxTrial.VBox7854.node_checks BoxTrial.VBox7854.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7854
/-- archive line 7854: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7854 : BoxMarginAt BoxTrial.VBox7854.target (33/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7854.whole_ok BoxTrial.VBox7854.node_checks (by decide +kernel)
theorem marginK_7854 : BoxMarginAt BoxTrial.VBox7854.target (floorOfK 4000 7854 BoxTrial.VBox7854.target) :=
  boxMarginAt_mono marginAt_7854 (by decide +kernel)
open private BoxTrial.VBox7861.whole_ok BoxTrial.VBox7861.node_checks BoxTrial.VBox7861.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7861
/-- archive line 7861: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7861 : BoxMarginAt BoxTrial.VBox7861.target (11/1250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7861.whole_ok BoxTrial.VBox7861.node_checks (by decide +kernel)
theorem marginK_7861 : BoxMarginAt BoxTrial.VBox7861.target (floorOfK 4000 7861 BoxTrial.VBox7861.target) :=
  boxMarginAt_mono marginAt_7861 (by decide +kernel)
open private BoxTrial.VBox7868.whole_ok BoxTrial.VBox7868.node_checks BoxTrial.VBox7868.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7868
/-- archive line 7868: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7868 : BoxMarginAt BoxTrial.VBox7868.target (49/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7868.whole_ok BoxTrial.VBox7868.node_checks (by decide +kernel)
theorem marginK_7868 : BoxMarginAt BoxTrial.VBox7868.target (floorOfK 4000 7868 BoxTrial.VBox7868.target) :=
  boxMarginAt_mono marginAt_7868 (by decide +kernel)
open private BoxTrial.VBox7873.whole_ok BoxTrial.VBox7873.node_checks BoxTrial.VBox7873.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7873
/-- archive line 7873: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7873 : BoxMarginAt BoxTrial.VBox7873.target (1/15625 : ℚ) :=
  valueMarginAt BoxTrial.VBox7873.whole_ok BoxTrial.VBox7873.node_checks (by decide +kernel)
theorem marginK_7873 : BoxMarginAt BoxTrial.VBox7873.target (floorOfK 4000 7873 BoxTrial.VBox7873.target) :=
  boxMarginAt_mono marginAt_7873 (by decide +kernel)
open private BoxTrial.VBox7901.whole_ok BoxTrial.VBox7901.node_checks BoxTrial.VBox7901.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7901
/-- archive line 7901: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7901 : BoxMarginAt BoxTrial.VBox7901.target (1/40000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7901.whole_ok BoxTrial.VBox7901.node_checks (by decide +kernel)
theorem marginK_7901 : BoxMarginAt BoxTrial.VBox7901.target (floorOfK 4000 7901 BoxTrial.VBox7901.target) :=
  boxMarginAt_mono marginAt_7901 (by decide +kernel)
open private BoxTrial.VBox7904.whole_ok BoxTrial.VBox7904.node_checks BoxTrial.VBox7904.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7904
/-- archive line 7904: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7904 : BoxMarginAt BoxTrial.VBox7904.target (3/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7904.whole_ok BoxTrial.VBox7904.node_checks (by decide +kernel)
theorem marginK_7904 : BoxMarginAt BoxTrial.VBox7904.target (floorOfK 4000 7904 BoxTrial.VBox7904.target) :=
  boxMarginAt_mono marginAt_7904 (by decide +kernel)
open private BoxTrial.VBox7916.whole_ok BoxTrial.VBox7916.node_checks BoxTrial.VBox7916.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7916
/-- archive line 7916: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7916 : BoxMarginAt BoxTrial.VBox7916.target (7/5000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7916.whole_ok BoxTrial.VBox7916.node_checks (by decide +kernel)
theorem marginK_7916 : BoxMarginAt BoxTrial.VBox7916.target (floorOfK 4000 7916 BoxTrial.VBox7916.target) :=
  boxMarginAt_mono marginAt_7916 (by decide +kernel)
open private BoxTrial.VBox7921.whole_ok BoxTrial.VBox7921.node_checks BoxTrial.VBox7921.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7921
/-- archive line 7921: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7921 : BoxMarginAt BoxTrial.VBox7921.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7921.whole_ok BoxTrial.VBox7921.node_checks (by decide +kernel)
theorem marginK_7921 : BoxMarginAt BoxTrial.VBox7921.target (floorOfK 4000 7921 BoxTrial.VBox7921.target) :=
  boxMarginAt_mono marginAt_7921 (by decide +kernel)
open private BoxTrial.VBox7922.whole_ok BoxTrial.VBox7922.node_checks BoxTrial.VBox7922.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7922
/-- archive line 7922: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7922 : BoxMarginAt BoxTrial.VBox7922.target (11/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7922.whole_ok BoxTrial.VBox7922.node_checks (by decide +kernel)
theorem marginK_7922 : BoxMarginAt BoxTrial.VBox7922.target (floorOfK 4000 7922 BoxTrial.VBox7922.target) :=
  boxMarginAt_mono marginAt_7922 (by decide +kernel)
open private BoxTrial.VBox7926.whole_ok BoxTrial.VBox7926.node_checks BoxTrial.VBox7926.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7926
/-- archive line 7926: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7926 : BoxMarginAt BoxTrial.VBox7926.target (1/62500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7926.whole_ok BoxTrial.VBox7926.node_checks (by decide +kernel)
theorem marginK_7926 : BoxMarginAt BoxTrial.VBox7926.target (floorOfK 4000 7926 BoxTrial.VBox7926.target) :=
  boxMarginAt_mono marginAt_7926 (by decide +kernel)
open private BoxTrial.VBox7929.whole_ok BoxTrial.VBox7929.node_checks BoxTrial.VBox7929.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7929
/-- archive line 7929: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7929 : BoxMarginAt BoxTrial.VBox7929.target (29/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7929.whole_ok BoxTrial.VBox7929.node_checks (by decide +kernel)
theorem marginK_7929 : BoxMarginAt BoxTrial.VBox7929.target (floorOfK 4000 7929 BoxTrial.VBox7929.target) :=
  boxMarginAt_mono marginAt_7929 (by decide +kernel)
open private BoxTrial.VBox7943.whole_ok BoxTrial.VBox7943.node_checks BoxTrial.VBox7943.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7943
/-- archive line 7943: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7943 : BoxMarginAt BoxTrial.VBox7943.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7943.whole_ok BoxTrial.VBox7943.node_checks (by decide +kernel)
theorem marginK_7943 : BoxMarginAt BoxTrial.VBox7943.target (floorOfK 4000 7943 BoxTrial.VBox7943.target) :=
  boxMarginAt_mono marginAt_7943 (by decide +kernel)
open private BoxTrial.VBox7944.whole_ok BoxTrial.VBox7944.node_checks BoxTrial.VBox7944.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7944
/-- archive line 7944: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7944 : BoxMarginAt BoxTrial.VBox7944.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7944.whole_ok BoxTrial.VBox7944.node_checks (by decide +kernel)
theorem marginK_7944 : BoxMarginAt BoxTrial.VBox7944.target (floorOfK 4000 7944 BoxTrial.VBox7944.target) :=
  boxMarginAt_mono marginAt_7944 (by decide +kernel)
open private BoxTrial.VBox7946.whole_ok BoxTrial.VBox7946.node_checks BoxTrial.VBox7946.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7946
/-- archive line 7946: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7946 : BoxMarginAt BoxTrial.VBox7946.target (93/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7946.whole_ok BoxTrial.VBox7946.node_checks (by decide +kernel)
theorem marginK_7946 : BoxMarginAt BoxTrial.VBox7946.target (floorOfK 4000 7946 BoxTrial.VBox7946.target) :=
  boxMarginAt_mono marginAt_7946 (by decide +kernel)
open private BoxTrial.VBox7947.whole_ok BoxTrial.VBox7947.node_checks BoxTrial.VBox7947.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7947
/-- archive line 7947: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7947 : BoxMarginAt BoxTrial.VBox7947.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7947.whole_ok BoxTrial.VBox7947.node_checks (by decide +kernel)
theorem marginK_7947 : BoxMarginAt BoxTrial.VBox7947.target (floorOfK 4000 7947 BoxTrial.VBox7947.target) :=
  boxMarginAt_mono marginAt_7947 (by decide +kernel)
open private BoxTrial.VBox7950.whole_ok BoxTrial.VBox7950.node_checks BoxTrial.VBox7950.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7950
/-- archive line 7950: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7950 : BoxMarginAt BoxTrial.VBox7950.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7950.whole_ok BoxTrial.VBox7950.node_checks (by decide +kernel)
theorem marginK_7950 : BoxMarginAt BoxTrial.VBox7950.target (floorOfK 4000 7950 BoxTrial.VBox7950.target) :=
  boxMarginAt_mono marginAt_7950 (by decide +kernel)
open private BoxTrial.VBox7951.whole_ok BoxTrial.VBox7951.node_checks BoxTrial.VBox7951.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7951
/-- archive line 7951: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7951 : BoxMarginAt BoxTrial.VBox7951.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7951.whole_ok BoxTrial.VBox7951.node_checks (by decide +kernel)
theorem marginK_7951 : BoxMarginAt BoxTrial.VBox7951.target (floorOfK 4000 7951 BoxTrial.VBox7951.target) :=
  boxMarginAt_mono marginAt_7951 (by decide +kernel)
open private BoxTrial.VBox7953.whole_ok BoxTrial.VBox7953.node_checks BoxTrial.VBox7953.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7953
/-- archive line 7953: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7953 : BoxMarginAt BoxTrial.VBox7953.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox7953.whole_ok BoxTrial.VBox7953.node_checks (by decide +kernel)
theorem marginK_7953 : BoxMarginAt BoxTrial.VBox7953.target (floorOfK 4000 7953 BoxTrial.VBox7953.target) :=
  boxMarginAt_mono marginAt_7953 (by decide +kernel)
open private BoxTrial.VBox7954.whole_ok BoxTrial.VBox7954.node_checks BoxTrial.VBox7954.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7954
/-- archive line 7954: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7954 : BoxMarginAt BoxTrial.VBox7954.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7954.whole_ok BoxTrial.VBox7954.node_checks (by decide +kernel)
theorem marginK_7954 : BoxMarginAt BoxTrial.VBox7954.target (floorOfK 4000 7954 BoxTrial.VBox7954.target) :=
  boxMarginAt_mono marginAt_7954 (by decide +kernel)
open private BoxTrial.VBox7958.whole_ok BoxTrial.VBox7958.node_checks BoxTrial.VBox7958.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7958
/-- archive line 7958: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7958 : BoxMarginAt BoxTrial.VBox7958.target (11/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7958.whole_ok BoxTrial.VBox7958.node_checks (by decide +kernel)
theorem marginK_7958 : BoxMarginAt BoxTrial.VBox7958.target (floorOfK 4000 7958 BoxTrial.VBox7958.target) :=
  boxMarginAt_mono marginAt_7958 (by decide +kernel)
open private BoxTrial.VBox7965.whole_ok BoxTrial.VBox7965.node_checks BoxTrial.VBox7965.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7965
/-- archive line 7965: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7965 : BoxMarginAt BoxTrial.VBox7965.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7965.whole_ok BoxTrial.VBox7965.node_checks (by decide +kernel)
theorem marginK_7965 : BoxMarginAt BoxTrial.VBox7965.target (floorOfK 4000 7965 BoxTrial.VBox7965.target) :=
  boxMarginAt_mono marginAt_7965 (by decide +kernel)
open private BoxTrial.VBox7967.whole_ok BoxTrial.VBox7967.node_checks BoxTrial.VBox7967.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7967
/-- archive line 7967: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7967 : BoxMarginAt BoxTrial.VBox7967.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7967.whole_ok BoxTrial.VBox7967.node_checks (by decide +kernel)
theorem marginK_7967 : BoxMarginAt BoxTrial.VBox7967.target (floorOfK 4000 7967 BoxTrial.VBox7967.target) :=
  boxMarginAt_mono marginAt_7967 (by decide +kernel)
open private BoxTrial.VBox7968.whole_ok BoxTrial.VBox7968.node_checks BoxTrial.VBox7968.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7968
/-- archive line 7968: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7968 : BoxMarginAt BoxTrial.VBox7968.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7968.whole_ok BoxTrial.VBox7968.node_checks (by decide +kernel)
theorem marginK_7968 : BoxMarginAt BoxTrial.VBox7968.target (floorOfK 4000 7968 BoxTrial.VBox7968.target) :=
  boxMarginAt_mono marginAt_7968 (by decide +kernel)
open private BoxTrial.VBox7970.whole_ok BoxTrial.VBox7970.node_checks BoxTrial.VBox7970.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7970
/-- archive line 7970: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7970 : BoxMarginAt BoxTrial.VBox7970.target (17/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7970.whole_ok BoxTrial.VBox7970.node_checks (by decide +kernel)
theorem marginK_7970 : BoxMarginAt BoxTrial.VBox7970.target (floorOfK 4000 7970 BoxTrial.VBox7970.target) :=
  boxMarginAt_mono marginAt_7970 (by decide +kernel)
open private BoxTrial.VBox7972.whole_ok BoxTrial.VBox7972.node_checks BoxTrial.VBox7972.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7972
/-- archive line 7972: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7972 : BoxMarginAt BoxTrial.VBox7972.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7972.whole_ok BoxTrial.VBox7972.node_checks (by decide +kernel)
theorem marginK_7972 : BoxMarginAt BoxTrial.VBox7972.target (floorOfK 4000 7972 BoxTrial.VBox7972.target) :=
  boxMarginAt_mono marginAt_7972 (by decide +kernel)
open private BoxTrial.VBox7978.whole_ok BoxTrial.VBox7978.node_checks BoxTrial.VBox7978.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7978
/-- archive line 7978: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7978 : BoxMarginAt BoxTrial.VBox7978.target (11/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7978.whole_ok BoxTrial.VBox7978.node_checks (by decide +kernel)
theorem marginK_7978 : BoxMarginAt BoxTrial.VBox7978.target (floorOfK 4000 7978 BoxTrial.VBox7978.target) :=
  boxMarginAt_mono marginAt_7978 (by decide +kernel)
open private BoxTrial.VBox7979.whole_ok BoxTrial.VBox7979.node_checks BoxTrial.VBox7979.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7979
/-- archive line 7979: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7979 : BoxMarginAt BoxTrial.VBox7979.target (3/40000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7979.whole_ok BoxTrial.VBox7979.node_checks (by decide +kernel)
theorem marginK_7979 : BoxMarginAt BoxTrial.VBox7979.target (floorOfK 4000 7979 BoxTrial.VBox7979.target) :=
  boxMarginAt_mono marginAt_7979 (by decide +kernel)
open private BoxTrial.VBox7981.whole_ok BoxTrial.VBox7981.node_checks BoxTrial.VBox7981.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7981
/-- archive line 7981: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7981 : BoxMarginAt BoxTrial.VBox7981.target (1/40000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7981.whole_ok BoxTrial.VBox7981.node_checks (by decide +kernel)
theorem marginK_7981 : BoxMarginAt BoxTrial.VBox7981.target (floorOfK 4000 7981 BoxTrial.VBox7981.target) :=
  boxMarginAt_mono marginAt_7981 (by decide +kernel)
open private BoxTrial.VBox7982.whole_ok BoxTrial.VBox7982.node_checks BoxTrial.VBox7982.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7982
/-- archive line 7982: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7982 : BoxMarginAt BoxTrial.VBox7982.target (1/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7982.whole_ok BoxTrial.VBox7982.node_checks (by decide +kernel)
theorem marginK_7982 : BoxMarginAt BoxTrial.VBox7982.target (floorOfK 4000 7982 BoxTrial.VBox7982.target) :=
  boxMarginAt_mono marginAt_7982 (by decide +kernel)
open private BoxTrial.VBox7985.whole_ok BoxTrial.VBox7985.node_checks BoxTrial.VBox7985.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7985
/-- archive line 7985: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7985 : BoxMarginAt BoxTrial.VBox7985.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7985.whole_ok BoxTrial.VBox7985.node_checks (by decide +kernel)
theorem marginK_7985 : BoxMarginAt BoxTrial.VBox7985.target (floorOfK 4000 7985 BoxTrial.VBox7985.target) :=
  boxMarginAt_mono marginAt_7985 (by decide +kernel)
open private BoxTrial.VBox7986.whole_ok BoxTrial.VBox7986.node_checks BoxTrial.VBox7986.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7986
/-- archive line 7986: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7986 : BoxMarginAt BoxTrial.VBox7986.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7986.whole_ok BoxTrial.VBox7986.node_checks (by decide +kernel)
theorem marginK_7986 : BoxMarginAt BoxTrial.VBox7986.target (floorOfK 4000 7986 BoxTrial.VBox7986.target) :=
  boxMarginAt_mono marginAt_7986 (by decide +kernel)
open private BoxTrial.VBox7988.whole_ok BoxTrial.VBox7988.node_checks BoxTrial.VBox7988.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7988
/-- archive line 7988: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7988 : BoxMarginAt BoxTrial.VBox7988.target (73/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7988.whole_ok BoxTrial.VBox7988.node_checks (by decide +kernel)
theorem marginK_7988 : BoxMarginAt BoxTrial.VBox7988.target (floorOfK 4000 7988 BoxTrial.VBox7988.target) :=
  boxMarginAt_mono marginAt_7988 (by decide +kernel)
open private BoxTrial.VBox7989.whole_ok BoxTrial.VBox7989.node_checks BoxTrial.VBox7989.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7989
/-- archive line 7989: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7989 : BoxMarginAt BoxTrial.VBox7989.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7989.whole_ok BoxTrial.VBox7989.node_checks (by decide +kernel)
theorem marginK_7989 : BoxMarginAt BoxTrial.VBox7989.target (floorOfK 4000 7989 BoxTrial.VBox7989.target) :=
  boxMarginAt_mono marginAt_7989 (by decide +kernel)
open private BoxTrial.VBox7998.whole_ok BoxTrial.VBox7998.node_checks BoxTrial.VBox7998.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7998
/-- archive line 7998: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7998 : BoxMarginAt BoxTrial.VBox7998.target (13/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7998.whole_ok BoxTrial.VBox7998.node_checks (by decide +kernel)
theorem marginK_7998 : BoxMarginAt BoxTrial.VBox7998.target (floorOfK 4000 7998 BoxTrial.VBox7998.target) :=
  boxMarginAt_mono marginAt_7998 (by decide +kernel)
end BoxTrial.VAt_c057
