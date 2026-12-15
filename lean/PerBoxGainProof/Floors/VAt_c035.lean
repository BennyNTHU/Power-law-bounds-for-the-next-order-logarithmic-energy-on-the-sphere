import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4928
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4929
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4931
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4936
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4937
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4939
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4941
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4942
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4946
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4947
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4949
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4950
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4953
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4961
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4962
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4964
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4972
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4983
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4985
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4988
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4996
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5012
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5013
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5016
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5017
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5019
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5021
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5022
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5025
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5026
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5029
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5030
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5033
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5034
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5036
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5037
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5043
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5044
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5046
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5047
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5050
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5051
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5053
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5055
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5056
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5060
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5061
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5063
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5064
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5068
namespace BoxTrial.VAt_c035
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox4928.whole_ok BoxTrial.VBox4928.node_checks BoxTrial.VBox4928.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4928
/-- archive line 4928: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4928 : BoxMarginAt BoxTrial.VBox4928.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4928.whole_ok BoxTrial.VBox4928.node_checks (by decide +kernel)
theorem marginK_4928 : BoxMarginAt BoxTrial.VBox4928.target (floorOfK 4000 4928 BoxTrial.VBox4928.target) :=
  boxMarginAt_mono marginAt_4928 (by decide +kernel)
open private BoxTrial.VBox4929.whole_ok BoxTrial.VBox4929.node_checks BoxTrial.VBox4929.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4929
/-- archive line 4929: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4929 : BoxMarginAt BoxTrial.VBox4929.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4929.whole_ok BoxTrial.VBox4929.node_checks (by decide +kernel)
theorem marginK_4929 : BoxMarginAt BoxTrial.VBox4929.target (floorOfK 4000 4929 BoxTrial.VBox4929.target) :=
  boxMarginAt_mono marginAt_4929 (by decide +kernel)
open private BoxTrial.VBox4931.whole_ok BoxTrial.VBox4931.node_checks BoxTrial.VBox4931.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4931
/-- archive line 4931: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4931 : BoxMarginAt BoxTrial.VBox4931.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4931.whole_ok BoxTrial.VBox4931.node_checks (by decide +kernel)
theorem marginK_4931 : BoxMarginAt BoxTrial.VBox4931.target (floorOfK 4000 4931 BoxTrial.VBox4931.target) :=
  boxMarginAt_mono marginAt_4931 (by decide +kernel)
open private BoxTrial.VBox4936.whole_ok BoxTrial.VBox4936.node_checks BoxTrial.VBox4936.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4936
/-- archive line 4936: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4936 : BoxMarginAt BoxTrial.VBox4936.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4936.whole_ok BoxTrial.VBox4936.node_checks (by decide +kernel)
theorem marginK_4936 : BoxMarginAt BoxTrial.VBox4936.target (floorOfK 4000 4936 BoxTrial.VBox4936.target) :=
  boxMarginAt_mono marginAt_4936 (by decide +kernel)
open private BoxTrial.VBox4937.whole_ok BoxTrial.VBox4937.node_checks BoxTrial.VBox4937.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4937
/-- archive line 4937: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4937 : BoxMarginAt BoxTrial.VBox4937.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4937.whole_ok BoxTrial.VBox4937.node_checks (by decide +kernel)
theorem marginK_4937 : BoxMarginAt BoxTrial.VBox4937.target (floorOfK 4000 4937 BoxTrial.VBox4937.target) :=
  boxMarginAt_mono marginAt_4937 (by decide +kernel)
open private BoxTrial.VBox4939.whole_ok BoxTrial.VBox4939.node_checks BoxTrial.VBox4939.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4939
/-- archive line 4939: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4939 : BoxMarginAt BoxTrial.VBox4939.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4939.whole_ok BoxTrial.VBox4939.node_checks (by decide +kernel)
theorem marginK_4939 : BoxMarginAt BoxTrial.VBox4939.target (floorOfK 4000 4939 BoxTrial.VBox4939.target) :=
  boxMarginAt_mono marginAt_4939 (by decide +kernel)
open private BoxTrial.VBox4941.whole_ok BoxTrial.VBox4941.node_checks BoxTrial.VBox4941.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4941
/-- archive line 4941: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4941 : BoxMarginAt BoxTrial.VBox4941.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4941.whole_ok BoxTrial.VBox4941.node_checks (by decide +kernel)
theorem marginK_4941 : BoxMarginAt BoxTrial.VBox4941.target (floorOfK 4000 4941 BoxTrial.VBox4941.target) :=
  boxMarginAt_mono marginAt_4941 (by decide +kernel)
open private BoxTrial.VBox4942.whole_ok BoxTrial.VBox4942.node_checks BoxTrial.VBox4942.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4942
/-- archive line 4942: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4942 : BoxMarginAt BoxTrial.VBox4942.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4942.whole_ok BoxTrial.VBox4942.node_checks (by decide +kernel)
theorem marginK_4942 : BoxMarginAt BoxTrial.VBox4942.target (floorOfK 4000 4942 BoxTrial.VBox4942.target) :=
  boxMarginAt_mono marginAt_4942 (by decide +kernel)
open private BoxTrial.VBox4946.whole_ok BoxTrial.VBox4946.node_checks BoxTrial.VBox4946.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4946
/-- archive line 4946: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4946 : BoxMarginAt BoxTrial.VBox4946.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4946.whole_ok BoxTrial.VBox4946.node_checks (by decide +kernel)
theorem marginK_4946 : BoxMarginAt BoxTrial.VBox4946.target (floorOfK 4000 4946 BoxTrial.VBox4946.target) :=
  boxMarginAt_mono marginAt_4946 (by decide +kernel)
open private BoxTrial.VBox4947.whole_ok BoxTrial.VBox4947.node_checks BoxTrial.VBox4947.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4947
/-- archive line 4947: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4947 : BoxMarginAt BoxTrial.VBox4947.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4947.whole_ok BoxTrial.VBox4947.node_checks (by decide +kernel)
theorem marginK_4947 : BoxMarginAt BoxTrial.VBox4947.target (floorOfK 4000 4947 BoxTrial.VBox4947.target) :=
  boxMarginAt_mono marginAt_4947 (by decide +kernel)
open private BoxTrial.VBox4949.whole_ok BoxTrial.VBox4949.node_checks BoxTrial.VBox4949.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4949
/-- archive line 4949: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4949 : BoxMarginAt BoxTrial.VBox4949.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4949.whole_ok BoxTrial.VBox4949.node_checks (by decide +kernel)
theorem marginK_4949 : BoxMarginAt BoxTrial.VBox4949.target (floorOfK 4000 4949 BoxTrial.VBox4949.target) :=
  boxMarginAt_mono marginAt_4949 (by decide +kernel)
open private BoxTrial.VBox4950.whole_ok BoxTrial.VBox4950.node_checks BoxTrial.VBox4950.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4950
/-- archive line 4950: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4950 : BoxMarginAt BoxTrial.VBox4950.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4950.whole_ok BoxTrial.VBox4950.node_checks (by decide +kernel)
theorem marginK_4950 : BoxMarginAt BoxTrial.VBox4950.target (floorOfK 4000 4950 BoxTrial.VBox4950.target) :=
  boxMarginAt_mono marginAt_4950 (by decide +kernel)
open private BoxTrial.VBox4953.whole_ok BoxTrial.VBox4953.node_checks BoxTrial.VBox4953.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4953
/-- archive line 4953: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4953 : BoxMarginAt BoxTrial.VBox4953.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4953.whole_ok BoxTrial.VBox4953.node_checks (by decide +kernel)
theorem marginK_4953 : BoxMarginAt BoxTrial.VBox4953.target (floorOfK 4000 4953 BoxTrial.VBox4953.target) :=
  boxMarginAt_mono marginAt_4953 (by decide +kernel)
open private BoxTrial.VBox4961.whole_ok BoxTrial.VBox4961.node_checks BoxTrial.VBox4961.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4961
/-- archive line 4961: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4961 : BoxMarginAt BoxTrial.VBox4961.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4961.whole_ok BoxTrial.VBox4961.node_checks (by decide +kernel)
theorem marginK_4961 : BoxMarginAt BoxTrial.VBox4961.target (floorOfK 4000 4961 BoxTrial.VBox4961.target) :=
  boxMarginAt_mono marginAt_4961 (by decide +kernel)
open private BoxTrial.VBox4962.whole_ok BoxTrial.VBox4962.node_checks BoxTrial.VBox4962.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4962
/-- archive line 4962: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4962 : BoxMarginAt BoxTrial.VBox4962.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4962.whole_ok BoxTrial.VBox4962.node_checks (by decide +kernel)
theorem marginK_4962 : BoxMarginAt BoxTrial.VBox4962.target (floorOfK 4000 4962 BoxTrial.VBox4962.target) :=
  boxMarginAt_mono marginAt_4962 (by decide +kernel)
open private BoxTrial.VBox4964.whole_ok BoxTrial.VBox4964.node_checks BoxTrial.VBox4964.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4964
/-- archive line 4964: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4964 : BoxMarginAt BoxTrial.VBox4964.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4964.whole_ok BoxTrial.VBox4964.node_checks (by decide +kernel)
theorem marginK_4964 : BoxMarginAt BoxTrial.VBox4964.target (floorOfK 4000 4964 BoxTrial.VBox4964.target) :=
  boxMarginAt_mono marginAt_4964 (by decide +kernel)
open private BoxTrial.VBox4972.whole_ok BoxTrial.VBox4972.node_checks BoxTrial.VBox4972.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4972
/-- archive line 4972: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4972 : BoxMarginAt BoxTrial.VBox4972.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4972.whole_ok BoxTrial.VBox4972.node_checks (by decide +kernel)
theorem marginK_4972 : BoxMarginAt BoxTrial.VBox4972.target (floorOfK 4000 4972 BoxTrial.VBox4972.target) :=
  boxMarginAt_mono marginAt_4972 (by decide +kernel)
open private BoxTrial.VBox4983.whole_ok BoxTrial.VBox4983.node_checks BoxTrial.VBox4983.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4983
/-- archive line 4983: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4983 : BoxMarginAt BoxTrial.VBox4983.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4983.whole_ok BoxTrial.VBox4983.node_checks (by decide +kernel)
theorem marginK_4983 : BoxMarginAt BoxTrial.VBox4983.target (floorOfK 4000 4983 BoxTrial.VBox4983.target) :=
  boxMarginAt_mono marginAt_4983 (by decide +kernel)
open private BoxTrial.VBox4985.whole_ok BoxTrial.VBox4985.node_checks BoxTrial.VBox4985.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4985
/-- archive line 4985: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4985 : BoxMarginAt BoxTrial.VBox4985.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4985.whole_ok BoxTrial.VBox4985.node_checks (by decide +kernel)
theorem marginK_4985 : BoxMarginAt BoxTrial.VBox4985.target (floorOfK 4000 4985 BoxTrial.VBox4985.target) :=
  boxMarginAt_mono marginAt_4985 (by decide +kernel)
open private BoxTrial.VBox4988.whole_ok BoxTrial.VBox4988.node_checks BoxTrial.VBox4988.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4988
/-- archive line 4988: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4988 : BoxMarginAt BoxTrial.VBox4988.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4988.whole_ok BoxTrial.VBox4988.node_checks (by decide +kernel)
theorem marginK_4988 : BoxMarginAt BoxTrial.VBox4988.target (floorOfK 4000 4988 BoxTrial.VBox4988.target) :=
  boxMarginAt_mono marginAt_4988 (by decide +kernel)
open private BoxTrial.VBox4996.whole_ok BoxTrial.VBox4996.node_checks BoxTrial.VBox4996.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4996
/-- archive line 4996: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4996 : BoxMarginAt BoxTrial.VBox4996.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4996.whole_ok BoxTrial.VBox4996.node_checks (by decide +kernel)
theorem marginK_4996 : BoxMarginAt BoxTrial.VBox4996.target (floorOfK 4000 4996 BoxTrial.VBox4996.target) :=
  boxMarginAt_mono marginAt_4996 (by decide +kernel)
open private BoxTrial.VBox5012.whole_ok BoxTrial.VBox5012.node_checks BoxTrial.VBox5012.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5012
/-- archive line 5012: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5012 : BoxMarginAt BoxTrial.VBox5012.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5012.whole_ok BoxTrial.VBox5012.node_checks (by decide +kernel)
theorem marginK_5012 : BoxMarginAt BoxTrial.VBox5012.target (floorOfK 4000 5012 BoxTrial.VBox5012.target) :=
  boxMarginAt_mono marginAt_5012 (by decide +kernel)
open private BoxTrial.VBox5013.whole_ok BoxTrial.VBox5013.node_checks BoxTrial.VBox5013.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5013
/-- archive line 5013: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5013 : BoxMarginAt BoxTrial.VBox5013.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5013.whole_ok BoxTrial.VBox5013.node_checks (by decide +kernel)
theorem marginK_5013 : BoxMarginAt BoxTrial.VBox5013.target (floorOfK 4000 5013 BoxTrial.VBox5013.target) :=
  boxMarginAt_mono marginAt_5013 (by decide +kernel)
open private BoxTrial.VBox5016.whole_ok BoxTrial.VBox5016.node_checks BoxTrial.VBox5016.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5016
/-- archive line 5016: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5016 : BoxMarginAt BoxTrial.VBox5016.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5016.whole_ok BoxTrial.VBox5016.node_checks (by decide +kernel)
theorem marginK_5016 : BoxMarginAt BoxTrial.VBox5016.target (floorOfK 4000 5016 BoxTrial.VBox5016.target) :=
  boxMarginAt_mono marginAt_5016 (by decide +kernel)
open private BoxTrial.VBox5017.whole_ok BoxTrial.VBox5017.node_checks BoxTrial.VBox5017.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5017
/-- archive line 5017: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5017 : BoxMarginAt BoxTrial.VBox5017.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5017.whole_ok BoxTrial.VBox5017.node_checks (by decide +kernel)
theorem marginK_5017 : BoxMarginAt BoxTrial.VBox5017.target (floorOfK 4000 5017 BoxTrial.VBox5017.target) :=
  boxMarginAt_mono marginAt_5017 (by decide +kernel)
open private BoxTrial.VBox5019.whole_ok BoxTrial.VBox5019.node_checks BoxTrial.VBox5019.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5019
/-- archive line 5019: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5019 : BoxMarginAt BoxTrial.VBox5019.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5019.whole_ok BoxTrial.VBox5019.node_checks (by decide +kernel)
theorem marginK_5019 : BoxMarginAt BoxTrial.VBox5019.target (floorOfK 4000 5019 BoxTrial.VBox5019.target) :=
  boxMarginAt_mono marginAt_5019 (by decide +kernel)
open private BoxTrial.VBox5021.whole_ok BoxTrial.VBox5021.node_checks BoxTrial.VBox5021.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5021
/-- archive line 5021: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5021 : BoxMarginAt BoxTrial.VBox5021.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5021.whole_ok BoxTrial.VBox5021.node_checks (by decide +kernel)
theorem marginK_5021 : BoxMarginAt BoxTrial.VBox5021.target (floorOfK 4000 5021 BoxTrial.VBox5021.target) :=
  boxMarginAt_mono marginAt_5021 (by decide +kernel)
open private BoxTrial.VBox5022.whole_ok BoxTrial.VBox5022.node_checks BoxTrial.VBox5022.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5022
/-- archive line 5022: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5022 : BoxMarginAt BoxTrial.VBox5022.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5022.whole_ok BoxTrial.VBox5022.node_checks (by decide +kernel)
theorem marginK_5022 : BoxMarginAt BoxTrial.VBox5022.target (floorOfK 4000 5022 BoxTrial.VBox5022.target) :=
  boxMarginAt_mono marginAt_5022 (by decide +kernel)
open private BoxTrial.VBox5025.whole_ok BoxTrial.VBox5025.node_checks BoxTrial.VBox5025.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5025
/-- archive line 5025: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5025 : BoxMarginAt BoxTrial.VBox5025.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5025.whole_ok BoxTrial.VBox5025.node_checks (by decide +kernel)
theorem marginK_5025 : BoxMarginAt BoxTrial.VBox5025.target (floorOfK 4000 5025 BoxTrial.VBox5025.target) :=
  boxMarginAt_mono marginAt_5025 (by decide +kernel)
open private BoxTrial.VBox5026.whole_ok BoxTrial.VBox5026.node_checks BoxTrial.VBox5026.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5026
/-- archive line 5026: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5026 : BoxMarginAt BoxTrial.VBox5026.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5026.whole_ok BoxTrial.VBox5026.node_checks (by decide +kernel)
theorem marginK_5026 : BoxMarginAt BoxTrial.VBox5026.target (floorOfK 4000 5026 BoxTrial.VBox5026.target) :=
  boxMarginAt_mono marginAt_5026 (by decide +kernel)
open private BoxTrial.VBox5029.whole_ok BoxTrial.VBox5029.node_checks BoxTrial.VBox5029.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5029
/-- archive line 5029: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5029 : BoxMarginAt BoxTrial.VBox5029.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5029.whole_ok BoxTrial.VBox5029.node_checks (by decide +kernel)
theorem marginK_5029 : BoxMarginAt BoxTrial.VBox5029.target (floorOfK 4000 5029 BoxTrial.VBox5029.target) :=
  boxMarginAt_mono marginAt_5029 (by decide +kernel)
open private BoxTrial.VBox5030.whole_ok BoxTrial.VBox5030.node_checks BoxTrial.VBox5030.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5030
/-- archive line 5030: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5030 : BoxMarginAt BoxTrial.VBox5030.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5030.whole_ok BoxTrial.VBox5030.node_checks (by decide +kernel)
theorem marginK_5030 : BoxMarginAt BoxTrial.VBox5030.target (floorOfK 4000 5030 BoxTrial.VBox5030.target) :=
  boxMarginAt_mono marginAt_5030 (by decide +kernel)
open private BoxTrial.VBox5033.whole_ok BoxTrial.VBox5033.node_checks BoxTrial.VBox5033.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5033
/-- archive line 5033: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5033 : BoxMarginAt BoxTrial.VBox5033.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5033.whole_ok BoxTrial.VBox5033.node_checks (by decide +kernel)
theorem marginK_5033 : BoxMarginAt BoxTrial.VBox5033.target (floorOfK 4000 5033 BoxTrial.VBox5033.target) :=
  boxMarginAt_mono marginAt_5033 (by decide +kernel)
open private BoxTrial.VBox5034.whole_ok BoxTrial.VBox5034.node_checks BoxTrial.VBox5034.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5034
/-- archive line 5034: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5034 : BoxMarginAt BoxTrial.VBox5034.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5034.whole_ok BoxTrial.VBox5034.node_checks (by decide +kernel)
theorem marginK_5034 : BoxMarginAt BoxTrial.VBox5034.target (floorOfK 4000 5034 BoxTrial.VBox5034.target) :=
  boxMarginAt_mono marginAt_5034 (by decide +kernel)
open private BoxTrial.VBox5036.whole_ok BoxTrial.VBox5036.node_checks BoxTrial.VBox5036.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5036
/-- archive line 5036: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5036 : BoxMarginAt BoxTrial.VBox5036.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5036.whole_ok BoxTrial.VBox5036.node_checks (by decide +kernel)
theorem marginK_5036 : BoxMarginAt BoxTrial.VBox5036.target (floorOfK 4000 5036 BoxTrial.VBox5036.target) :=
  boxMarginAt_mono marginAt_5036 (by decide +kernel)
open private BoxTrial.VBox5037.whole_ok BoxTrial.VBox5037.node_checks BoxTrial.VBox5037.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5037
/-- archive line 5037: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5037 : BoxMarginAt BoxTrial.VBox5037.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5037.whole_ok BoxTrial.VBox5037.node_checks (by decide +kernel)
theorem marginK_5037 : BoxMarginAt BoxTrial.VBox5037.target (floorOfK 4000 5037 BoxTrial.VBox5037.target) :=
  boxMarginAt_mono marginAt_5037 (by decide +kernel)
open private BoxTrial.VBox5043.whole_ok BoxTrial.VBox5043.node_checks BoxTrial.VBox5043.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5043
/-- archive line 5043: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5043 : BoxMarginAt BoxTrial.VBox5043.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5043.whole_ok BoxTrial.VBox5043.node_checks (by decide +kernel)
theorem marginK_5043 : BoxMarginAt BoxTrial.VBox5043.target (floorOfK 4000 5043 BoxTrial.VBox5043.target) :=
  boxMarginAt_mono marginAt_5043 (by decide +kernel)
open private BoxTrial.VBox5044.whole_ok BoxTrial.VBox5044.node_checks BoxTrial.VBox5044.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5044
/-- archive line 5044: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5044 : BoxMarginAt BoxTrial.VBox5044.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5044.whole_ok BoxTrial.VBox5044.node_checks (by decide +kernel)
theorem marginK_5044 : BoxMarginAt BoxTrial.VBox5044.target (floorOfK 4000 5044 BoxTrial.VBox5044.target) :=
  boxMarginAt_mono marginAt_5044 (by decide +kernel)
open private BoxTrial.VBox5046.whole_ok BoxTrial.VBox5046.node_checks BoxTrial.VBox5046.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5046
/-- archive line 5046: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5046 : BoxMarginAt BoxTrial.VBox5046.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5046.whole_ok BoxTrial.VBox5046.node_checks (by decide +kernel)
theorem marginK_5046 : BoxMarginAt BoxTrial.VBox5046.target (floorOfK 4000 5046 BoxTrial.VBox5046.target) :=
  boxMarginAt_mono marginAt_5046 (by decide +kernel)
open private BoxTrial.VBox5047.whole_ok BoxTrial.VBox5047.node_checks BoxTrial.VBox5047.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5047
/-- archive line 5047: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5047 : BoxMarginAt BoxTrial.VBox5047.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5047.whole_ok BoxTrial.VBox5047.node_checks (by decide +kernel)
theorem marginK_5047 : BoxMarginAt BoxTrial.VBox5047.target (floorOfK 4000 5047 BoxTrial.VBox5047.target) :=
  boxMarginAt_mono marginAt_5047 (by decide +kernel)
open private BoxTrial.VBox5050.whole_ok BoxTrial.VBox5050.node_checks BoxTrial.VBox5050.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5050
/-- archive line 5050: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5050 : BoxMarginAt BoxTrial.VBox5050.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5050.whole_ok BoxTrial.VBox5050.node_checks (by decide +kernel)
theorem marginK_5050 : BoxMarginAt BoxTrial.VBox5050.target (floorOfK 4000 5050 BoxTrial.VBox5050.target) :=
  boxMarginAt_mono marginAt_5050 (by decide +kernel)
open private BoxTrial.VBox5051.whole_ok BoxTrial.VBox5051.node_checks BoxTrial.VBox5051.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5051
/-- archive line 5051: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5051 : BoxMarginAt BoxTrial.VBox5051.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5051.whole_ok BoxTrial.VBox5051.node_checks (by decide +kernel)
theorem marginK_5051 : BoxMarginAt BoxTrial.VBox5051.target (floorOfK 4000 5051 BoxTrial.VBox5051.target) :=
  boxMarginAt_mono marginAt_5051 (by decide +kernel)
open private BoxTrial.VBox5053.whole_ok BoxTrial.VBox5053.node_checks BoxTrial.VBox5053.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5053
/-- archive line 5053: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5053 : BoxMarginAt BoxTrial.VBox5053.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5053.whole_ok BoxTrial.VBox5053.node_checks (by decide +kernel)
theorem marginK_5053 : BoxMarginAt BoxTrial.VBox5053.target (floorOfK 4000 5053 BoxTrial.VBox5053.target) :=
  boxMarginAt_mono marginAt_5053 (by decide +kernel)
open private BoxTrial.VBox5055.whole_ok BoxTrial.VBox5055.node_checks BoxTrial.VBox5055.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5055
/-- archive line 5055: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5055 : BoxMarginAt BoxTrial.VBox5055.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5055.whole_ok BoxTrial.VBox5055.node_checks (by decide +kernel)
theorem marginK_5055 : BoxMarginAt BoxTrial.VBox5055.target (floorOfK 4000 5055 BoxTrial.VBox5055.target) :=
  boxMarginAt_mono marginAt_5055 (by decide +kernel)
open private BoxTrial.VBox5056.whole_ok BoxTrial.VBox5056.node_checks BoxTrial.VBox5056.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5056
/-- archive line 5056: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5056 : BoxMarginAt BoxTrial.VBox5056.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5056.whole_ok BoxTrial.VBox5056.node_checks (by decide +kernel)
theorem marginK_5056 : BoxMarginAt BoxTrial.VBox5056.target (floorOfK 4000 5056 BoxTrial.VBox5056.target) :=
  boxMarginAt_mono marginAt_5056 (by decide +kernel)
open private BoxTrial.VBox5060.whole_ok BoxTrial.VBox5060.node_checks BoxTrial.VBox5060.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5060
/-- archive line 5060: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5060 : BoxMarginAt BoxTrial.VBox5060.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5060.whole_ok BoxTrial.VBox5060.node_checks (by decide +kernel)
theorem marginK_5060 : BoxMarginAt BoxTrial.VBox5060.target (floorOfK 4000 5060 BoxTrial.VBox5060.target) :=
  boxMarginAt_mono marginAt_5060 (by decide +kernel)
open private BoxTrial.VBox5061.whole_ok BoxTrial.VBox5061.node_checks BoxTrial.VBox5061.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5061
/-- archive line 5061: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5061 : BoxMarginAt BoxTrial.VBox5061.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5061.whole_ok BoxTrial.VBox5061.node_checks (by decide +kernel)
theorem marginK_5061 : BoxMarginAt BoxTrial.VBox5061.target (floorOfK 4000 5061 BoxTrial.VBox5061.target) :=
  boxMarginAt_mono marginAt_5061 (by decide +kernel)
open private BoxTrial.VBox5063.whole_ok BoxTrial.VBox5063.node_checks BoxTrial.VBox5063.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5063
/-- archive line 5063: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5063 : BoxMarginAt BoxTrial.VBox5063.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5063.whole_ok BoxTrial.VBox5063.node_checks (by decide +kernel)
theorem marginK_5063 : BoxMarginAt BoxTrial.VBox5063.target (floorOfK 4000 5063 BoxTrial.VBox5063.target) :=
  boxMarginAt_mono marginAt_5063 (by decide +kernel)
open private BoxTrial.VBox5064.whole_ok BoxTrial.VBox5064.node_checks BoxTrial.VBox5064.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5064
/-- archive line 5064: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5064 : BoxMarginAt BoxTrial.VBox5064.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5064.whole_ok BoxTrial.VBox5064.node_checks (by decide +kernel)
theorem marginK_5064 : BoxMarginAt BoxTrial.VBox5064.target (floorOfK 4000 5064 BoxTrial.VBox5064.target) :=
  boxMarginAt_mono marginAt_5064 (by decide +kernel)
open private BoxTrial.VBox5068.whole_ok BoxTrial.VBox5068.node_checks BoxTrial.VBox5068.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5068
/-- archive line 5068: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5068 : BoxMarginAt BoxTrial.VBox5068.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox5068.whole_ok BoxTrial.VBox5068.node_checks (by decide +kernel)
theorem marginK_5068 : BoxMarginAt BoxTrial.VBox5068.target (floorOfK 4000 5068 BoxTrial.VBox5068.target) :=
  boxMarginAt_mono marginAt_5068 (by decide +kernel)
end BoxTrial.VAt_c035
