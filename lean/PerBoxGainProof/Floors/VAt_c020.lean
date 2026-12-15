import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2943
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2946
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2947
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2949
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2950
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2963
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2964
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2975
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2976
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2980
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2982
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2984
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2985
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2991
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2998
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2999
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3001
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3002
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3007
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3012
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3017
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3018
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3020
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3022
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3023
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3027
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3028
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3030
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3031
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3034
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3035
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3037
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3038
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3043
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3044
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3046
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3047
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3051
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3054
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3055
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3058
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3059
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3061
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3062
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3066
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3068
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3069
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3071
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3073
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3074
namespace BoxTrial.VAt_c020
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox2943.whole_ok BoxTrial.VBox2943.node_checks BoxTrial.VBox2943.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2943
/-- archive line 2943: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2943 : BoxMarginAt BoxTrial.VBox2943.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2943.whole_ok BoxTrial.VBox2943.node_checks (by decide +kernel)
theorem marginK_2943 : BoxMarginAt BoxTrial.VBox2943.target (floorOfK 4000 2943 BoxTrial.VBox2943.target) :=
  boxMarginAt_mono marginAt_2943 (by decide +kernel)
open private BoxTrial.VBox2946.whole_ok BoxTrial.VBox2946.node_checks BoxTrial.VBox2946.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2946
/-- archive line 2946: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2946 : BoxMarginAt BoxTrial.VBox2946.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2946.whole_ok BoxTrial.VBox2946.node_checks (by decide +kernel)
theorem marginK_2946 : BoxMarginAt BoxTrial.VBox2946.target (floorOfK 4000 2946 BoxTrial.VBox2946.target) :=
  boxMarginAt_mono marginAt_2946 (by decide +kernel)
open private BoxTrial.VBox2947.whole_ok BoxTrial.VBox2947.node_checks BoxTrial.VBox2947.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2947
/-- archive line 2947: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2947 : BoxMarginAt BoxTrial.VBox2947.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2947.whole_ok BoxTrial.VBox2947.node_checks (by decide +kernel)
theorem marginK_2947 : BoxMarginAt BoxTrial.VBox2947.target (floorOfK 4000 2947 BoxTrial.VBox2947.target) :=
  boxMarginAt_mono marginAt_2947 (by decide +kernel)
open private BoxTrial.VBox2949.whole_ok BoxTrial.VBox2949.node_checks BoxTrial.VBox2949.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2949
/-- archive line 2949: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2949 : BoxMarginAt BoxTrial.VBox2949.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2949.whole_ok BoxTrial.VBox2949.node_checks (by decide +kernel)
theorem marginK_2949 : BoxMarginAt BoxTrial.VBox2949.target (floorOfK 4000 2949 BoxTrial.VBox2949.target) :=
  boxMarginAt_mono marginAt_2949 (by decide +kernel)
open private BoxTrial.VBox2950.whole_ok BoxTrial.VBox2950.node_checks BoxTrial.VBox2950.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2950
/-- archive line 2950: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2950 : BoxMarginAt BoxTrial.VBox2950.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2950.whole_ok BoxTrial.VBox2950.node_checks (by decide +kernel)
theorem marginK_2950 : BoxMarginAt BoxTrial.VBox2950.target (floorOfK 4000 2950 BoxTrial.VBox2950.target) :=
  boxMarginAt_mono marginAt_2950 (by decide +kernel)
open private BoxTrial.VBox2963.whole_ok BoxTrial.VBox2963.node_checks BoxTrial.VBox2963.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2963
/-- archive line 2963: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2963 : BoxMarginAt BoxTrial.VBox2963.target (53/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2963.whole_ok BoxTrial.VBox2963.node_checks (by decide +kernel)
theorem marginK_2963 : BoxMarginAt BoxTrial.VBox2963.target (floorOfK 4000 2963 BoxTrial.VBox2963.target) :=
  boxMarginAt_mono marginAt_2963 (by decide +kernel)
open private BoxTrial.VBox2964.whole_ok BoxTrial.VBox2964.node_checks BoxTrial.VBox2964.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2964
/-- archive line 2964: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2964 : BoxMarginAt BoxTrial.VBox2964.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2964.whole_ok BoxTrial.VBox2964.node_checks (by decide +kernel)
theorem marginK_2964 : BoxMarginAt BoxTrial.VBox2964.target (floorOfK 4000 2964 BoxTrial.VBox2964.target) :=
  boxMarginAt_mono marginAt_2964 (by decide +kernel)
open private BoxTrial.VBox2975.whole_ok BoxTrial.VBox2975.node_checks BoxTrial.VBox2975.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2975
/-- archive line 2975: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2975 : BoxMarginAt BoxTrial.VBox2975.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2975.whole_ok BoxTrial.VBox2975.node_checks (by decide +kernel)
theorem marginK_2975 : BoxMarginAt BoxTrial.VBox2975.target (floorOfK 4000 2975 BoxTrial.VBox2975.target) :=
  boxMarginAt_mono marginAt_2975 (by decide +kernel)
open private BoxTrial.VBox2976.whole_ok BoxTrial.VBox2976.node_checks BoxTrial.VBox2976.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2976
/-- archive line 2976: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2976 : BoxMarginAt BoxTrial.VBox2976.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2976.whole_ok BoxTrial.VBox2976.node_checks (by decide +kernel)
theorem marginK_2976 : BoxMarginAt BoxTrial.VBox2976.target (floorOfK 4000 2976 BoxTrial.VBox2976.target) :=
  boxMarginAt_mono marginAt_2976 (by decide +kernel)
open private BoxTrial.VBox2980.whole_ok BoxTrial.VBox2980.node_checks BoxTrial.VBox2980.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2980
/-- archive line 2980: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2980 : BoxMarginAt BoxTrial.VBox2980.target (23/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2980.whole_ok BoxTrial.VBox2980.node_checks (by decide +kernel)
theorem marginK_2980 : BoxMarginAt BoxTrial.VBox2980.target (floorOfK 4000 2980 BoxTrial.VBox2980.target) :=
  boxMarginAt_mono marginAt_2980 (by decide +kernel)
open private BoxTrial.VBox2982.whole_ok BoxTrial.VBox2982.node_checks BoxTrial.VBox2982.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2982
/-- archive line 2982: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2982 : BoxMarginAt BoxTrial.VBox2982.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2982.whole_ok BoxTrial.VBox2982.node_checks (by decide +kernel)
theorem marginK_2982 : BoxMarginAt BoxTrial.VBox2982.target (floorOfK 4000 2982 BoxTrial.VBox2982.target) :=
  boxMarginAt_mono marginAt_2982 (by decide +kernel)
open private BoxTrial.VBox2984.whole_ok BoxTrial.VBox2984.node_checks BoxTrial.VBox2984.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2984
/-- archive line 2984: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2984 : BoxMarginAt BoxTrial.VBox2984.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2984.whole_ok BoxTrial.VBox2984.node_checks (by decide +kernel)
theorem marginK_2984 : BoxMarginAt BoxTrial.VBox2984.target (floorOfK 4000 2984 BoxTrial.VBox2984.target) :=
  boxMarginAt_mono marginAt_2984 (by decide +kernel)
open private BoxTrial.VBox2985.whole_ok BoxTrial.VBox2985.node_checks BoxTrial.VBox2985.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2985
/-- archive line 2985: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2985 : BoxMarginAt BoxTrial.VBox2985.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2985.whole_ok BoxTrial.VBox2985.node_checks (by decide +kernel)
theorem marginK_2985 : BoxMarginAt BoxTrial.VBox2985.target (floorOfK 4000 2985 BoxTrial.VBox2985.target) :=
  boxMarginAt_mono marginAt_2985 (by decide +kernel)
open private BoxTrial.VBox2991.whole_ok BoxTrial.VBox2991.node_checks BoxTrial.VBox2991.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2991
/-- archive line 2991: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2991 : BoxMarginAt BoxTrial.VBox2991.target (99/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2991.whole_ok BoxTrial.VBox2991.node_checks (by decide +kernel)
theorem marginK_2991 : BoxMarginAt BoxTrial.VBox2991.target (floorOfK 4000 2991 BoxTrial.VBox2991.target) :=
  boxMarginAt_mono marginAt_2991 (by decide +kernel)
open private BoxTrial.VBox2998.whole_ok BoxTrial.VBox2998.node_checks BoxTrial.VBox2998.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2998
/-- archive line 2998: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2998 : BoxMarginAt BoxTrial.VBox2998.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2998.whole_ok BoxTrial.VBox2998.node_checks (by decide +kernel)
theorem marginK_2998 : BoxMarginAt BoxTrial.VBox2998.target (floorOfK 4000 2998 BoxTrial.VBox2998.target) :=
  boxMarginAt_mono marginAt_2998 (by decide +kernel)
open private BoxTrial.VBox2999.whole_ok BoxTrial.VBox2999.node_checks BoxTrial.VBox2999.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2999
/-- archive line 2999: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2999 : BoxMarginAt BoxTrial.VBox2999.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2999.whole_ok BoxTrial.VBox2999.node_checks (by decide +kernel)
theorem marginK_2999 : BoxMarginAt BoxTrial.VBox2999.target (floorOfK 4000 2999 BoxTrial.VBox2999.target) :=
  boxMarginAt_mono marginAt_2999 (by decide +kernel)
open private BoxTrial.VBox3001.whole_ok BoxTrial.VBox3001.node_checks BoxTrial.VBox3001.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3001
/-- archive line 3001: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3001 : BoxMarginAt BoxTrial.VBox3001.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3001.whole_ok BoxTrial.VBox3001.node_checks (by decide +kernel)
theorem marginK_3001 : BoxMarginAt BoxTrial.VBox3001.target (floorOfK 4000 3001 BoxTrial.VBox3001.target) :=
  boxMarginAt_mono marginAt_3001 (by decide +kernel)
open private BoxTrial.VBox3002.whole_ok BoxTrial.VBox3002.node_checks BoxTrial.VBox3002.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3002
/-- archive line 3002: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3002 : BoxMarginAt BoxTrial.VBox3002.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox3002.whole_ok BoxTrial.VBox3002.node_checks (by decide +kernel)
theorem marginK_3002 : BoxMarginAt BoxTrial.VBox3002.target (floorOfK 4000 3002 BoxTrial.VBox3002.target) :=
  boxMarginAt_mono marginAt_3002 (by decide +kernel)
open private BoxTrial.VBox3007.whole_ok BoxTrial.VBox3007.node_checks BoxTrial.VBox3007.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3007
/-- archive line 3007: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3007 : BoxMarginAt BoxTrial.VBox3007.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3007.whole_ok BoxTrial.VBox3007.node_checks (by decide +kernel)
theorem marginK_3007 : BoxMarginAt BoxTrial.VBox3007.target (floorOfK 4000 3007 BoxTrial.VBox3007.target) :=
  boxMarginAt_mono marginAt_3007 (by decide +kernel)
open private BoxTrial.VBox3012.whole_ok BoxTrial.VBox3012.node_checks BoxTrial.VBox3012.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3012
/-- archive line 3012: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3012 : BoxMarginAt BoxTrial.VBox3012.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox3012.whole_ok BoxTrial.VBox3012.node_checks (by decide +kernel)
theorem marginK_3012 : BoxMarginAt BoxTrial.VBox3012.target (floorOfK 4000 3012 BoxTrial.VBox3012.target) :=
  boxMarginAt_mono marginAt_3012 (by decide +kernel)
open private BoxTrial.VBox3017.whole_ok BoxTrial.VBox3017.node_checks BoxTrial.VBox3017.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3017
/-- archive line 3017: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3017 : BoxMarginAt BoxTrial.VBox3017.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox3017.whole_ok BoxTrial.VBox3017.node_checks (by decide +kernel)
theorem marginK_3017 : BoxMarginAt BoxTrial.VBox3017.target (floorOfK 4000 3017 BoxTrial.VBox3017.target) :=
  boxMarginAt_mono marginAt_3017 (by decide +kernel)
open private BoxTrial.VBox3018.whole_ok BoxTrial.VBox3018.node_checks BoxTrial.VBox3018.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3018
/-- archive line 3018: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3018 : BoxMarginAt BoxTrial.VBox3018.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3018.whole_ok BoxTrial.VBox3018.node_checks (by decide +kernel)
theorem marginK_3018 : BoxMarginAt BoxTrial.VBox3018.target (floorOfK 4000 3018 BoxTrial.VBox3018.target) :=
  boxMarginAt_mono marginAt_3018 (by decide +kernel)
open private BoxTrial.VBox3020.whole_ok BoxTrial.VBox3020.node_checks BoxTrial.VBox3020.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3020
/-- archive line 3020: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3020 : BoxMarginAt BoxTrial.VBox3020.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3020.whole_ok BoxTrial.VBox3020.node_checks (by decide +kernel)
theorem marginK_3020 : BoxMarginAt BoxTrial.VBox3020.target (floorOfK 4000 3020 BoxTrial.VBox3020.target) :=
  boxMarginAt_mono marginAt_3020 (by decide +kernel)
open private BoxTrial.VBox3022.whole_ok BoxTrial.VBox3022.node_checks BoxTrial.VBox3022.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3022
/-- archive line 3022: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3022 : BoxMarginAt BoxTrial.VBox3022.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3022.whole_ok BoxTrial.VBox3022.node_checks (by decide +kernel)
theorem marginK_3022 : BoxMarginAt BoxTrial.VBox3022.target (floorOfK 4000 3022 BoxTrial.VBox3022.target) :=
  boxMarginAt_mono marginAt_3022 (by decide +kernel)
open private BoxTrial.VBox3023.whole_ok BoxTrial.VBox3023.node_checks BoxTrial.VBox3023.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3023
/-- archive line 3023: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3023 : BoxMarginAt BoxTrial.VBox3023.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3023.whole_ok BoxTrial.VBox3023.node_checks (by decide +kernel)
theorem marginK_3023 : BoxMarginAt BoxTrial.VBox3023.target (floorOfK 4000 3023 BoxTrial.VBox3023.target) :=
  boxMarginAt_mono marginAt_3023 (by decide +kernel)
open private BoxTrial.VBox3027.whole_ok BoxTrial.VBox3027.node_checks BoxTrial.VBox3027.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3027
/-- archive line 3027: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3027 : BoxMarginAt BoxTrial.VBox3027.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3027.whole_ok BoxTrial.VBox3027.node_checks (by decide +kernel)
theorem marginK_3027 : BoxMarginAt BoxTrial.VBox3027.target (floorOfK 4000 3027 BoxTrial.VBox3027.target) :=
  boxMarginAt_mono marginAt_3027 (by decide +kernel)
open private BoxTrial.VBox3028.whole_ok BoxTrial.VBox3028.node_checks BoxTrial.VBox3028.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3028
/-- archive line 3028: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3028 : BoxMarginAt BoxTrial.VBox3028.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox3028.whole_ok BoxTrial.VBox3028.node_checks (by decide +kernel)
theorem marginK_3028 : BoxMarginAt BoxTrial.VBox3028.target (floorOfK 4000 3028 BoxTrial.VBox3028.target) :=
  boxMarginAt_mono marginAt_3028 (by decide +kernel)
open private BoxTrial.VBox3030.whole_ok BoxTrial.VBox3030.node_checks BoxTrial.VBox3030.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3030
/-- archive line 3030: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3030 : BoxMarginAt BoxTrial.VBox3030.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3030.whole_ok BoxTrial.VBox3030.node_checks (by decide +kernel)
theorem marginK_3030 : BoxMarginAt BoxTrial.VBox3030.target (floorOfK 4000 3030 BoxTrial.VBox3030.target) :=
  boxMarginAt_mono marginAt_3030 (by decide +kernel)
open private BoxTrial.VBox3031.whole_ok BoxTrial.VBox3031.node_checks BoxTrial.VBox3031.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3031
/-- archive line 3031: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3031 : BoxMarginAt BoxTrial.VBox3031.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3031.whole_ok BoxTrial.VBox3031.node_checks (by decide +kernel)
theorem marginK_3031 : BoxMarginAt BoxTrial.VBox3031.target (floorOfK 4000 3031 BoxTrial.VBox3031.target) :=
  boxMarginAt_mono marginAt_3031 (by decide +kernel)
open private BoxTrial.VBox3034.whole_ok BoxTrial.VBox3034.node_checks BoxTrial.VBox3034.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3034
/-- archive line 3034: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3034 : BoxMarginAt BoxTrial.VBox3034.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3034.whole_ok BoxTrial.VBox3034.node_checks (by decide +kernel)
theorem marginK_3034 : BoxMarginAt BoxTrial.VBox3034.target (floorOfK 4000 3034 BoxTrial.VBox3034.target) :=
  boxMarginAt_mono marginAt_3034 (by decide +kernel)
open private BoxTrial.VBox3035.whole_ok BoxTrial.VBox3035.node_checks BoxTrial.VBox3035.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3035
/-- archive line 3035: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3035 : BoxMarginAt BoxTrial.VBox3035.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox3035.whole_ok BoxTrial.VBox3035.node_checks (by decide +kernel)
theorem marginK_3035 : BoxMarginAt BoxTrial.VBox3035.target (floorOfK 4000 3035 BoxTrial.VBox3035.target) :=
  boxMarginAt_mono marginAt_3035 (by decide +kernel)
open private BoxTrial.VBox3037.whole_ok BoxTrial.VBox3037.node_checks BoxTrial.VBox3037.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3037
/-- archive line 3037: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3037 : BoxMarginAt BoxTrial.VBox3037.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3037.whole_ok BoxTrial.VBox3037.node_checks (by decide +kernel)
theorem marginK_3037 : BoxMarginAt BoxTrial.VBox3037.target (floorOfK 4000 3037 BoxTrial.VBox3037.target) :=
  boxMarginAt_mono marginAt_3037 (by decide +kernel)
open private BoxTrial.VBox3038.whole_ok BoxTrial.VBox3038.node_checks BoxTrial.VBox3038.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3038
/-- archive line 3038: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3038 : BoxMarginAt BoxTrial.VBox3038.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox3038.whole_ok BoxTrial.VBox3038.node_checks (by decide +kernel)
theorem marginK_3038 : BoxMarginAt BoxTrial.VBox3038.target (floorOfK 4000 3038 BoxTrial.VBox3038.target) :=
  boxMarginAt_mono marginAt_3038 (by decide +kernel)
open private BoxTrial.VBox3043.whole_ok BoxTrial.VBox3043.node_checks BoxTrial.VBox3043.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3043
/-- archive line 3043: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3043 : BoxMarginAt BoxTrial.VBox3043.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox3043.whole_ok BoxTrial.VBox3043.node_checks (by decide +kernel)
theorem marginK_3043 : BoxMarginAt BoxTrial.VBox3043.target (floorOfK 4000 3043 BoxTrial.VBox3043.target) :=
  boxMarginAt_mono marginAt_3043 (by decide +kernel)
open private BoxTrial.VBox3044.whole_ok BoxTrial.VBox3044.node_checks BoxTrial.VBox3044.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3044
/-- archive line 3044: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3044 : BoxMarginAt BoxTrial.VBox3044.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3044.whole_ok BoxTrial.VBox3044.node_checks (by decide +kernel)
theorem marginK_3044 : BoxMarginAt BoxTrial.VBox3044.target (floorOfK 4000 3044 BoxTrial.VBox3044.target) :=
  boxMarginAt_mono marginAt_3044 (by decide +kernel)
open private BoxTrial.VBox3046.whole_ok BoxTrial.VBox3046.node_checks BoxTrial.VBox3046.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3046
/-- archive line 3046: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3046 : BoxMarginAt BoxTrial.VBox3046.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3046.whole_ok BoxTrial.VBox3046.node_checks (by decide +kernel)
theorem marginK_3046 : BoxMarginAt BoxTrial.VBox3046.target (floorOfK 4000 3046 BoxTrial.VBox3046.target) :=
  boxMarginAt_mono marginAt_3046 (by decide +kernel)
open private BoxTrial.VBox3047.whole_ok BoxTrial.VBox3047.node_checks BoxTrial.VBox3047.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3047
/-- archive line 3047: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3047 : BoxMarginAt BoxTrial.VBox3047.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3047.whole_ok BoxTrial.VBox3047.node_checks (by decide +kernel)
theorem marginK_3047 : BoxMarginAt BoxTrial.VBox3047.target (floorOfK 4000 3047 BoxTrial.VBox3047.target) :=
  boxMarginAt_mono marginAt_3047 (by decide +kernel)
open private BoxTrial.VBox3051.whole_ok BoxTrial.VBox3051.node_checks BoxTrial.VBox3051.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3051
/-- archive line 3051: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3051 : BoxMarginAt BoxTrial.VBox3051.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3051.whole_ok BoxTrial.VBox3051.node_checks (by decide +kernel)
theorem marginK_3051 : BoxMarginAt BoxTrial.VBox3051.target (floorOfK 4000 3051 BoxTrial.VBox3051.target) :=
  boxMarginAt_mono marginAt_3051 (by decide +kernel)
open private BoxTrial.VBox3054.whole_ok BoxTrial.VBox3054.node_checks BoxTrial.VBox3054.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3054
/-- archive line 3054: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3054 : BoxMarginAt BoxTrial.VBox3054.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3054.whole_ok BoxTrial.VBox3054.node_checks (by decide +kernel)
theorem marginK_3054 : BoxMarginAt BoxTrial.VBox3054.target (floorOfK 4000 3054 BoxTrial.VBox3054.target) :=
  boxMarginAt_mono marginAt_3054 (by decide +kernel)
open private BoxTrial.VBox3055.whole_ok BoxTrial.VBox3055.node_checks BoxTrial.VBox3055.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3055
/-- archive line 3055: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3055 : BoxMarginAt BoxTrial.VBox3055.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3055.whole_ok BoxTrial.VBox3055.node_checks (by decide +kernel)
theorem marginK_3055 : BoxMarginAt BoxTrial.VBox3055.target (floorOfK 4000 3055 BoxTrial.VBox3055.target) :=
  boxMarginAt_mono marginAt_3055 (by decide +kernel)
open private BoxTrial.VBox3058.whole_ok BoxTrial.VBox3058.node_checks BoxTrial.VBox3058.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3058
/-- archive line 3058: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3058 : BoxMarginAt BoxTrial.VBox3058.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3058.whole_ok BoxTrial.VBox3058.node_checks (by decide +kernel)
theorem marginK_3058 : BoxMarginAt BoxTrial.VBox3058.target (floorOfK 4000 3058 BoxTrial.VBox3058.target) :=
  boxMarginAt_mono marginAt_3058 (by decide +kernel)
open private BoxTrial.VBox3059.whole_ok BoxTrial.VBox3059.node_checks BoxTrial.VBox3059.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3059
/-- archive line 3059: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3059 : BoxMarginAt BoxTrial.VBox3059.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3059.whole_ok BoxTrial.VBox3059.node_checks (by decide +kernel)
theorem marginK_3059 : BoxMarginAt BoxTrial.VBox3059.target (floorOfK 4000 3059 BoxTrial.VBox3059.target) :=
  boxMarginAt_mono marginAt_3059 (by decide +kernel)
open private BoxTrial.VBox3061.whole_ok BoxTrial.VBox3061.node_checks BoxTrial.VBox3061.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3061
/-- archive line 3061: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3061 : BoxMarginAt BoxTrial.VBox3061.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3061.whole_ok BoxTrial.VBox3061.node_checks (by decide +kernel)
theorem marginK_3061 : BoxMarginAt BoxTrial.VBox3061.target (floorOfK 4000 3061 BoxTrial.VBox3061.target) :=
  boxMarginAt_mono marginAt_3061 (by decide +kernel)
open private BoxTrial.VBox3062.whole_ok BoxTrial.VBox3062.node_checks BoxTrial.VBox3062.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3062
/-- archive line 3062: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3062 : BoxMarginAt BoxTrial.VBox3062.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3062.whole_ok BoxTrial.VBox3062.node_checks (by decide +kernel)
theorem marginK_3062 : BoxMarginAt BoxTrial.VBox3062.target (floorOfK 4000 3062 BoxTrial.VBox3062.target) :=
  boxMarginAt_mono marginAt_3062 (by decide +kernel)
open private BoxTrial.VBox3066.whole_ok BoxTrial.VBox3066.node_checks BoxTrial.VBox3066.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3066
/-- archive line 3066: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3066 : BoxMarginAt BoxTrial.VBox3066.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3066.whole_ok BoxTrial.VBox3066.node_checks (by decide +kernel)
theorem marginK_3066 : BoxMarginAt BoxTrial.VBox3066.target (floorOfK 4000 3066 BoxTrial.VBox3066.target) :=
  boxMarginAt_mono marginAt_3066 (by decide +kernel)
open private BoxTrial.VBox3068.whole_ok BoxTrial.VBox3068.node_checks BoxTrial.VBox3068.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3068
/-- archive line 3068: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3068 : BoxMarginAt BoxTrial.VBox3068.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3068.whole_ok BoxTrial.VBox3068.node_checks (by decide +kernel)
theorem marginK_3068 : BoxMarginAt BoxTrial.VBox3068.target (floorOfK 4000 3068 BoxTrial.VBox3068.target) :=
  boxMarginAt_mono marginAt_3068 (by decide +kernel)
open private BoxTrial.VBox3069.whole_ok BoxTrial.VBox3069.node_checks BoxTrial.VBox3069.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3069
/-- archive line 3069: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3069 : BoxMarginAt BoxTrial.VBox3069.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3069.whole_ok BoxTrial.VBox3069.node_checks (by decide +kernel)
theorem marginK_3069 : BoxMarginAt BoxTrial.VBox3069.target (floorOfK 4000 3069 BoxTrial.VBox3069.target) :=
  boxMarginAt_mono marginAt_3069 (by decide +kernel)
open private BoxTrial.VBox3071.whole_ok BoxTrial.VBox3071.node_checks BoxTrial.VBox3071.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3071
/-- archive line 3071: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3071 : BoxMarginAt BoxTrial.VBox3071.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox3071.whole_ok BoxTrial.VBox3071.node_checks (by decide +kernel)
theorem marginK_3071 : BoxMarginAt BoxTrial.VBox3071.target (floorOfK 4000 3071 BoxTrial.VBox3071.target) :=
  boxMarginAt_mono marginAt_3071 (by decide +kernel)
open private BoxTrial.VBox3073.whole_ok BoxTrial.VBox3073.node_checks BoxTrial.VBox3073.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3073
/-- archive line 3073: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3073 : BoxMarginAt BoxTrial.VBox3073.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox3073.whole_ok BoxTrial.VBox3073.node_checks (by decide +kernel)
theorem marginK_3073 : BoxMarginAt BoxTrial.VBox3073.target (floorOfK 4000 3073 BoxTrial.VBox3073.target) :=
  boxMarginAt_mono marginAt_3073 (by decide +kernel)
open private BoxTrial.VBox3074.whole_ok BoxTrial.VBox3074.node_checks BoxTrial.VBox3074.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3074
/-- archive line 3074: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3074 : BoxMarginAt BoxTrial.VBox3074.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox3074.whole_ok BoxTrial.VBox3074.node_checks (by decide +kernel)
theorem marginK_3074 : BoxMarginAt BoxTrial.VBox3074.target (floorOfK 4000 3074 BoxTrial.VBox3074.target) :=
  boxMarginAt_mono marginAt_3074 (by decide +kernel)
end BoxTrial.VAt_c020
