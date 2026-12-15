import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12950
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12951
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12954
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12957
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12963
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12964
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12971
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12974
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12984
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12985
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12987
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12988
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12995
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12998
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13009
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13010
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13012
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13014
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13015
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13019
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13020
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13022
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13023
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13028
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13029
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13032
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13033
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13035
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13040
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13041
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13043
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13059
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13061
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13062
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13065
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13071
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13079
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13080
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13082
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13095
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13116
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13118
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13119
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13121
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13123
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13124
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13128
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13129
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13131
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13132
namespace BoxTrial.VAt_c089
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox12950.whole_ok BoxTrial.VBox12950.node_checks BoxTrial.VBox12950.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12950
/-- archive line 12950: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12950 : BoxMarginAt BoxTrial.VBox12950.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12950.whole_ok BoxTrial.VBox12950.node_checks (by decide +kernel)
theorem marginK_12950 : BoxMarginAt BoxTrial.VBox12950.target (floorOfK 4000 12950 BoxTrial.VBox12950.target) :=
  boxMarginAt_mono marginAt_12950 (by decide +kernel)
open private BoxTrial.VBox12951.whole_ok BoxTrial.VBox12951.node_checks BoxTrial.VBox12951.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12951
/-- archive line 12951: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12951 : BoxMarginAt BoxTrial.VBox12951.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12951.whole_ok BoxTrial.VBox12951.node_checks (by decide +kernel)
theorem marginK_12951 : BoxMarginAt BoxTrial.VBox12951.target (floorOfK 4000 12951 BoxTrial.VBox12951.target) :=
  boxMarginAt_mono marginAt_12951 (by decide +kernel)
open private BoxTrial.VBox12954.whole_ok BoxTrial.VBox12954.node_checks BoxTrial.VBox12954.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12954
/-- archive line 12954: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12954 : BoxMarginAt BoxTrial.VBox12954.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12954.whole_ok BoxTrial.VBox12954.node_checks (by decide +kernel)
theorem marginK_12954 : BoxMarginAt BoxTrial.VBox12954.target (floorOfK 4000 12954 BoxTrial.VBox12954.target) :=
  boxMarginAt_mono marginAt_12954 (by decide +kernel)
open private BoxTrial.VBox12957.whole_ok BoxTrial.VBox12957.node_checks BoxTrial.VBox12957.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12957
/-- archive line 12957: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12957 : BoxMarginAt BoxTrial.VBox12957.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12957.whole_ok BoxTrial.VBox12957.node_checks (by decide +kernel)
theorem marginK_12957 : BoxMarginAt BoxTrial.VBox12957.target (floorOfK 4000 12957 BoxTrial.VBox12957.target) :=
  boxMarginAt_mono marginAt_12957 (by decide +kernel)
open private BoxTrial.VBox12963.whole_ok BoxTrial.VBox12963.node_checks BoxTrial.VBox12963.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12963
/-- archive line 12963: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12963 : BoxMarginAt BoxTrial.VBox12963.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12963.whole_ok BoxTrial.VBox12963.node_checks (by decide +kernel)
theorem marginK_12963 : BoxMarginAt BoxTrial.VBox12963.target (floorOfK 4000 12963 BoxTrial.VBox12963.target) :=
  boxMarginAt_mono marginAt_12963 (by decide +kernel)
open private BoxTrial.VBox12964.whole_ok BoxTrial.VBox12964.node_checks BoxTrial.VBox12964.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12964
/-- archive line 12964: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12964 : BoxMarginAt BoxTrial.VBox12964.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12964.whole_ok BoxTrial.VBox12964.node_checks (by decide +kernel)
theorem marginK_12964 : BoxMarginAt BoxTrial.VBox12964.target (floorOfK 4000 12964 BoxTrial.VBox12964.target) :=
  boxMarginAt_mono marginAt_12964 (by decide +kernel)
open private BoxTrial.VBox12971.whole_ok BoxTrial.VBox12971.node_checks BoxTrial.VBox12971.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12971
/-- archive line 12971: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12971 : BoxMarginAt BoxTrial.VBox12971.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12971.whole_ok BoxTrial.VBox12971.node_checks (by decide +kernel)
theorem marginK_12971 : BoxMarginAt BoxTrial.VBox12971.target (floorOfK 4000 12971 BoxTrial.VBox12971.target) :=
  boxMarginAt_mono marginAt_12971 (by decide +kernel)
open private BoxTrial.VBox12974.whole_ok BoxTrial.VBox12974.node_checks BoxTrial.VBox12974.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12974
/-- archive line 12974: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12974 : BoxMarginAt BoxTrial.VBox12974.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12974.whole_ok BoxTrial.VBox12974.node_checks (by decide +kernel)
theorem marginK_12974 : BoxMarginAt BoxTrial.VBox12974.target (floorOfK 4000 12974 BoxTrial.VBox12974.target) :=
  boxMarginAt_mono marginAt_12974 (by decide +kernel)
open private BoxTrial.VBox12984.whole_ok BoxTrial.VBox12984.node_checks BoxTrial.VBox12984.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12984
/-- archive line 12984: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12984 : BoxMarginAt BoxTrial.VBox12984.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12984.whole_ok BoxTrial.VBox12984.node_checks (by decide +kernel)
theorem marginK_12984 : BoxMarginAt BoxTrial.VBox12984.target (floorOfK 4000 12984 BoxTrial.VBox12984.target) :=
  boxMarginAt_mono marginAt_12984 (by decide +kernel)
open private BoxTrial.VBox12985.whole_ok BoxTrial.VBox12985.node_checks BoxTrial.VBox12985.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12985
/-- archive line 12985: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12985 : BoxMarginAt BoxTrial.VBox12985.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12985.whole_ok BoxTrial.VBox12985.node_checks (by decide +kernel)
theorem marginK_12985 : BoxMarginAt BoxTrial.VBox12985.target (floorOfK 4000 12985 BoxTrial.VBox12985.target) :=
  boxMarginAt_mono marginAt_12985 (by decide +kernel)
open private BoxTrial.VBox12987.whole_ok BoxTrial.VBox12987.node_checks BoxTrial.VBox12987.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12987
/-- archive line 12987: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12987 : BoxMarginAt BoxTrial.VBox12987.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12987.whole_ok BoxTrial.VBox12987.node_checks (by decide +kernel)
theorem marginK_12987 : BoxMarginAt BoxTrial.VBox12987.target (floorOfK 4000 12987 BoxTrial.VBox12987.target) :=
  boxMarginAt_mono marginAt_12987 (by decide +kernel)
open private BoxTrial.VBox12988.whole_ok BoxTrial.VBox12988.node_checks BoxTrial.VBox12988.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12988
/-- archive line 12988: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12988 : BoxMarginAt BoxTrial.VBox12988.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12988.whole_ok BoxTrial.VBox12988.node_checks (by decide +kernel)
theorem marginK_12988 : BoxMarginAt BoxTrial.VBox12988.target (floorOfK 4000 12988 BoxTrial.VBox12988.target) :=
  boxMarginAt_mono marginAt_12988 (by decide +kernel)
open private BoxTrial.VBox12995.whole_ok BoxTrial.VBox12995.node_checks BoxTrial.VBox12995.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12995
/-- archive line 12995: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12995 : BoxMarginAt BoxTrial.VBox12995.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12995.whole_ok BoxTrial.VBox12995.node_checks (by decide +kernel)
theorem marginK_12995 : BoxMarginAt BoxTrial.VBox12995.target (floorOfK 4000 12995 BoxTrial.VBox12995.target) :=
  boxMarginAt_mono marginAt_12995 (by decide +kernel)
open private BoxTrial.VBox12998.whole_ok BoxTrial.VBox12998.node_checks BoxTrial.VBox12998.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12998
/-- archive line 12998: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12998 : BoxMarginAt BoxTrial.VBox12998.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12998.whole_ok BoxTrial.VBox12998.node_checks (by decide +kernel)
theorem marginK_12998 : BoxMarginAt BoxTrial.VBox12998.target (floorOfK 4000 12998 BoxTrial.VBox12998.target) :=
  boxMarginAt_mono marginAt_12998 (by decide +kernel)
open private BoxTrial.VBox13009.whole_ok BoxTrial.VBox13009.node_checks BoxTrial.VBox13009.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13009
/-- archive line 13009: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13009 : BoxMarginAt BoxTrial.VBox13009.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13009.whole_ok BoxTrial.VBox13009.node_checks (by decide +kernel)
theorem marginK_13009 : BoxMarginAt BoxTrial.VBox13009.target (floorOfK 4000 13009 BoxTrial.VBox13009.target) :=
  boxMarginAt_mono marginAt_13009 (by decide +kernel)
open private BoxTrial.VBox13010.whole_ok BoxTrial.VBox13010.node_checks BoxTrial.VBox13010.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13010
/-- archive line 13010: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13010 : BoxMarginAt BoxTrial.VBox13010.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13010.whole_ok BoxTrial.VBox13010.node_checks (by decide +kernel)
theorem marginK_13010 : BoxMarginAt BoxTrial.VBox13010.target (floorOfK 4000 13010 BoxTrial.VBox13010.target) :=
  boxMarginAt_mono marginAt_13010 (by decide +kernel)
open private BoxTrial.VBox13012.whole_ok BoxTrial.VBox13012.node_checks BoxTrial.VBox13012.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13012
/-- archive line 13012: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13012 : BoxMarginAt BoxTrial.VBox13012.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13012.whole_ok BoxTrial.VBox13012.node_checks (by decide +kernel)
theorem marginK_13012 : BoxMarginAt BoxTrial.VBox13012.target (floorOfK 4000 13012 BoxTrial.VBox13012.target) :=
  boxMarginAt_mono marginAt_13012 (by decide +kernel)
open private BoxTrial.VBox13014.whole_ok BoxTrial.VBox13014.node_checks BoxTrial.VBox13014.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13014
/-- archive line 13014: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13014 : BoxMarginAt BoxTrial.VBox13014.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13014.whole_ok BoxTrial.VBox13014.node_checks (by decide +kernel)
theorem marginK_13014 : BoxMarginAt BoxTrial.VBox13014.target (floorOfK 4000 13014 BoxTrial.VBox13014.target) :=
  boxMarginAt_mono marginAt_13014 (by decide +kernel)
open private BoxTrial.VBox13015.whole_ok BoxTrial.VBox13015.node_checks BoxTrial.VBox13015.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13015
/-- archive line 13015: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13015 : BoxMarginAt BoxTrial.VBox13015.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13015.whole_ok BoxTrial.VBox13015.node_checks (by decide +kernel)
theorem marginK_13015 : BoxMarginAt BoxTrial.VBox13015.target (floorOfK 4000 13015 BoxTrial.VBox13015.target) :=
  boxMarginAt_mono marginAt_13015 (by decide +kernel)
open private BoxTrial.VBox13019.whole_ok BoxTrial.VBox13019.node_checks BoxTrial.VBox13019.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13019
/-- archive line 13019: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13019 : BoxMarginAt BoxTrial.VBox13019.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13019.whole_ok BoxTrial.VBox13019.node_checks (by decide +kernel)
theorem marginK_13019 : BoxMarginAt BoxTrial.VBox13019.target (floorOfK 4000 13019 BoxTrial.VBox13019.target) :=
  boxMarginAt_mono marginAt_13019 (by decide +kernel)
open private BoxTrial.VBox13020.whole_ok BoxTrial.VBox13020.node_checks BoxTrial.VBox13020.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13020
/-- archive line 13020: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13020 : BoxMarginAt BoxTrial.VBox13020.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13020.whole_ok BoxTrial.VBox13020.node_checks (by decide +kernel)
theorem marginK_13020 : BoxMarginAt BoxTrial.VBox13020.target (floorOfK 4000 13020 BoxTrial.VBox13020.target) :=
  boxMarginAt_mono marginAt_13020 (by decide +kernel)
open private BoxTrial.VBox13022.whole_ok BoxTrial.VBox13022.node_checks BoxTrial.VBox13022.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13022
/-- archive line 13022: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13022 : BoxMarginAt BoxTrial.VBox13022.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13022.whole_ok BoxTrial.VBox13022.node_checks (by decide +kernel)
theorem marginK_13022 : BoxMarginAt BoxTrial.VBox13022.target (floorOfK 4000 13022 BoxTrial.VBox13022.target) :=
  boxMarginAt_mono marginAt_13022 (by decide +kernel)
open private BoxTrial.VBox13023.whole_ok BoxTrial.VBox13023.node_checks BoxTrial.VBox13023.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13023
/-- archive line 13023: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13023 : BoxMarginAt BoxTrial.VBox13023.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13023.whole_ok BoxTrial.VBox13023.node_checks (by decide +kernel)
theorem marginK_13023 : BoxMarginAt BoxTrial.VBox13023.target (floorOfK 4000 13023 BoxTrial.VBox13023.target) :=
  boxMarginAt_mono marginAt_13023 (by decide +kernel)
open private BoxTrial.VBox13028.whole_ok BoxTrial.VBox13028.node_checks BoxTrial.VBox13028.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13028
/-- archive line 13028: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13028 : BoxMarginAt BoxTrial.VBox13028.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13028.whole_ok BoxTrial.VBox13028.node_checks (by decide +kernel)
theorem marginK_13028 : BoxMarginAt BoxTrial.VBox13028.target (floorOfK 4000 13028 BoxTrial.VBox13028.target) :=
  boxMarginAt_mono marginAt_13028 (by decide +kernel)
open private BoxTrial.VBox13029.whole_ok BoxTrial.VBox13029.node_checks BoxTrial.VBox13029.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13029
/-- archive line 13029: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13029 : BoxMarginAt BoxTrial.VBox13029.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13029.whole_ok BoxTrial.VBox13029.node_checks (by decide +kernel)
theorem marginK_13029 : BoxMarginAt BoxTrial.VBox13029.target (floorOfK 4000 13029 BoxTrial.VBox13029.target) :=
  boxMarginAt_mono marginAt_13029 (by decide +kernel)
open private BoxTrial.VBox13032.whole_ok BoxTrial.VBox13032.node_checks BoxTrial.VBox13032.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13032
/-- archive line 13032: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13032 : BoxMarginAt BoxTrial.VBox13032.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13032.whole_ok BoxTrial.VBox13032.node_checks (by decide +kernel)
theorem marginK_13032 : BoxMarginAt BoxTrial.VBox13032.target (floorOfK 4000 13032 BoxTrial.VBox13032.target) :=
  boxMarginAt_mono marginAt_13032 (by decide +kernel)
open private BoxTrial.VBox13033.whole_ok BoxTrial.VBox13033.node_checks BoxTrial.VBox13033.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13033
/-- archive line 13033: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13033 : BoxMarginAt BoxTrial.VBox13033.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13033.whole_ok BoxTrial.VBox13033.node_checks (by decide +kernel)
theorem marginK_13033 : BoxMarginAt BoxTrial.VBox13033.target (floorOfK 4000 13033 BoxTrial.VBox13033.target) :=
  boxMarginAt_mono marginAt_13033 (by decide +kernel)
open private BoxTrial.VBox13035.whole_ok BoxTrial.VBox13035.node_checks BoxTrial.VBox13035.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13035
/-- archive line 13035: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13035 : BoxMarginAt BoxTrial.VBox13035.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13035.whole_ok BoxTrial.VBox13035.node_checks (by decide +kernel)
theorem marginK_13035 : BoxMarginAt BoxTrial.VBox13035.target (floorOfK 4000 13035 BoxTrial.VBox13035.target) :=
  boxMarginAt_mono marginAt_13035 (by decide +kernel)
open private BoxTrial.VBox13040.whole_ok BoxTrial.VBox13040.node_checks BoxTrial.VBox13040.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13040
/-- archive line 13040: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13040 : BoxMarginAt BoxTrial.VBox13040.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13040.whole_ok BoxTrial.VBox13040.node_checks (by decide +kernel)
theorem marginK_13040 : BoxMarginAt BoxTrial.VBox13040.target (floorOfK 4000 13040 BoxTrial.VBox13040.target) :=
  boxMarginAt_mono marginAt_13040 (by decide +kernel)
open private BoxTrial.VBox13041.whole_ok BoxTrial.VBox13041.node_checks BoxTrial.VBox13041.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13041
/-- archive line 13041: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13041 : BoxMarginAt BoxTrial.VBox13041.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13041.whole_ok BoxTrial.VBox13041.node_checks (by decide +kernel)
theorem marginK_13041 : BoxMarginAt BoxTrial.VBox13041.target (floorOfK 4000 13041 BoxTrial.VBox13041.target) :=
  boxMarginAt_mono marginAt_13041 (by decide +kernel)
open private BoxTrial.VBox13043.whole_ok BoxTrial.VBox13043.node_checks BoxTrial.VBox13043.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13043
/-- archive line 13043: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13043 : BoxMarginAt BoxTrial.VBox13043.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13043.whole_ok BoxTrial.VBox13043.node_checks (by decide +kernel)
theorem marginK_13043 : BoxMarginAt BoxTrial.VBox13043.target (floorOfK 4000 13043 BoxTrial.VBox13043.target) :=
  boxMarginAt_mono marginAt_13043 (by decide +kernel)
open private BoxTrial.VBox13059.whole_ok BoxTrial.VBox13059.node_checks BoxTrial.VBox13059.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13059
/-- archive line 13059: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13059 : BoxMarginAt BoxTrial.VBox13059.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13059.whole_ok BoxTrial.VBox13059.node_checks (by decide +kernel)
theorem marginK_13059 : BoxMarginAt BoxTrial.VBox13059.target (floorOfK 4000 13059 BoxTrial.VBox13059.target) :=
  boxMarginAt_mono marginAt_13059 (by decide +kernel)
open private BoxTrial.VBox13061.whole_ok BoxTrial.VBox13061.node_checks BoxTrial.VBox13061.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13061
/-- archive line 13061: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13061 : BoxMarginAt BoxTrial.VBox13061.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13061.whole_ok BoxTrial.VBox13061.node_checks (by decide +kernel)
theorem marginK_13061 : BoxMarginAt BoxTrial.VBox13061.target (floorOfK 4000 13061 BoxTrial.VBox13061.target) :=
  boxMarginAt_mono marginAt_13061 (by decide +kernel)
open private BoxTrial.VBox13062.whole_ok BoxTrial.VBox13062.node_checks BoxTrial.VBox13062.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13062
/-- archive line 13062: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13062 : BoxMarginAt BoxTrial.VBox13062.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13062.whole_ok BoxTrial.VBox13062.node_checks (by decide +kernel)
theorem marginK_13062 : BoxMarginAt BoxTrial.VBox13062.target (floorOfK 4000 13062 BoxTrial.VBox13062.target) :=
  boxMarginAt_mono marginAt_13062 (by decide +kernel)
open private BoxTrial.VBox13065.whole_ok BoxTrial.VBox13065.node_checks BoxTrial.VBox13065.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13065
/-- archive line 13065: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13065 : BoxMarginAt BoxTrial.VBox13065.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13065.whole_ok BoxTrial.VBox13065.node_checks (by decide +kernel)
theorem marginK_13065 : BoxMarginAt BoxTrial.VBox13065.target (floorOfK 4000 13065 BoxTrial.VBox13065.target) :=
  boxMarginAt_mono marginAt_13065 (by decide +kernel)
open private BoxTrial.VBox13071.whole_ok BoxTrial.VBox13071.node_checks BoxTrial.VBox13071.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13071
/-- archive line 13071: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13071 : BoxMarginAt BoxTrial.VBox13071.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13071.whole_ok BoxTrial.VBox13071.node_checks (by decide +kernel)
theorem marginK_13071 : BoxMarginAt BoxTrial.VBox13071.target (floorOfK 4000 13071 BoxTrial.VBox13071.target) :=
  boxMarginAt_mono marginAt_13071 (by decide +kernel)
open private BoxTrial.VBox13079.whole_ok BoxTrial.VBox13079.node_checks BoxTrial.VBox13079.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13079
/-- archive line 13079: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13079 : BoxMarginAt BoxTrial.VBox13079.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13079.whole_ok BoxTrial.VBox13079.node_checks (by decide +kernel)
theorem marginK_13079 : BoxMarginAt BoxTrial.VBox13079.target (floorOfK 4000 13079 BoxTrial.VBox13079.target) :=
  boxMarginAt_mono marginAt_13079 (by decide +kernel)
open private BoxTrial.VBox13080.whole_ok BoxTrial.VBox13080.node_checks BoxTrial.VBox13080.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13080
/-- archive line 13080: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13080 : BoxMarginAt BoxTrial.VBox13080.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13080.whole_ok BoxTrial.VBox13080.node_checks (by decide +kernel)
theorem marginK_13080 : BoxMarginAt BoxTrial.VBox13080.target (floorOfK 4000 13080 BoxTrial.VBox13080.target) :=
  boxMarginAt_mono marginAt_13080 (by decide +kernel)
open private BoxTrial.VBox13082.whole_ok BoxTrial.VBox13082.node_checks BoxTrial.VBox13082.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13082
/-- archive line 13082: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13082 : BoxMarginAt BoxTrial.VBox13082.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13082.whole_ok BoxTrial.VBox13082.node_checks (by decide +kernel)
theorem marginK_13082 : BoxMarginAt BoxTrial.VBox13082.target (floorOfK 4000 13082 BoxTrial.VBox13082.target) :=
  boxMarginAt_mono marginAt_13082 (by decide +kernel)
open private BoxTrial.VBox13095.whole_ok BoxTrial.VBox13095.node_checks BoxTrial.VBox13095.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13095
/-- archive line 13095: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13095 : BoxMarginAt BoxTrial.VBox13095.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13095.whole_ok BoxTrial.VBox13095.node_checks (by decide +kernel)
theorem marginK_13095 : BoxMarginAt BoxTrial.VBox13095.target (floorOfK 4000 13095 BoxTrial.VBox13095.target) :=
  boxMarginAt_mono marginAt_13095 (by decide +kernel)
open private BoxTrial.VBox13116.whole_ok BoxTrial.VBox13116.node_checks BoxTrial.VBox13116.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13116
/-- archive line 13116: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13116 : BoxMarginAt BoxTrial.VBox13116.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13116.whole_ok BoxTrial.VBox13116.node_checks (by decide +kernel)
theorem marginK_13116 : BoxMarginAt BoxTrial.VBox13116.target (floorOfK 4000 13116 BoxTrial.VBox13116.target) :=
  boxMarginAt_mono marginAt_13116 (by decide +kernel)
open private BoxTrial.VBox13118.whole_ok BoxTrial.VBox13118.node_checks BoxTrial.VBox13118.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13118
/-- archive line 13118: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13118 : BoxMarginAt BoxTrial.VBox13118.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13118.whole_ok BoxTrial.VBox13118.node_checks (by decide +kernel)
theorem marginK_13118 : BoxMarginAt BoxTrial.VBox13118.target (floorOfK 4000 13118 BoxTrial.VBox13118.target) :=
  boxMarginAt_mono marginAt_13118 (by decide +kernel)
open private BoxTrial.VBox13119.whole_ok BoxTrial.VBox13119.node_checks BoxTrial.VBox13119.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13119
/-- archive line 13119: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13119 : BoxMarginAt BoxTrial.VBox13119.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13119.whole_ok BoxTrial.VBox13119.node_checks (by decide +kernel)
theorem marginK_13119 : BoxMarginAt BoxTrial.VBox13119.target (floorOfK 4000 13119 BoxTrial.VBox13119.target) :=
  boxMarginAt_mono marginAt_13119 (by decide +kernel)
open private BoxTrial.VBox13121.whole_ok BoxTrial.VBox13121.node_checks BoxTrial.VBox13121.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13121
/-- archive line 13121: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13121 : BoxMarginAt BoxTrial.VBox13121.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13121.whole_ok BoxTrial.VBox13121.node_checks (by decide +kernel)
theorem marginK_13121 : BoxMarginAt BoxTrial.VBox13121.target (floorOfK 4000 13121 BoxTrial.VBox13121.target) :=
  boxMarginAt_mono marginAt_13121 (by decide +kernel)
open private BoxTrial.VBox13123.whole_ok BoxTrial.VBox13123.node_checks BoxTrial.VBox13123.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13123
/-- archive line 13123: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13123 : BoxMarginAt BoxTrial.VBox13123.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13123.whole_ok BoxTrial.VBox13123.node_checks (by decide +kernel)
theorem marginK_13123 : BoxMarginAt BoxTrial.VBox13123.target (floorOfK 4000 13123 BoxTrial.VBox13123.target) :=
  boxMarginAt_mono marginAt_13123 (by decide +kernel)
open private BoxTrial.VBox13124.whole_ok BoxTrial.VBox13124.node_checks BoxTrial.VBox13124.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13124
/-- archive line 13124: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13124 : BoxMarginAt BoxTrial.VBox13124.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13124.whole_ok BoxTrial.VBox13124.node_checks (by decide +kernel)
theorem marginK_13124 : BoxMarginAt BoxTrial.VBox13124.target (floorOfK 4000 13124 BoxTrial.VBox13124.target) :=
  boxMarginAt_mono marginAt_13124 (by decide +kernel)
open private BoxTrial.VBox13128.whole_ok BoxTrial.VBox13128.node_checks BoxTrial.VBox13128.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13128
/-- archive line 13128: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13128 : BoxMarginAt BoxTrial.VBox13128.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13128.whole_ok BoxTrial.VBox13128.node_checks (by decide +kernel)
theorem marginK_13128 : BoxMarginAt BoxTrial.VBox13128.target (floorOfK 4000 13128 BoxTrial.VBox13128.target) :=
  boxMarginAt_mono marginAt_13128 (by decide +kernel)
open private BoxTrial.VBox13129.whole_ok BoxTrial.VBox13129.node_checks BoxTrial.VBox13129.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13129
/-- archive line 13129: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13129 : BoxMarginAt BoxTrial.VBox13129.target (1/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox13129.whole_ok BoxTrial.VBox13129.node_checks (by decide +kernel)
theorem marginK_13129 : BoxMarginAt BoxTrial.VBox13129.target (floorOfK 4000 13129 BoxTrial.VBox13129.target) :=
  boxMarginAt_mono marginAt_13129 (by decide +kernel)
open private BoxTrial.VBox13131.whole_ok BoxTrial.VBox13131.node_checks BoxTrial.VBox13131.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13131
/-- archive line 13131: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13131 : BoxMarginAt BoxTrial.VBox13131.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13131.whole_ok BoxTrial.VBox13131.node_checks (by decide +kernel)
theorem marginK_13131 : BoxMarginAt BoxTrial.VBox13131.target (floorOfK 4000 13131 BoxTrial.VBox13131.target) :=
  boxMarginAt_mono marginAt_13131 (by decide +kernel)
open private BoxTrial.VBox13132.whole_ok BoxTrial.VBox13132.node_checks BoxTrial.VBox13132.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13132
/-- archive line 13132: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13132 : BoxMarginAt BoxTrial.VBox13132.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13132.whole_ok BoxTrial.VBox13132.node_checks (by decide +kernel)
theorem marginK_13132 : BoxMarginAt BoxTrial.VBox13132.target (floorOfK 4000 13132 BoxTrial.VBox13132.target) :=
  boxMarginAt_mono marginAt_13132 (by decide +kernel)
end BoxTrial.VAt_c089
