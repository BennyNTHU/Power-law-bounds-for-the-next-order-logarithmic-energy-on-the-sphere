import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3983
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3985
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3986
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3990
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3991
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3993
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3994
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3997
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3998
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4000
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4001
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4006
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4007
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4009
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4010
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4014
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4015
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4017
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4018
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4021
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4022
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4024
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4025
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4029
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4030
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4032
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4033
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4037
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4038
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4040
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4041
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4044
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4045
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4047
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4048
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4060
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4071
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4076
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4077
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4081
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4082
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4085
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4086
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4090
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4092
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4094
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4095
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4106
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4114
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4115
namespace BoxTrial.VAt_c028
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox3983.whole_ok BoxTrial.VBox3983.node_checks BoxTrial.VBox3983.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3983
/-- archive line 3983: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3983 : BoxMarginAt BoxTrial.VBox3983.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3983.whole_ok BoxTrial.VBox3983.node_checks (by decide +kernel)
theorem marginK_3983 : BoxMarginAt BoxTrial.VBox3983.target (floorOfK 4000 3983 BoxTrial.VBox3983.target) :=
  boxMarginAt_mono marginAt_3983 (by decide +kernel)
open private BoxTrial.VBox3985.whole_ok BoxTrial.VBox3985.node_checks BoxTrial.VBox3985.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3985
/-- archive line 3985: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3985 : BoxMarginAt BoxTrial.VBox3985.target (31/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3985.whole_ok BoxTrial.VBox3985.node_checks (by decide +kernel)
theorem marginK_3985 : BoxMarginAt BoxTrial.VBox3985.target (floorOfK 4000 3985 BoxTrial.VBox3985.target) :=
  boxMarginAt_mono marginAt_3985 (by decide +kernel)
open private BoxTrial.VBox3986.whole_ok BoxTrial.VBox3986.node_checks BoxTrial.VBox3986.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3986
/-- archive line 3986: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3986 : BoxMarginAt BoxTrial.VBox3986.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3986.whole_ok BoxTrial.VBox3986.node_checks (by decide +kernel)
theorem marginK_3986 : BoxMarginAt BoxTrial.VBox3986.target (floorOfK 4000 3986 BoxTrial.VBox3986.target) :=
  boxMarginAt_mono marginAt_3986 (by decide +kernel)
open private BoxTrial.VBox3990.whole_ok BoxTrial.VBox3990.node_checks BoxTrial.VBox3990.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3990
/-- archive line 3990: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3990 : BoxMarginAt BoxTrial.VBox3990.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3990.whole_ok BoxTrial.VBox3990.node_checks (by decide +kernel)
theorem marginK_3990 : BoxMarginAt BoxTrial.VBox3990.target (floorOfK 4000 3990 BoxTrial.VBox3990.target) :=
  boxMarginAt_mono marginAt_3990 (by decide +kernel)
open private BoxTrial.VBox3991.whole_ok BoxTrial.VBox3991.node_checks BoxTrial.VBox3991.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3991
/-- archive line 3991: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3991 : BoxMarginAt BoxTrial.VBox3991.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox3991.whole_ok BoxTrial.VBox3991.node_checks (by decide +kernel)
theorem marginK_3991 : BoxMarginAt BoxTrial.VBox3991.target (floorOfK 4000 3991 BoxTrial.VBox3991.target) :=
  boxMarginAt_mono marginAt_3991 (by decide +kernel)
open private BoxTrial.VBox3993.whole_ok BoxTrial.VBox3993.node_checks BoxTrial.VBox3993.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3993
/-- archive line 3993: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3993 : BoxMarginAt BoxTrial.VBox3993.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox3993.whole_ok BoxTrial.VBox3993.node_checks (by decide +kernel)
theorem marginK_3993 : BoxMarginAt BoxTrial.VBox3993.target (floorOfK 4000 3993 BoxTrial.VBox3993.target) :=
  boxMarginAt_mono marginAt_3993 (by decide +kernel)
open private BoxTrial.VBox3994.whole_ok BoxTrial.VBox3994.node_checks BoxTrial.VBox3994.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3994
/-- archive line 3994: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3994 : BoxMarginAt BoxTrial.VBox3994.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3994.whole_ok BoxTrial.VBox3994.node_checks (by decide +kernel)
theorem marginK_3994 : BoxMarginAt BoxTrial.VBox3994.target (floorOfK 4000 3994 BoxTrial.VBox3994.target) :=
  boxMarginAt_mono marginAt_3994 (by decide +kernel)
open private BoxTrial.VBox3997.whole_ok BoxTrial.VBox3997.node_checks BoxTrial.VBox3997.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3997
/-- archive line 3997: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3997 : BoxMarginAt BoxTrial.VBox3997.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3997.whole_ok BoxTrial.VBox3997.node_checks (by decide +kernel)
theorem marginK_3997 : BoxMarginAt BoxTrial.VBox3997.target (floorOfK 4000 3997 BoxTrial.VBox3997.target) :=
  boxMarginAt_mono marginAt_3997 (by decide +kernel)
open private BoxTrial.VBox3998.whole_ok BoxTrial.VBox3998.node_checks BoxTrial.VBox3998.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3998
/-- archive line 3998: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3998 : BoxMarginAt BoxTrial.VBox3998.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3998.whole_ok BoxTrial.VBox3998.node_checks (by decide +kernel)
theorem marginK_3998 : BoxMarginAt BoxTrial.VBox3998.target (floorOfK 4000 3998 BoxTrial.VBox3998.target) :=
  boxMarginAt_mono marginAt_3998 (by decide +kernel)
open private BoxTrial.VBox4000.whole_ok BoxTrial.VBox4000.node_checks BoxTrial.VBox4000.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4000
/-- archive line 4000: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4000 : BoxMarginAt BoxTrial.VBox4000.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4000.whole_ok BoxTrial.VBox4000.node_checks (by decide +kernel)
theorem marginK_4000 : BoxMarginAt BoxTrial.VBox4000.target (floorOfK 4000 4000 BoxTrial.VBox4000.target) :=
  boxMarginAt_mono marginAt_4000 (by decide +kernel)
open private BoxTrial.VBox4001.whole_ok BoxTrial.VBox4001.node_checks BoxTrial.VBox4001.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4001
/-- archive line 4001: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4001 : BoxMarginAt BoxTrial.VBox4001.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4001.whole_ok BoxTrial.VBox4001.node_checks (by decide +kernel)
theorem marginK_4001 : BoxMarginAt BoxTrial.VBox4001.target (floorOfK 4000 4001 BoxTrial.VBox4001.target) :=
  boxMarginAt_mono marginAt_4001 (by decide +kernel)
open private BoxTrial.VBox4006.whole_ok BoxTrial.VBox4006.node_checks BoxTrial.VBox4006.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4006
/-- archive line 4006: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4006 : BoxMarginAt BoxTrial.VBox4006.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4006.whole_ok BoxTrial.VBox4006.node_checks (by decide +kernel)
theorem marginK_4006 : BoxMarginAt BoxTrial.VBox4006.target (floorOfK 4000 4006 BoxTrial.VBox4006.target) :=
  boxMarginAt_mono marginAt_4006 (by decide +kernel)
open private BoxTrial.VBox4007.whole_ok BoxTrial.VBox4007.node_checks BoxTrial.VBox4007.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4007
/-- archive line 4007: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4007 : BoxMarginAt BoxTrial.VBox4007.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4007.whole_ok BoxTrial.VBox4007.node_checks (by decide +kernel)
theorem marginK_4007 : BoxMarginAt BoxTrial.VBox4007.target (floorOfK 4000 4007 BoxTrial.VBox4007.target) :=
  boxMarginAt_mono marginAt_4007 (by decide +kernel)
open private BoxTrial.VBox4009.whole_ok BoxTrial.VBox4009.node_checks BoxTrial.VBox4009.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4009
/-- archive line 4009: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4009 : BoxMarginAt BoxTrial.VBox4009.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4009.whole_ok BoxTrial.VBox4009.node_checks (by decide +kernel)
theorem marginK_4009 : BoxMarginAt BoxTrial.VBox4009.target (floorOfK 4000 4009 BoxTrial.VBox4009.target) :=
  boxMarginAt_mono marginAt_4009 (by decide +kernel)
open private BoxTrial.VBox4010.whole_ok BoxTrial.VBox4010.node_checks BoxTrial.VBox4010.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4010
/-- archive line 4010: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4010 : BoxMarginAt BoxTrial.VBox4010.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4010.whole_ok BoxTrial.VBox4010.node_checks (by decide +kernel)
theorem marginK_4010 : BoxMarginAt BoxTrial.VBox4010.target (floorOfK 4000 4010 BoxTrial.VBox4010.target) :=
  boxMarginAt_mono marginAt_4010 (by decide +kernel)
open private BoxTrial.VBox4014.whole_ok BoxTrial.VBox4014.node_checks BoxTrial.VBox4014.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4014
/-- archive line 4014: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4014 : BoxMarginAt BoxTrial.VBox4014.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4014.whole_ok BoxTrial.VBox4014.node_checks (by decide +kernel)
theorem marginK_4014 : BoxMarginAt BoxTrial.VBox4014.target (floorOfK 4000 4014 BoxTrial.VBox4014.target) :=
  boxMarginAt_mono marginAt_4014 (by decide +kernel)
open private BoxTrial.VBox4015.whole_ok BoxTrial.VBox4015.node_checks BoxTrial.VBox4015.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4015
/-- archive line 4015: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4015 : BoxMarginAt BoxTrial.VBox4015.target (23/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4015.whole_ok BoxTrial.VBox4015.node_checks (by decide +kernel)
theorem marginK_4015 : BoxMarginAt BoxTrial.VBox4015.target (floorOfK 4000 4015 BoxTrial.VBox4015.target) :=
  boxMarginAt_mono marginAt_4015 (by decide +kernel)
open private BoxTrial.VBox4017.whole_ok BoxTrial.VBox4017.node_checks BoxTrial.VBox4017.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4017
/-- archive line 4017: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4017 : BoxMarginAt BoxTrial.VBox4017.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4017.whole_ok BoxTrial.VBox4017.node_checks (by decide +kernel)
theorem marginK_4017 : BoxMarginAt BoxTrial.VBox4017.target (floorOfK 4000 4017 BoxTrial.VBox4017.target) :=
  boxMarginAt_mono marginAt_4017 (by decide +kernel)
open private BoxTrial.VBox4018.whole_ok BoxTrial.VBox4018.node_checks BoxTrial.VBox4018.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4018
/-- archive line 4018: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4018 : BoxMarginAt BoxTrial.VBox4018.target (49/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4018.whole_ok BoxTrial.VBox4018.node_checks (by decide +kernel)
theorem marginK_4018 : BoxMarginAt BoxTrial.VBox4018.target (floorOfK 4000 4018 BoxTrial.VBox4018.target) :=
  boxMarginAt_mono marginAt_4018 (by decide +kernel)
open private BoxTrial.VBox4021.whole_ok BoxTrial.VBox4021.node_checks BoxTrial.VBox4021.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4021
/-- archive line 4021: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4021 : BoxMarginAt BoxTrial.VBox4021.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4021.whole_ok BoxTrial.VBox4021.node_checks (by decide +kernel)
theorem marginK_4021 : BoxMarginAt BoxTrial.VBox4021.target (floorOfK 4000 4021 BoxTrial.VBox4021.target) :=
  boxMarginAt_mono marginAt_4021 (by decide +kernel)
open private BoxTrial.VBox4022.whole_ok BoxTrial.VBox4022.node_checks BoxTrial.VBox4022.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4022
/-- archive line 4022: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4022 : BoxMarginAt BoxTrial.VBox4022.target (7/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4022.whole_ok BoxTrial.VBox4022.node_checks (by decide +kernel)
theorem marginK_4022 : BoxMarginAt BoxTrial.VBox4022.target (floorOfK 4000 4022 BoxTrial.VBox4022.target) :=
  boxMarginAt_mono marginAt_4022 (by decide +kernel)
open private BoxTrial.VBox4024.whole_ok BoxTrial.VBox4024.node_checks BoxTrial.VBox4024.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4024
/-- archive line 4024: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4024 : BoxMarginAt BoxTrial.VBox4024.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4024.whole_ok BoxTrial.VBox4024.node_checks (by decide +kernel)
theorem marginK_4024 : BoxMarginAt BoxTrial.VBox4024.target (floorOfK 4000 4024 BoxTrial.VBox4024.target) :=
  boxMarginAt_mono marginAt_4024 (by decide +kernel)
open private BoxTrial.VBox4025.whole_ok BoxTrial.VBox4025.node_checks BoxTrial.VBox4025.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4025
/-- archive line 4025: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4025 : BoxMarginAt BoxTrial.VBox4025.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4025.whole_ok BoxTrial.VBox4025.node_checks (by decide +kernel)
theorem marginK_4025 : BoxMarginAt BoxTrial.VBox4025.target (floorOfK 4000 4025 BoxTrial.VBox4025.target) :=
  boxMarginAt_mono marginAt_4025 (by decide +kernel)
open private BoxTrial.VBox4029.whole_ok BoxTrial.VBox4029.node_checks BoxTrial.VBox4029.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4029
/-- archive line 4029: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4029 : BoxMarginAt BoxTrial.VBox4029.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4029.whole_ok BoxTrial.VBox4029.node_checks (by decide +kernel)
theorem marginK_4029 : BoxMarginAt BoxTrial.VBox4029.target (floorOfK 4000 4029 BoxTrial.VBox4029.target) :=
  boxMarginAt_mono marginAt_4029 (by decide +kernel)
open private BoxTrial.VBox4030.whole_ok BoxTrial.VBox4030.node_checks BoxTrial.VBox4030.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4030
/-- archive line 4030: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4030 : BoxMarginAt BoxTrial.VBox4030.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4030.whole_ok BoxTrial.VBox4030.node_checks (by decide +kernel)
theorem marginK_4030 : BoxMarginAt BoxTrial.VBox4030.target (floorOfK 4000 4030 BoxTrial.VBox4030.target) :=
  boxMarginAt_mono marginAt_4030 (by decide +kernel)
open private BoxTrial.VBox4032.whole_ok BoxTrial.VBox4032.node_checks BoxTrial.VBox4032.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4032
/-- archive line 4032: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4032 : BoxMarginAt BoxTrial.VBox4032.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4032.whole_ok BoxTrial.VBox4032.node_checks (by decide +kernel)
theorem marginK_4032 : BoxMarginAt BoxTrial.VBox4032.target (floorOfK 4000 4032 BoxTrial.VBox4032.target) :=
  boxMarginAt_mono marginAt_4032 (by decide +kernel)
open private BoxTrial.VBox4033.whole_ok BoxTrial.VBox4033.node_checks BoxTrial.VBox4033.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4033
/-- archive line 4033: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4033 : BoxMarginAt BoxTrial.VBox4033.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4033.whole_ok BoxTrial.VBox4033.node_checks (by decide +kernel)
theorem marginK_4033 : BoxMarginAt BoxTrial.VBox4033.target (floorOfK 4000 4033 BoxTrial.VBox4033.target) :=
  boxMarginAt_mono marginAt_4033 (by decide +kernel)
open private BoxTrial.VBox4037.whole_ok BoxTrial.VBox4037.node_checks BoxTrial.VBox4037.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4037
/-- archive line 4037: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4037 : BoxMarginAt BoxTrial.VBox4037.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4037.whole_ok BoxTrial.VBox4037.node_checks (by decide +kernel)
theorem marginK_4037 : BoxMarginAt BoxTrial.VBox4037.target (floorOfK 4000 4037 BoxTrial.VBox4037.target) :=
  boxMarginAt_mono marginAt_4037 (by decide +kernel)
open private BoxTrial.VBox4038.whole_ok BoxTrial.VBox4038.node_checks BoxTrial.VBox4038.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4038
/-- archive line 4038: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4038 : BoxMarginAt BoxTrial.VBox4038.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4038.whole_ok BoxTrial.VBox4038.node_checks (by decide +kernel)
theorem marginK_4038 : BoxMarginAt BoxTrial.VBox4038.target (floorOfK 4000 4038 BoxTrial.VBox4038.target) :=
  boxMarginAt_mono marginAt_4038 (by decide +kernel)
open private BoxTrial.VBox4040.whole_ok BoxTrial.VBox4040.node_checks BoxTrial.VBox4040.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4040
/-- archive line 4040: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4040 : BoxMarginAt BoxTrial.VBox4040.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4040.whole_ok BoxTrial.VBox4040.node_checks (by decide +kernel)
theorem marginK_4040 : BoxMarginAt BoxTrial.VBox4040.target (floorOfK 4000 4040 BoxTrial.VBox4040.target) :=
  boxMarginAt_mono marginAt_4040 (by decide +kernel)
open private BoxTrial.VBox4041.whole_ok BoxTrial.VBox4041.node_checks BoxTrial.VBox4041.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4041
/-- archive line 4041: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4041 : BoxMarginAt BoxTrial.VBox4041.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4041.whole_ok BoxTrial.VBox4041.node_checks (by decide +kernel)
theorem marginK_4041 : BoxMarginAt BoxTrial.VBox4041.target (floorOfK 4000 4041 BoxTrial.VBox4041.target) :=
  boxMarginAt_mono marginAt_4041 (by decide +kernel)
open private BoxTrial.VBox4044.whole_ok BoxTrial.VBox4044.node_checks BoxTrial.VBox4044.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4044
/-- archive line 4044: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4044 : BoxMarginAt BoxTrial.VBox4044.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4044.whole_ok BoxTrial.VBox4044.node_checks (by decide +kernel)
theorem marginK_4044 : BoxMarginAt BoxTrial.VBox4044.target (floorOfK 4000 4044 BoxTrial.VBox4044.target) :=
  boxMarginAt_mono marginAt_4044 (by decide +kernel)
open private BoxTrial.VBox4045.whole_ok BoxTrial.VBox4045.node_checks BoxTrial.VBox4045.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4045
/-- archive line 4045: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4045 : BoxMarginAt BoxTrial.VBox4045.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4045.whole_ok BoxTrial.VBox4045.node_checks (by decide +kernel)
theorem marginK_4045 : BoxMarginAt BoxTrial.VBox4045.target (floorOfK 4000 4045 BoxTrial.VBox4045.target) :=
  boxMarginAt_mono marginAt_4045 (by decide +kernel)
open private BoxTrial.VBox4047.whole_ok BoxTrial.VBox4047.node_checks BoxTrial.VBox4047.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4047
/-- archive line 4047: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4047 : BoxMarginAt BoxTrial.VBox4047.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4047.whole_ok BoxTrial.VBox4047.node_checks (by decide +kernel)
theorem marginK_4047 : BoxMarginAt BoxTrial.VBox4047.target (floorOfK 4000 4047 BoxTrial.VBox4047.target) :=
  boxMarginAt_mono marginAt_4047 (by decide +kernel)
open private BoxTrial.VBox4048.whole_ok BoxTrial.VBox4048.node_checks BoxTrial.VBox4048.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4048
/-- archive line 4048: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4048 : BoxMarginAt BoxTrial.VBox4048.target (47/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4048.whole_ok BoxTrial.VBox4048.node_checks (by decide +kernel)
theorem marginK_4048 : BoxMarginAt BoxTrial.VBox4048.target (floorOfK 4000 4048 BoxTrial.VBox4048.target) :=
  boxMarginAt_mono marginAt_4048 (by decide +kernel)
open private BoxTrial.VBox4060.whole_ok BoxTrial.VBox4060.node_checks BoxTrial.VBox4060.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4060
/-- archive line 4060: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4060 : BoxMarginAt BoxTrial.VBox4060.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4060.whole_ok BoxTrial.VBox4060.node_checks (by decide +kernel)
theorem marginK_4060 : BoxMarginAt BoxTrial.VBox4060.target (floorOfK 4000 4060 BoxTrial.VBox4060.target) :=
  boxMarginAt_mono marginAt_4060 (by decide +kernel)
open private BoxTrial.VBox4071.whole_ok BoxTrial.VBox4071.node_checks BoxTrial.VBox4071.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4071
/-- archive line 4071: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4071 : BoxMarginAt BoxTrial.VBox4071.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4071.whole_ok BoxTrial.VBox4071.node_checks (by decide +kernel)
theorem marginK_4071 : BoxMarginAt BoxTrial.VBox4071.target (floorOfK 4000 4071 BoxTrial.VBox4071.target) :=
  boxMarginAt_mono marginAt_4071 (by decide +kernel)
open private BoxTrial.VBox4076.whole_ok BoxTrial.VBox4076.node_checks BoxTrial.VBox4076.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4076
/-- archive line 4076: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4076 : BoxMarginAt BoxTrial.VBox4076.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4076.whole_ok BoxTrial.VBox4076.node_checks (by decide +kernel)
theorem marginK_4076 : BoxMarginAt BoxTrial.VBox4076.target (floorOfK 4000 4076 BoxTrial.VBox4076.target) :=
  boxMarginAt_mono marginAt_4076 (by decide +kernel)
open private BoxTrial.VBox4077.whole_ok BoxTrial.VBox4077.node_checks BoxTrial.VBox4077.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4077
/-- archive line 4077: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4077 : BoxMarginAt BoxTrial.VBox4077.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4077.whole_ok BoxTrial.VBox4077.node_checks (by decide +kernel)
theorem marginK_4077 : BoxMarginAt BoxTrial.VBox4077.target (floorOfK 4000 4077 BoxTrial.VBox4077.target) :=
  boxMarginAt_mono marginAt_4077 (by decide +kernel)
open private BoxTrial.VBox4081.whole_ok BoxTrial.VBox4081.node_checks BoxTrial.VBox4081.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4081
/-- archive line 4081: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4081 : BoxMarginAt BoxTrial.VBox4081.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox4081.whole_ok BoxTrial.VBox4081.node_checks (by decide +kernel)
theorem marginK_4081 : BoxMarginAt BoxTrial.VBox4081.target (floorOfK 4000 4081 BoxTrial.VBox4081.target) :=
  boxMarginAt_mono marginAt_4081 (by decide +kernel)
open private BoxTrial.VBox4082.whole_ok BoxTrial.VBox4082.node_checks BoxTrial.VBox4082.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4082
/-- archive line 4082: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4082 : BoxMarginAt BoxTrial.VBox4082.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4082.whole_ok BoxTrial.VBox4082.node_checks (by decide +kernel)
theorem marginK_4082 : BoxMarginAt BoxTrial.VBox4082.target (floorOfK 4000 4082 BoxTrial.VBox4082.target) :=
  boxMarginAt_mono marginAt_4082 (by decide +kernel)
open private BoxTrial.VBox4085.whole_ok BoxTrial.VBox4085.node_checks BoxTrial.VBox4085.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4085
/-- archive line 4085: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4085 : BoxMarginAt BoxTrial.VBox4085.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4085.whole_ok BoxTrial.VBox4085.node_checks (by decide +kernel)
theorem marginK_4085 : BoxMarginAt BoxTrial.VBox4085.target (floorOfK 4000 4085 BoxTrial.VBox4085.target) :=
  boxMarginAt_mono marginAt_4085 (by decide +kernel)
open private BoxTrial.VBox4086.whole_ok BoxTrial.VBox4086.node_checks BoxTrial.VBox4086.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4086
/-- archive line 4086: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4086 : BoxMarginAt BoxTrial.VBox4086.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4086.whole_ok BoxTrial.VBox4086.node_checks (by decide +kernel)
theorem marginK_4086 : BoxMarginAt BoxTrial.VBox4086.target (floorOfK 4000 4086 BoxTrial.VBox4086.target) :=
  boxMarginAt_mono marginAt_4086 (by decide +kernel)
open private BoxTrial.VBox4090.whole_ok BoxTrial.VBox4090.node_checks BoxTrial.VBox4090.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4090
/-- archive line 4090: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4090 : BoxMarginAt BoxTrial.VBox4090.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4090.whole_ok BoxTrial.VBox4090.node_checks (by decide +kernel)
theorem marginK_4090 : BoxMarginAt BoxTrial.VBox4090.target (floorOfK 4000 4090 BoxTrial.VBox4090.target) :=
  boxMarginAt_mono marginAt_4090 (by decide +kernel)
open private BoxTrial.VBox4092.whole_ok BoxTrial.VBox4092.node_checks BoxTrial.VBox4092.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4092
/-- archive line 4092: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4092 : BoxMarginAt BoxTrial.VBox4092.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4092.whole_ok BoxTrial.VBox4092.node_checks (by decide +kernel)
theorem marginK_4092 : BoxMarginAt BoxTrial.VBox4092.target (floorOfK 4000 4092 BoxTrial.VBox4092.target) :=
  boxMarginAt_mono marginAt_4092 (by decide +kernel)
open private BoxTrial.VBox4094.whole_ok BoxTrial.VBox4094.node_checks BoxTrial.VBox4094.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4094
/-- archive line 4094: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4094 : BoxMarginAt BoxTrial.VBox4094.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4094.whole_ok BoxTrial.VBox4094.node_checks (by decide +kernel)
theorem marginK_4094 : BoxMarginAt BoxTrial.VBox4094.target (floorOfK 4000 4094 BoxTrial.VBox4094.target) :=
  boxMarginAt_mono marginAt_4094 (by decide +kernel)
open private BoxTrial.VBox4095.whole_ok BoxTrial.VBox4095.node_checks BoxTrial.VBox4095.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4095
/-- archive line 4095: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4095 : BoxMarginAt BoxTrial.VBox4095.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4095.whole_ok BoxTrial.VBox4095.node_checks (by decide +kernel)
theorem marginK_4095 : BoxMarginAt BoxTrial.VBox4095.target (floorOfK 4000 4095 BoxTrial.VBox4095.target) :=
  boxMarginAt_mono marginAt_4095 (by decide +kernel)
open private BoxTrial.VBox4106.whole_ok BoxTrial.VBox4106.node_checks BoxTrial.VBox4106.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4106
/-- archive line 4106: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4106 : BoxMarginAt BoxTrial.VBox4106.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4106.whole_ok BoxTrial.VBox4106.node_checks (by decide +kernel)
theorem marginK_4106 : BoxMarginAt BoxTrial.VBox4106.target (floorOfK 4000 4106 BoxTrial.VBox4106.target) :=
  boxMarginAt_mono marginAt_4106 (by decide +kernel)
open private BoxTrial.VBox4114.whole_ok BoxTrial.VBox4114.node_checks BoxTrial.VBox4114.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4114
/-- archive line 4114: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4114 : BoxMarginAt BoxTrial.VBox4114.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4114.whole_ok BoxTrial.VBox4114.node_checks (by decide +kernel)
theorem marginK_4114 : BoxMarginAt BoxTrial.VBox4114.target (floorOfK 4000 4114 BoxTrial.VBox4114.target) :=
  boxMarginAt_mono marginAt_4114 (by decide +kernel)
open private BoxTrial.VBox4115.whole_ok BoxTrial.VBox4115.node_checks BoxTrial.VBox4115.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4115
/-- archive line 4115: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4115 : BoxMarginAt BoxTrial.VBox4115.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4115.whole_ok BoxTrial.VBox4115.node_checks (by decide +kernel)
theorem marginK_4115 : BoxMarginAt BoxTrial.VBox4115.target (floorOfK 4000 4115 BoxTrial.VBox4115.target) :=
  boxMarginAt_mono marginAt_4115 (by decide +kernel)
end BoxTrial.VAt_c028
