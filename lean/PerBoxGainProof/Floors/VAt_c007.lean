import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1000
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1005
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1008
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1017
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1018
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1020
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1022
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1023
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1026
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1027
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1029
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1031
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1032
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1036
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1039
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1045
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1052
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1053
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1061
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1063
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1064
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1067
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1073
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1081
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1082
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1084
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1085
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1097
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1098
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1100
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1101
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1105
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1106
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1108
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1109
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1112
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1113
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1115
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1116
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1121
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1122
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1124
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1125
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1128
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1129
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1131
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1132
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1136
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1137
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1139
namespace BoxTrial.VAt_c007
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox1000.whole_ok BoxTrial.VBox1000.node_checks BoxTrial.VBox1000.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1000
/-- archive line 1000: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1000 : BoxMarginAt BoxTrial.VBox1000.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1000.whole_ok BoxTrial.VBox1000.node_checks (by decide +kernel)
theorem marginK_1000 : BoxMarginAt BoxTrial.VBox1000.target (floorOfK 4000 1000 BoxTrial.VBox1000.target) :=
  boxMarginAt_mono marginAt_1000 (by decide +kernel)
open private BoxTrial.VBox1005.whole_ok BoxTrial.VBox1005.node_checks BoxTrial.VBox1005.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1005
/-- archive line 1005: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1005 : BoxMarginAt BoxTrial.VBox1005.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1005.whole_ok BoxTrial.VBox1005.node_checks (by decide +kernel)
theorem marginK_1005 : BoxMarginAt BoxTrial.VBox1005.target (floorOfK 4000 1005 BoxTrial.VBox1005.target) :=
  boxMarginAt_mono marginAt_1005 (by decide +kernel)
open private BoxTrial.VBox1008.whole_ok BoxTrial.VBox1008.node_checks BoxTrial.VBox1008.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1008
/-- archive line 1008: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1008 : BoxMarginAt BoxTrial.VBox1008.target (1/25 : ℚ) :=
  valueMarginAt BoxTrial.VBox1008.whole_ok BoxTrial.VBox1008.node_checks (by decide +kernel)
theorem marginK_1008 : BoxMarginAt BoxTrial.VBox1008.target (floorOfK 4000 1008 BoxTrial.VBox1008.target) :=
  boxMarginAt_mono marginAt_1008 (by decide +kernel)
open private BoxTrial.VBox1017.whole_ok BoxTrial.VBox1017.node_checks BoxTrial.VBox1017.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1017
/-- archive line 1017: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1017 : BoxMarginAt BoxTrial.VBox1017.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1017.whole_ok BoxTrial.VBox1017.node_checks (by decide +kernel)
theorem marginK_1017 : BoxMarginAt BoxTrial.VBox1017.target (floorOfK 4000 1017 BoxTrial.VBox1017.target) :=
  boxMarginAt_mono marginAt_1017 (by decide +kernel)
open private BoxTrial.VBox1018.whole_ok BoxTrial.VBox1018.node_checks BoxTrial.VBox1018.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1018
/-- archive line 1018: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1018 : BoxMarginAt BoxTrial.VBox1018.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1018.whole_ok BoxTrial.VBox1018.node_checks (by decide +kernel)
theorem marginK_1018 : BoxMarginAt BoxTrial.VBox1018.target (floorOfK 4000 1018 BoxTrial.VBox1018.target) :=
  boxMarginAt_mono marginAt_1018 (by decide +kernel)
open private BoxTrial.VBox1020.whole_ok BoxTrial.VBox1020.node_checks BoxTrial.VBox1020.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1020
/-- archive line 1020: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1020 : BoxMarginAt BoxTrial.VBox1020.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1020.whole_ok BoxTrial.VBox1020.node_checks (by decide +kernel)
theorem marginK_1020 : BoxMarginAt BoxTrial.VBox1020.target (floorOfK 4000 1020 BoxTrial.VBox1020.target) :=
  boxMarginAt_mono marginAt_1020 (by decide +kernel)
open private BoxTrial.VBox1022.whole_ok BoxTrial.VBox1022.node_checks BoxTrial.VBox1022.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1022
/-- archive line 1022: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1022 : BoxMarginAt BoxTrial.VBox1022.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1022.whole_ok BoxTrial.VBox1022.node_checks (by decide +kernel)
theorem marginK_1022 : BoxMarginAt BoxTrial.VBox1022.target (floorOfK 4000 1022 BoxTrial.VBox1022.target) :=
  boxMarginAt_mono marginAt_1022 (by decide +kernel)
open private BoxTrial.VBox1023.whole_ok BoxTrial.VBox1023.node_checks BoxTrial.VBox1023.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1023
/-- archive line 1023: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1023 : BoxMarginAt BoxTrial.VBox1023.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox1023.whole_ok BoxTrial.VBox1023.node_checks (by decide +kernel)
theorem marginK_1023 : BoxMarginAt BoxTrial.VBox1023.target (floorOfK 4000 1023 BoxTrial.VBox1023.target) :=
  boxMarginAt_mono marginAt_1023 (by decide +kernel)
open private BoxTrial.VBox1026.whole_ok BoxTrial.VBox1026.node_checks BoxTrial.VBox1026.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1026
/-- archive line 1026: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1026 : BoxMarginAt BoxTrial.VBox1026.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox1026.whole_ok BoxTrial.VBox1026.node_checks (by decide +kernel)
theorem marginK_1026 : BoxMarginAt BoxTrial.VBox1026.target (floorOfK 4000 1026 BoxTrial.VBox1026.target) :=
  boxMarginAt_mono marginAt_1026 (by decide +kernel)
open private BoxTrial.VBox1027.whole_ok BoxTrial.VBox1027.node_checks BoxTrial.VBox1027.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1027
/-- archive line 1027: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1027 : BoxMarginAt BoxTrial.VBox1027.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1027.whole_ok BoxTrial.VBox1027.node_checks (by decide +kernel)
theorem marginK_1027 : BoxMarginAt BoxTrial.VBox1027.target (floorOfK 4000 1027 BoxTrial.VBox1027.target) :=
  boxMarginAt_mono marginAt_1027 (by decide +kernel)
open private BoxTrial.VBox1029.whole_ok BoxTrial.VBox1029.node_checks BoxTrial.VBox1029.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1029
/-- archive line 1029: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1029 : BoxMarginAt BoxTrial.VBox1029.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox1029.whole_ok BoxTrial.VBox1029.node_checks (by decide +kernel)
theorem marginK_1029 : BoxMarginAt BoxTrial.VBox1029.target (floorOfK 4000 1029 BoxTrial.VBox1029.target) :=
  boxMarginAt_mono marginAt_1029 (by decide +kernel)
open private BoxTrial.VBox1031.whole_ok BoxTrial.VBox1031.node_checks BoxTrial.VBox1031.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1031
/-- archive line 1031: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1031 : BoxMarginAt BoxTrial.VBox1031.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1031.whole_ok BoxTrial.VBox1031.node_checks (by decide +kernel)
theorem marginK_1031 : BoxMarginAt BoxTrial.VBox1031.target (floorOfK 4000 1031 BoxTrial.VBox1031.target) :=
  boxMarginAt_mono marginAt_1031 (by decide +kernel)
open private BoxTrial.VBox1032.whole_ok BoxTrial.VBox1032.node_checks BoxTrial.VBox1032.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1032
/-- archive line 1032: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1032 : BoxMarginAt BoxTrial.VBox1032.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1032.whole_ok BoxTrial.VBox1032.node_checks (by decide +kernel)
theorem marginK_1032 : BoxMarginAt BoxTrial.VBox1032.target (floorOfK 4000 1032 BoxTrial.VBox1032.target) :=
  boxMarginAt_mono marginAt_1032 (by decide +kernel)
open private BoxTrial.VBox1036.whole_ok BoxTrial.VBox1036.node_checks BoxTrial.VBox1036.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1036
/-- archive line 1036: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1036 : BoxMarginAt BoxTrial.VBox1036.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1036.whole_ok BoxTrial.VBox1036.node_checks (by decide +kernel)
theorem marginK_1036 : BoxMarginAt BoxTrial.VBox1036.target (floorOfK 4000 1036 BoxTrial.VBox1036.target) :=
  boxMarginAt_mono marginAt_1036 (by decide +kernel)
open private BoxTrial.VBox1039.whole_ok BoxTrial.VBox1039.node_checks BoxTrial.VBox1039.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1039
/-- archive line 1039: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1039 : BoxMarginAt BoxTrial.VBox1039.target (43/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1039.whole_ok BoxTrial.VBox1039.node_checks (by decide +kernel)
theorem marginK_1039 : BoxMarginAt BoxTrial.VBox1039.target (floorOfK 4000 1039 BoxTrial.VBox1039.target) :=
  boxMarginAt_mono marginAt_1039 (by decide +kernel)
open private BoxTrial.VBox1045.whole_ok BoxTrial.VBox1045.node_checks BoxTrial.VBox1045.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1045
/-- archive line 1045: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1045 : BoxMarginAt BoxTrial.VBox1045.target (1/25 : ℚ) :=
  valueMarginAt BoxTrial.VBox1045.whole_ok BoxTrial.VBox1045.node_checks (by decide +kernel)
theorem marginK_1045 : BoxMarginAt BoxTrial.VBox1045.target (floorOfK 4000 1045 BoxTrial.VBox1045.target) :=
  boxMarginAt_mono marginAt_1045 (by decide +kernel)
open private BoxTrial.VBox1052.whole_ok BoxTrial.VBox1052.node_checks BoxTrial.VBox1052.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1052
/-- archive line 1052: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1052 : BoxMarginAt BoxTrial.VBox1052.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1052.whole_ok BoxTrial.VBox1052.node_checks (by decide +kernel)
theorem marginK_1052 : BoxMarginAt BoxTrial.VBox1052.target (floorOfK 4000 1052 BoxTrial.VBox1052.target) :=
  boxMarginAt_mono marginAt_1052 (by decide +kernel)
open private BoxTrial.VBox1053.whole_ok BoxTrial.VBox1053.node_checks BoxTrial.VBox1053.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1053
/-- archive line 1053: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1053 : BoxMarginAt BoxTrial.VBox1053.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1053.whole_ok BoxTrial.VBox1053.node_checks (by decide +kernel)
theorem marginK_1053 : BoxMarginAt BoxTrial.VBox1053.target (floorOfK 4000 1053 BoxTrial.VBox1053.target) :=
  boxMarginAt_mono marginAt_1053 (by decide +kernel)
open private BoxTrial.VBox1061.whole_ok BoxTrial.VBox1061.node_checks BoxTrial.VBox1061.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1061
/-- archive line 1061: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1061 : BoxMarginAt BoxTrial.VBox1061.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox1061.whole_ok BoxTrial.VBox1061.node_checks (by decide +kernel)
theorem marginK_1061 : BoxMarginAt BoxTrial.VBox1061.target (floorOfK 4000 1061 BoxTrial.VBox1061.target) :=
  boxMarginAt_mono marginAt_1061 (by decide +kernel)
open private BoxTrial.VBox1063.whole_ok BoxTrial.VBox1063.node_checks BoxTrial.VBox1063.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1063
/-- archive line 1063: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1063 : BoxMarginAt BoxTrial.VBox1063.target (37/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1063.whole_ok BoxTrial.VBox1063.node_checks (by decide +kernel)
theorem marginK_1063 : BoxMarginAt BoxTrial.VBox1063.target (floorOfK 4000 1063 BoxTrial.VBox1063.target) :=
  boxMarginAt_mono marginAt_1063 (by decide +kernel)
open private BoxTrial.VBox1064.whole_ok BoxTrial.VBox1064.node_checks BoxTrial.VBox1064.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1064
/-- archive line 1064: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1064 : BoxMarginAt BoxTrial.VBox1064.target (19/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1064.whole_ok BoxTrial.VBox1064.node_checks (by decide +kernel)
theorem marginK_1064 : BoxMarginAt BoxTrial.VBox1064.target (floorOfK 4000 1064 BoxTrial.VBox1064.target) :=
  boxMarginAt_mono marginAt_1064 (by decide +kernel)
open private BoxTrial.VBox1067.whole_ok BoxTrial.VBox1067.node_checks BoxTrial.VBox1067.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1067
/-- archive line 1067: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1067 : BoxMarginAt BoxTrial.VBox1067.target (9/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1067.whole_ok BoxTrial.VBox1067.node_checks (by decide +kernel)
theorem marginK_1067 : BoxMarginAt BoxTrial.VBox1067.target (floorOfK 4000 1067 BoxTrial.VBox1067.target) :=
  boxMarginAt_mono marginAt_1067 (by decide +kernel)
open private BoxTrial.VBox1073.whole_ok BoxTrial.VBox1073.node_checks BoxTrial.VBox1073.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1073
/-- archive line 1073: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1073 : BoxMarginAt BoxTrial.VBox1073.target (39/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1073.whole_ok BoxTrial.VBox1073.node_checks (by decide +kernel)
theorem marginK_1073 : BoxMarginAt BoxTrial.VBox1073.target (floorOfK 4000 1073 BoxTrial.VBox1073.target) :=
  boxMarginAt_mono marginAt_1073 (by decide +kernel)
open private BoxTrial.VBox1081.whole_ok BoxTrial.VBox1081.node_checks BoxTrial.VBox1081.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1081
/-- archive line 1081: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1081 : BoxMarginAt BoxTrial.VBox1081.target (9/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1081.whole_ok BoxTrial.VBox1081.node_checks (by decide +kernel)
theorem marginK_1081 : BoxMarginAt BoxTrial.VBox1081.target (floorOfK 4000 1081 BoxTrial.VBox1081.target) :=
  boxMarginAt_mono marginAt_1081 (by decide +kernel)
open private BoxTrial.VBox1082.whole_ok BoxTrial.VBox1082.node_checks BoxTrial.VBox1082.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1082
/-- archive line 1082: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1082 : BoxMarginAt BoxTrial.VBox1082.target (9/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1082.whole_ok BoxTrial.VBox1082.node_checks (by decide +kernel)
theorem marginK_1082 : BoxMarginAt BoxTrial.VBox1082.target (floorOfK 4000 1082 BoxTrial.VBox1082.target) :=
  boxMarginAt_mono marginAt_1082 (by decide +kernel)
open private BoxTrial.VBox1084.whole_ok BoxTrial.VBox1084.node_checks BoxTrial.VBox1084.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1084
/-- archive line 1084: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1084 : BoxMarginAt BoxTrial.VBox1084.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1084.whole_ok BoxTrial.VBox1084.node_checks (by decide +kernel)
theorem marginK_1084 : BoxMarginAt BoxTrial.VBox1084.target (floorOfK 4000 1084 BoxTrial.VBox1084.target) :=
  boxMarginAt_mono marginAt_1084 (by decide +kernel)
open private BoxTrial.VBox1085.whole_ok BoxTrial.VBox1085.node_checks BoxTrial.VBox1085.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1085
/-- archive line 1085: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1085 : BoxMarginAt BoxTrial.VBox1085.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1085.whole_ok BoxTrial.VBox1085.node_checks (by decide +kernel)
theorem marginK_1085 : BoxMarginAt BoxTrial.VBox1085.target (floorOfK 4000 1085 BoxTrial.VBox1085.target) :=
  boxMarginAt_mono marginAt_1085 (by decide +kernel)
open private BoxTrial.VBox1097.whole_ok BoxTrial.VBox1097.node_checks BoxTrial.VBox1097.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1097
/-- archive line 1097: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1097 : BoxMarginAt BoxTrial.VBox1097.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1097.whole_ok BoxTrial.VBox1097.node_checks (by decide +kernel)
theorem marginK_1097 : BoxMarginAt BoxTrial.VBox1097.target (floorOfK 4000 1097 BoxTrial.VBox1097.target) :=
  boxMarginAt_mono marginAt_1097 (by decide +kernel)
open private BoxTrial.VBox1098.whole_ok BoxTrial.VBox1098.node_checks BoxTrial.VBox1098.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1098
/-- archive line 1098: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1098 : BoxMarginAt BoxTrial.VBox1098.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1098.whole_ok BoxTrial.VBox1098.node_checks (by decide +kernel)
theorem marginK_1098 : BoxMarginAt BoxTrial.VBox1098.target (floorOfK 4000 1098 BoxTrial.VBox1098.target) :=
  boxMarginAt_mono marginAt_1098 (by decide +kernel)
open private BoxTrial.VBox1100.whole_ok BoxTrial.VBox1100.node_checks BoxTrial.VBox1100.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1100
/-- archive line 1100: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1100 : BoxMarginAt BoxTrial.VBox1100.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1100.whole_ok BoxTrial.VBox1100.node_checks (by decide +kernel)
theorem marginK_1100 : BoxMarginAt BoxTrial.VBox1100.target (floorOfK 4000 1100 BoxTrial.VBox1100.target) :=
  boxMarginAt_mono marginAt_1100 (by decide +kernel)
open private BoxTrial.VBox1101.whole_ok BoxTrial.VBox1101.node_checks BoxTrial.VBox1101.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1101
/-- archive line 1101: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1101 : BoxMarginAt BoxTrial.VBox1101.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1101.whole_ok BoxTrial.VBox1101.node_checks (by decide +kernel)
theorem marginK_1101 : BoxMarginAt BoxTrial.VBox1101.target (floorOfK 4000 1101 BoxTrial.VBox1101.target) :=
  boxMarginAt_mono marginAt_1101 (by decide +kernel)
open private BoxTrial.VBox1105.whole_ok BoxTrial.VBox1105.node_checks BoxTrial.VBox1105.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1105
/-- archive line 1105: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1105 : BoxMarginAt BoxTrial.VBox1105.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1105.whole_ok BoxTrial.VBox1105.node_checks (by decide +kernel)
theorem marginK_1105 : BoxMarginAt BoxTrial.VBox1105.target (floorOfK 4000 1105 BoxTrial.VBox1105.target) :=
  boxMarginAt_mono marginAt_1105 (by decide +kernel)
open private BoxTrial.VBox1106.whole_ok BoxTrial.VBox1106.node_checks BoxTrial.VBox1106.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1106
/-- archive line 1106: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1106 : BoxMarginAt BoxTrial.VBox1106.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1106.whole_ok BoxTrial.VBox1106.node_checks (by decide +kernel)
theorem marginK_1106 : BoxMarginAt BoxTrial.VBox1106.target (floorOfK 4000 1106 BoxTrial.VBox1106.target) :=
  boxMarginAt_mono marginAt_1106 (by decide +kernel)
open private BoxTrial.VBox1108.whole_ok BoxTrial.VBox1108.node_checks BoxTrial.VBox1108.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1108
/-- archive line 1108: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1108 : BoxMarginAt BoxTrial.VBox1108.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1108.whole_ok BoxTrial.VBox1108.node_checks (by decide +kernel)
theorem marginK_1108 : BoxMarginAt BoxTrial.VBox1108.target (floorOfK 4000 1108 BoxTrial.VBox1108.target) :=
  boxMarginAt_mono marginAt_1108 (by decide +kernel)
open private BoxTrial.VBox1109.whole_ok BoxTrial.VBox1109.node_checks BoxTrial.VBox1109.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1109
/-- archive line 1109: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1109 : BoxMarginAt BoxTrial.VBox1109.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1109.whole_ok BoxTrial.VBox1109.node_checks (by decide +kernel)
theorem marginK_1109 : BoxMarginAt BoxTrial.VBox1109.target (floorOfK 4000 1109 BoxTrial.VBox1109.target) :=
  boxMarginAt_mono marginAt_1109 (by decide +kernel)
open private BoxTrial.VBox1112.whole_ok BoxTrial.VBox1112.node_checks BoxTrial.VBox1112.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1112
/-- archive line 1112: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1112 : BoxMarginAt BoxTrial.VBox1112.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1112.whole_ok BoxTrial.VBox1112.node_checks (by decide +kernel)
theorem marginK_1112 : BoxMarginAt BoxTrial.VBox1112.target (floorOfK 4000 1112 BoxTrial.VBox1112.target) :=
  boxMarginAt_mono marginAt_1112 (by decide +kernel)
open private BoxTrial.VBox1113.whole_ok BoxTrial.VBox1113.node_checks BoxTrial.VBox1113.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1113
/-- archive line 1113: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1113 : BoxMarginAt BoxTrial.VBox1113.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1113.whole_ok BoxTrial.VBox1113.node_checks (by decide +kernel)
theorem marginK_1113 : BoxMarginAt BoxTrial.VBox1113.target (floorOfK 4000 1113 BoxTrial.VBox1113.target) :=
  boxMarginAt_mono marginAt_1113 (by decide +kernel)
open private BoxTrial.VBox1115.whole_ok BoxTrial.VBox1115.node_checks BoxTrial.VBox1115.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1115
/-- archive line 1115: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1115 : BoxMarginAt BoxTrial.VBox1115.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox1115.whole_ok BoxTrial.VBox1115.node_checks (by decide +kernel)
theorem marginK_1115 : BoxMarginAt BoxTrial.VBox1115.target (floorOfK 4000 1115 BoxTrial.VBox1115.target) :=
  boxMarginAt_mono marginAt_1115 (by decide +kernel)
open private BoxTrial.VBox1116.whole_ok BoxTrial.VBox1116.node_checks BoxTrial.VBox1116.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1116
/-- archive line 1116: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1116 : BoxMarginAt BoxTrial.VBox1116.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1116.whole_ok BoxTrial.VBox1116.node_checks (by decide +kernel)
theorem marginK_1116 : BoxMarginAt BoxTrial.VBox1116.target (floorOfK 4000 1116 BoxTrial.VBox1116.target) :=
  boxMarginAt_mono marginAt_1116 (by decide +kernel)
open private BoxTrial.VBox1121.whole_ok BoxTrial.VBox1121.node_checks BoxTrial.VBox1121.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1121
/-- archive line 1121: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1121 : BoxMarginAt BoxTrial.VBox1121.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1121.whole_ok BoxTrial.VBox1121.node_checks (by decide +kernel)
theorem marginK_1121 : BoxMarginAt BoxTrial.VBox1121.target (floorOfK 4000 1121 BoxTrial.VBox1121.target) :=
  boxMarginAt_mono marginAt_1121 (by decide +kernel)
open private BoxTrial.VBox1122.whole_ok BoxTrial.VBox1122.node_checks BoxTrial.VBox1122.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1122
/-- archive line 1122: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1122 : BoxMarginAt BoxTrial.VBox1122.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1122.whole_ok BoxTrial.VBox1122.node_checks (by decide +kernel)
theorem marginK_1122 : BoxMarginAt BoxTrial.VBox1122.target (floorOfK 4000 1122 BoxTrial.VBox1122.target) :=
  boxMarginAt_mono marginAt_1122 (by decide +kernel)
open private BoxTrial.VBox1124.whole_ok BoxTrial.VBox1124.node_checks BoxTrial.VBox1124.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1124
/-- archive line 1124: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1124 : BoxMarginAt BoxTrial.VBox1124.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1124.whole_ok BoxTrial.VBox1124.node_checks (by decide +kernel)
theorem marginK_1124 : BoxMarginAt BoxTrial.VBox1124.target (floorOfK 4000 1124 BoxTrial.VBox1124.target) :=
  boxMarginAt_mono marginAt_1124 (by decide +kernel)
open private BoxTrial.VBox1125.whole_ok BoxTrial.VBox1125.node_checks BoxTrial.VBox1125.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1125
/-- archive line 1125: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1125 : BoxMarginAt BoxTrial.VBox1125.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1125.whole_ok BoxTrial.VBox1125.node_checks (by decide +kernel)
theorem marginK_1125 : BoxMarginAt BoxTrial.VBox1125.target (floorOfK 4000 1125 BoxTrial.VBox1125.target) :=
  boxMarginAt_mono marginAt_1125 (by decide +kernel)
open private BoxTrial.VBox1128.whole_ok BoxTrial.VBox1128.node_checks BoxTrial.VBox1128.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1128
/-- archive line 1128: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1128 : BoxMarginAt BoxTrial.VBox1128.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1128.whole_ok BoxTrial.VBox1128.node_checks (by decide +kernel)
theorem marginK_1128 : BoxMarginAt BoxTrial.VBox1128.target (floorOfK 4000 1128 BoxTrial.VBox1128.target) :=
  boxMarginAt_mono marginAt_1128 (by decide +kernel)
open private BoxTrial.VBox1129.whole_ok BoxTrial.VBox1129.node_checks BoxTrial.VBox1129.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1129
/-- archive line 1129: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1129 : BoxMarginAt BoxTrial.VBox1129.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1129.whole_ok BoxTrial.VBox1129.node_checks (by decide +kernel)
theorem marginK_1129 : BoxMarginAt BoxTrial.VBox1129.target (floorOfK 4000 1129 BoxTrial.VBox1129.target) :=
  boxMarginAt_mono marginAt_1129 (by decide +kernel)
open private BoxTrial.VBox1131.whole_ok BoxTrial.VBox1131.node_checks BoxTrial.VBox1131.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1131
/-- archive line 1131: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1131 : BoxMarginAt BoxTrial.VBox1131.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1131.whole_ok BoxTrial.VBox1131.node_checks (by decide +kernel)
theorem marginK_1131 : BoxMarginAt BoxTrial.VBox1131.target (floorOfK 4000 1131 BoxTrial.VBox1131.target) :=
  boxMarginAt_mono marginAt_1131 (by decide +kernel)
open private BoxTrial.VBox1132.whole_ok BoxTrial.VBox1132.node_checks BoxTrial.VBox1132.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1132
/-- archive line 1132: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1132 : BoxMarginAt BoxTrial.VBox1132.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox1132.whole_ok BoxTrial.VBox1132.node_checks (by decide +kernel)
theorem marginK_1132 : BoxMarginAt BoxTrial.VBox1132.target (floorOfK 4000 1132 BoxTrial.VBox1132.target) :=
  boxMarginAt_mono marginAt_1132 (by decide +kernel)
open private BoxTrial.VBox1136.whole_ok BoxTrial.VBox1136.node_checks BoxTrial.VBox1136.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1136
/-- archive line 1136: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1136 : BoxMarginAt BoxTrial.VBox1136.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1136.whole_ok BoxTrial.VBox1136.node_checks (by decide +kernel)
theorem marginK_1136 : BoxMarginAt BoxTrial.VBox1136.target (floorOfK 4000 1136 BoxTrial.VBox1136.target) :=
  boxMarginAt_mono marginAt_1136 (by decide +kernel)
open private BoxTrial.VBox1137.whole_ok BoxTrial.VBox1137.node_checks BoxTrial.VBox1137.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1137
/-- archive line 1137: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1137 : BoxMarginAt BoxTrial.VBox1137.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1137.whole_ok BoxTrial.VBox1137.node_checks (by decide +kernel)
theorem marginK_1137 : BoxMarginAt BoxTrial.VBox1137.target (floorOfK 4000 1137 BoxTrial.VBox1137.target) :=
  boxMarginAt_mono marginAt_1137 (by decide +kernel)
open private BoxTrial.VBox1139.whole_ok BoxTrial.VBox1139.node_checks BoxTrial.VBox1139.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1139
/-- archive line 1139: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1139 : BoxMarginAt BoxTrial.VBox1139.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1139.whole_ok BoxTrial.VBox1139.node_checks (by decide +kernel)
theorem marginK_1139 : BoxMarginAt BoxTrial.VBox1139.target (floorOfK 4000 1139 BoxTrial.VBox1139.target) :=
  boxMarginAt_mono marginAt_1139 (by decide +kernel)
end BoxTrial.VAt_c007
