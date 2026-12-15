import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12082
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12083
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12087
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12088
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12090
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12091
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12097
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12098
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12100
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12101
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12104
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12105
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12107
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12112
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12113
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12115
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12125
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12126
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12128
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12129
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12132
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12133
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12135
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12136
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12140
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12141
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12143
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12145
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12146
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12149
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12150
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12152
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12154
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12155
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12160
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12161
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12163
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12164
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12167
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12168
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12170
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12171
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12175
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12178
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12179
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12181
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12182
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12185
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12186
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12189
namespace BoxTrial.VAt_c082
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox12082.whole_ok BoxTrial.VBox12082.node_checks BoxTrial.VBox12082.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12082
/-- archive line 12082: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12082 : BoxMarginAt BoxTrial.VBox12082.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12082.whole_ok BoxTrial.VBox12082.node_checks (by decide +kernel)
theorem marginK_12082 : BoxMarginAt BoxTrial.VBox12082.target (floorOfK 4000 12082 BoxTrial.VBox12082.target) :=
  boxMarginAt_mono marginAt_12082 (by decide +kernel)
open private BoxTrial.VBox12083.whole_ok BoxTrial.VBox12083.node_checks BoxTrial.VBox12083.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12083
/-- archive line 12083: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12083 : BoxMarginAt BoxTrial.VBox12083.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12083.whole_ok BoxTrial.VBox12083.node_checks (by decide +kernel)
theorem marginK_12083 : BoxMarginAt BoxTrial.VBox12083.target (floorOfK 4000 12083 BoxTrial.VBox12083.target) :=
  boxMarginAt_mono marginAt_12083 (by decide +kernel)
open private BoxTrial.VBox12087.whole_ok BoxTrial.VBox12087.node_checks BoxTrial.VBox12087.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12087
/-- archive line 12087: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12087 : BoxMarginAt BoxTrial.VBox12087.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12087.whole_ok BoxTrial.VBox12087.node_checks (by decide +kernel)
theorem marginK_12087 : BoxMarginAt BoxTrial.VBox12087.target (floorOfK 4000 12087 BoxTrial.VBox12087.target) :=
  boxMarginAt_mono marginAt_12087 (by decide +kernel)
open private BoxTrial.VBox12088.whole_ok BoxTrial.VBox12088.node_checks BoxTrial.VBox12088.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12088
/-- archive line 12088: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12088 : BoxMarginAt BoxTrial.VBox12088.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12088.whole_ok BoxTrial.VBox12088.node_checks (by decide +kernel)
theorem marginK_12088 : BoxMarginAt BoxTrial.VBox12088.target (floorOfK 4000 12088 BoxTrial.VBox12088.target) :=
  boxMarginAt_mono marginAt_12088 (by decide +kernel)
open private BoxTrial.VBox12090.whole_ok BoxTrial.VBox12090.node_checks BoxTrial.VBox12090.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12090
/-- archive line 12090: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12090 : BoxMarginAt BoxTrial.VBox12090.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12090.whole_ok BoxTrial.VBox12090.node_checks (by decide +kernel)
theorem marginK_12090 : BoxMarginAt BoxTrial.VBox12090.target (floorOfK 4000 12090 BoxTrial.VBox12090.target) :=
  boxMarginAt_mono marginAt_12090 (by decide +kernel)
open private BoxTrial.VBox12091.whole_ok BoxTrial.VBox12091.node_checks BoxTrial.VBox12091.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12091
/-- archive line 12091: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12091 : BoxMarginAt BoxTrial.VBox12091.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12091.whole_ok BoxTrial.VBox12091.node_checks (by decide +kernel)
theorem marginK_12091 : BoxMarginAt BoxTrial.VBox12091.target (floorOfK 4000 12091 BoxTrial.VBox12091.target) :=
  boxMarginAt_mono marginAt_12091 (by decide +kernel)
open private BoxTrial.VBox12097.whole_ok BoxTrial.VBox12097.node_checks BoxTrial.VBox12097.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12097
/-- archive line 12097: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12097 : BoxMarginAt BoxTrial.VBox12097.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12097.whole_ok BoxTrial.VBox12097.node_checks (by decide +kernel)
theorem marginK_12097 : BoxMarginAt BoxTrial.VBox12097.target (floorOfK 4000 12097 BoxTrial.VBox12097.target) :=
  boxMarginAt_mono marginAt_12097 (by decide +kernel)
open private BoxTrial.VBox12098.whole_ok BoxTrial.VBox12098.node_checks BoxTrial.VBox12098.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12098
/-- archive line 12098: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12098 : BoxMarginAt BoxTrial.VBox12098.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12098.whole_ok BoxTrial.VBox12098.node_checks (by decide +kernel)
theorem marginK_12098 : BoxMarginAt BoxTrial.VBox12098.target (floorOfK 4000 12098 BoxTrial.VBox12098.target) :=
  boxMarginAt_mono marginAt_12098 (by decide +kernel)
open private BoxTrial.VBox12100.whole_ok BoxTrial.VBox12100.node_checks BoxTrial.VBox12100.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12100
/-- archive line 12100: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12100 : BoxMarginAt BoxTrial.VBox12100.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12100.whole_ok BoxTrial.VBox12100.node_checks (by decide +kernel)
theorem marginK_12100 : BoxMarginAt BoxTrial.VBox12100.target (floorOfK 4000 12100 BoxTrial.VBox12100.target) :=
  boxMarginAt_mono marginAt_12100 (by decide +kernel)
open private BoxTrial.VBox12101.whole_ok BoxTrial.VBox12101.node_checks BoxTrial.VBox12101.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12101
/-- archive line 12101: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12101 : BoxMarginAt BoxTrial.VBox12101.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12101.whole_ok BoxTrial.VBox12101.node_checks (by decide +kernel)
theorem marginK_12101 : BoxMarginAt BoxTrial.VBox12101.target (floorOfK 4000 12101 BoxTrial.VBox12101.target) :=
  boxMarginAt_mono marginAt_12101 (by decide +kernel)
open private BoxTrial.VBox12104.whole_ok BoxTrial.VBox12104.node_checks BoxTrial.VBox12104.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12104
/-- archive line 12104: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12104 : BoxMarginAt BoxTrial.VBox12104.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12104.whole_ok BoxTrial.VBox12104.node_checks (by decide +kernel)
theorem marginK_12104 : BoxMarginAt BoxTrial.VBox12104.target (floorOfK 4000 12104 BoxTrial.VBox12104.target) :=
  boxMarginAt_mono marginAt_12104 (by decide +kernel)
open private BoxTrial.VBox12105.whole_ok BoxTrial.VBox12105.node_checks BoxTrial.VBox12105.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12105
/-- archive line 12105: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12105 : BoxMarginAt BoxTrial.VBox12105.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12105.whole_ok BoxTrial.VBox12105.node_checks (by decide +kernel)
theorem marginK_12105 : BoxMarginAt BoxTrial.VBox12105.target (floorOfK 4000 12105 BoxTrial.VBox12105.target) :=
  boxMarginAt_mono marginAt_12105 (by decide +kernel)
open private BoxTrial.VBox12107.whole_ok BoxTrial.VBox12107.node_checks BoxTrial.VBox12107.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12107
/-- archive line 12107: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12107 : BoxMarginAt BoxTrial.VBox12107.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12107.whole_ok BoxTrial.VBox12107.node_checks (by decide +kernel)
theorem marginK_12107 : BoxMarginAt BoxTrial.VBox12107.target (floorOfK 4000 12107 BoxTrial.VBox12107.target) :=
  boxMarginAt_mono marginAt_12107 (by decide +kernel)
open private BoxTrial.VBox12112.whole_ok BoxTrial.VBox12112.node_checks BoxTrial.VBox12112.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12112
/-- archive line 12112: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12112 : BoxMarginAt BoxTrial.VBox12112.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12112.whole_ok BoxTrial.VBox12112.node_checks (by decide +kernel)
theorem marginK_12112 : BoxMarginAt BoxTrial.VBox12112.target (floorOfK 4000 12112 BoxTrial.VBox12112.target) :=
  boxMarginAt_mono marginAt_12112 (by decide +kernel)
open private BoxTrial.VBox12113.whole_ok BoxTrial.VBox12113.node_checks BoxTrial.VBox12113.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12113
/-- archive line 12113: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12113 : BoxMarginAt BoxTrial.VBox12113.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12113.whole_ok BoxTrial.VBox12113.node_checks (by decide +kernel)
theorem marginK_12113 : BoxMarginAt BoxTrial.VBox12113.target (floorOfK 4000 12113 BoxTrial.VBox12113.target) :=
  boxMarginAt_mono marginAt_12113 (by decide +kernel)
open private BoxTrial.VBox12115.whole_ok BoxTrial.VBox12115.node_checks BoxTrial.VBox12115.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12115
/-- archive line 12115: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12115 : BoxMarginAt BoxTrial.VBox12115.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12115.whole_ok BoxTrial.VBox12115.node_checks (by decide +kernel)
theorem marginK_12115 : BoxMarginAt BoxTrial.VBox12115.target (floorOfK 4000 12115 BoxTrial.VBox12115.target) :=
  boxMarginAt_mono marginAt_12115 (by decide +kernel)
open private BoxTrial.VBox12125.whole_ok BoxTrial.VBox12125.node_checks BoxTrial.VBox12125.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12125
/-- archive line 12125: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12125 : BoxMarginAt BoxTrial.VBox12125.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12125.whole_ok BoxTrial.VBox12125.node_checks (by decide +kernel)
theorem marginK_12125 : BoxMarginAt BoxTrial.VBox12125.target (floorOfK 4000 12125 BoxTrial.VBox12125.target) :=
  boxMarginAt_mono marginAt_12125 (by decide +kernel)
open private BoxTrial.VBox12126.whole_ok BoxTrial.VBox12126.node_checks BoxTrial.VBox12126.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12126
/-- archive line 12126: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12126 : BoxMarginAt BoxTrial.VBox12126.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12126.whole_ok BoxTrial.VBox12126.node_checks (by decide +kernel)
theorem marginK_12126 : BoxMarginAt BoxTrial.VBox12126.target (floorOfK 4000 12126 BoxTrial.VBox12126.target) :=
  boxMarginAt_mono marginAt_12126 (by decide +kernel)
open private BoxTrial.VBox12128.whole_ok BoxTrial.VBox12128.node_checks BoxTrial.VBox12128.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12128
/-- archive line 12128: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12128 : BoxMarginAt BoxTrial.VBox12128.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12128.whole_ok BoxTrial.VBox12128.node_checks (by decide +kernel)
theorem marginK_12128 : BoxMarginAt BoxTrial.VBox12128.target (floorOfK 4000 12128 BoxTrial.VBox12128.target) :=
  boxMarginAt_mono marginAt_12128 (by decide +kernel)
open private BoxTrial.VBox12129.whole_ok BoxTrial.VBox12129.node_checks BoxTrial.VBox12129.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12129
/-- archive line 12129: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12129 : BoxMarginAt BoxTrial.VBox12129.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12129.whole_ok BoxTrial.VBox12129.node_checks (by decide +kernel)
theorem marginK_12129 : BoxMarginAt BoxTrial.VBox12129.target (floorOfK 4000 12129 BoxTrial.VBox12129.target) :=
  boxMarginAt_mono marginAt_12129 (by decide +kernel)
open private BoxTrial.VBox12132.whole_ok BoxTrial.VBox12132.node_checks BoxTrial.VBox12132.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12132
/-- archive line 12132: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12132 : BoxMarginAt BoxTrial.VBox12132.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12132.whole_ok BoxTrial.VBox12132.node_checks (by decide +kernel)
theorem marginK_12132 : BoxMarginAt BoxTrial.VBox12132.target (floorOfK 4000 12132 BoxTrial.VBox12132.target) :=
  boxMarginAt_mono marginAt_12132 (by decide +kernel)
open private BoxTrial.VBox12133.whole_ok BoxTrial.VBox12133.node_checks BoxTrial.VBox12133.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12133
/-- archive line 12133: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12133 : BoxMarginAt BoxTrial.VBox12133.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12133.whole_ok BoxTrial.VBox12133.node_checks (by decide +kernel)
theorem marginK_12133 : BoxMarginAt BoxTrial.VBox12133.target (floorOfK 4000 12133 BoxTrial.VBox12133.target) :=
  boxMarginAt_mono marginAt_12133 (by decide +kernel)
open private BoxTrial.VBox12135.whole_ok BoxTrial.VBox12135.node_checks BoxTrial.VBox12135.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12135
/-- archive line 12135: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12135 : BoxMarginAt BoxTrial.VBox12135.target (43/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12135.whole_ok BoxTrial.VBox12135.node_checks (by decide +kernel)
theorem marginK_12135 : BoxMarginAt BoxTrial.VBox12135.target (floorOfK 4000 12135 BoxTrial.VBox12135.target) :=
  boxMarginAt_mono marginAt_12135 (by decide +kernel)
open private BoxTrial.VBox12136.whole_ok BoxTrial.VBox12136.node_checks BoxTrial.VBox12136.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12136
/-- archive line 12136: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12136 : BoxMarginAt BoxTrial.VBox12136.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12136.whole_ok BoxTrial.VBox12136.node_checks (by decide +kernel)
theorem marginK_12136 : BoxMarginAt BoxTrial.VBox12136.target (floorOfK 4000 12136 BoxTrial.VBox12136.target) :=
  boxMarginAt_mono marginAt_12136 (by decide +kernel)
open private BoxTrial.VBox12140.whole_ok BoxTrial.VBox12140.node_checks BoxTrial.VBox12140.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12140
/-- archive line 12140: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12140 : BoxMarginAt BoxTrial.VBox12140.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12140.whole_ok BoxTrial.VBox12140.node_checks (by decide +kernel)
theorem marginK_12140 : BoxMarginAt BoxTrial.VBox12140.target (floorOfK 4000 12140 BoxTrial.VBox12140.target) :=
  boxMarginAt_mono marginAt_12140 (by decide +kernel)
open private BoxTrial.VBox12141.whole_ok BoxTrial.VBox12141.node_checks BoxTrial.VBox12141.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12141
/-- archive line 12141: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12141 : BoxMarginAt BoxTrial.VBox12141.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12141.whole_ok BoxTrial.VBox12141.node_checks (by decide +kernel)
theorem marginK_12141 : BoxMarginAt BoxTrial.VBox12141.target (floorOfK 4000 12141 BoxTrial.VBox12141.target) :=
  boxMarginAt_mono marginAt_12141 (by decide +kernel)
open private BoxTrial.VBox12143.whole_ok BoxTrial.VBox12143.node_checks BoxTrial.VBox12143.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12143
/-- archive line 12143: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12143 : BoxMarginAt BoxTrial.VBox12143.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12143.whole_ok BoxTrial.VBox12143.node_checks (by decide +kernel)
theorem marginK_12143 : BoxMarginAt BoxTrial.VBox12143.target (floorOfK 4000 12143 BoxTrial.VBox12143.target) :=
  boxMarginAt_mono marginAt_12143 (by decide +kernel)
open private BoxTrial.VBox12145.whole_ok BoxTrial.VBox12145.node_checks BoxTrial.VBox12145.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12145
/-- archive line 12145: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12145 : BoxMarginAt BoxTrial.VBox12145.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12145.whole_ok BoxTrial.VBox12145.node_checks (by decide +kernel)
theorem marginK_12145 : BoxMarginAt BoxTrial.VBox12145.target (floorOfK 4000 12145 BoxTrial.VBox12145.target) :=
  boxMarginAt_mono marginAt_12145 (by decide +kernel)
open private BoxTrial.VBox12146.whole_ok BoxTrial.VBox12146.node_checks BoxTrial.VBox12146.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12146
/-- archive line 12146: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12146 : BoxMarginAt BoxTrial.VBox12146.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12146.whole_ok BoxTrial.VBox12146.node_checks (by decide +kernel)
theorem marginK_12146 : BoxMarginAt BoxTrial.VBox12146.target (floorOfK 4000 12146 BoxTrial.VBox12146.target) :=
  boxMarginAt_mono marginAt_12146 (by decide +kernel)
open private BoxTrial.VBox12149.whole_ok BoxTrial.VBox12149.node_checks BoxTrial.VBox12149.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12149
/-- archive line 12149: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12149 : BoxMarginAt BoxTrial.VBox12149.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12149.whole_ok BoxTrial.VBox12149.node_checks (by decide +kernel)
theorem marginK_12149 : BoxMarginAt BoxTrial.VBox12149.target (floorOfK 4000 12149 BoxTrial.VBox12149.target) :=
  boxMarginAt_mono marginAt_12149 (by decide +kernel)
open private BoxTrial.VBox12150.whole_ok BoxTrial.VBox12150.node_checks BoxTrial.VBox12150.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12150
/-- archive line 12150: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12150 : BoxMarginAt BoxTrial.VBox12150.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12150.whole_ok BoxTrial.VBox12150.node_checks (by decide +kernel)
theorem marginK_12150 : BoxMarginAt BoxTrial.VBox12150.target (floorOfK 4000 12150 BoxTrial.VBox12150.target) :=
  boxMarginAt_mono marginAt_12150 (by decide +kernel)
open private BoxTrial.VBox12152.whole_ok BoxTrial.VBox12152.node_checks BoxTrial.VBox12152.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12152
/-- archive line 12152: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12152 : BoxMarginAt BoxTrial.VBox12152.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12152.whole_ok BoxTrial.VBox12152.node_checks (by decide +kernel)
theorem marginK_12152 : BoxMarginAt BoxTrial.VBox12152.target (floorOfK 4000 12152 BoxTrial.VBox12152.target) :=
  boxMarginAt_mono marginAt_12152 (by decide +kernel)
open private BoxTrial.VBox12154.whole_ok BoxTrial.VBox12154.node_checks BoxTrial.VBox12154.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12154
/-- archive line 12154: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12154 : BoxMarginAt BoxTrial.VBox12154.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12154.whole_ok BoxTrial.VBox12154.node_checks (by decide +kernel)
theorem marginK_12154 : BoxMarginAt BoxTrial.VBox12154.target (floorOfK 4000 12154 BoxTrial.VBox12154.target) :=
  boxMarginAt_mono marginAt_12154 (by decide +kernel)
open private BoxTrial.VBox12155.whole_ok BoxTrial.VBox12155.node_checks BoxTrial.VBox12155.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12155
/-- archive line 12155: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12155 : BoxMarginAt BoxTrial.VBox12155.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12155.whole_ok BoxTrial.VBox12155.node_checks (by decide +kernel)
theorem marginK_12155 : BoxMarginAt BoxTrial.VBox12155.target (floorOfK 4000 12155 BoxTrial.VBox12155.target) :=
  boxMarginAt_mono marginAt_12155 (by decide +kernel)
open private BoxTrial.VBox12160.whole_ok BoxTrial.VBox12160.node_checks BoxTrial.VBox12160.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12160
/-- archive line 12160: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12160 : BoxMarginAt BoxTrial.VBox12160.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12160.whole_ok BoxTrial.VBox12160.node_checks (by decide +kernel)
theorem marginK_12160 : BoxMarginAt BoxTrial.VBox12160.target (floorOfK 4000 12160 BoxTrial.VBox12160.target) :=
  boxMarginAt_mono marginAt_12160 (by decide +kernel)
open private BoxTrial.VBox12161.whole_ok BoxTrial.VBox12161.node_checks BoxTrial.VBox12161.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12161
/-- archive line 12161: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12161 : BoxMarginAt BoxTrial.VBox12161.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12161.whole_ok BoxTrial.VBox12161.node_checks (by decide +kernel)
theorem marginK_12161 : BoxMarginAt BoxTrial.VBox12161.target (floorOfK 4000 12161 BoxTrial.VBox12161.target) :=
  boxMarginAt_mono marginAt_12161 (by decide +kernel)
open private BoxTrial.VBox12163.whole_ok BoxTrial.VBox12163.node_checks BoxTrial.VBox12163.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12163
/-- archive line 12163: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12163 : BoxMarginAt BoxTrial.VBox12163.target (89/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12163.whole_ok BoxTrial.VBox12163.node_checks (by decide +kernel)
theorem marginK_12163 : BoxMarginAt BoxTrial.VBox12163.target (floorOfK 4000 12163 BoxTrial.VBox12163.target) :=
  boxMarginAt_mono marginAt_12163 (by decide +kernel)
open private BoxTrial.VBox12164.whole_ok BoxTrial.VBox12164.node_checks BoxTrial.VBox12164.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12164
/-- archive line 12164: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12164 : BoxMarginAt BoxTrial.VBox12164.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12164.whole_ok BoxTrial.VBox12164.node_checks (by decide +kernel)
theorem marginK_12164 : BoxMarginAt BoxTrial.VBox12164.target (floorOfK 4000 12164 BoxTrial.VBox12164.target) :=
  boxMarginAt_mono marginAt_12164 (by decide +kernel)
open private BoxTrial.VBox12167.whole_ok BoxTrial.VBox12167.node_checks BoxTrial.VBox12167.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12167
/-- archive line 12167: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12167 : BoxMarginAt BoxTrial.VBox12167.target (89/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12167.whole_ok BoxTrial.VBox12167.node_checks (by decide +kernel)
theorem marginK_12167 : BoxMarginAt BoxTrial.VBox12167.target (floorOfK 4000 12167 BoxTrial.VBox12167.target) :=
  boxMarginAt_mono marginAt_12167 (by decide +kernel)
open private BoxTrial.VBox12168.whole_ok BoxTrial.VBox12168.node_checks BoxTrial.VBox12168.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12168
/-- archive line 12168: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12168 : BoxMarginAt BoxTrial.VBox12168.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12168.whole_ok BoxTrial.VBox12168.node_checks (by decide +kernel)
theorem marginK_12168 : BoxMarginAt BoxTrial.VBox12168.target (floorOfK 4000 12168 BoxTrial.VBox12168.target) :=
  boxMarginAt_mono marginAt_12168 (by decide +kernel)
open private BoxTrial.VBox12170.whole_ok BoxTrial.VBox12170.node_checks BoxTrial.VBox12170.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12170
/-- archive line 12170: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12170 : BoxMarginAt BoxTrial.VBox12170.target (23/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12170.whole_ok BoxTrial.VBox12170.node_checks (by decide +kernel)
theorem marginK_12170 : BoxMarginAt BoxTrial.VBox12170.target (floorOfK 4000 12170 BoxTrial.VBox12170.target) :=
  boxMarginAt_mono marginAt_12170 (by decide +kernel)
open private BoxTrial.VBox12171.whole_ok BoxTrial.VBox12171.node_checks BoxTrial.VBox12171.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12171
/-- archive line 12171: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12171 : BoxMarginAt BoxTrial.VBox12171.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12171.whole_ok BoxTrial.VBox12171.node_checks (by decide +kernel)
theorem marginK_12171 : BoxMarginAt BoxTrial.VBox12171.target (floorOfK 4000 12171 BoxTrial.VBox12171.target) :=
  boxMarginAt_mono marginAt_12171 (by decide +kernel)
open private BoxTrial.VBox12175.whole_ok BoxTrial.VBox12175.node_checks BoxTrial.VBox12175.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12175
/-- archive line 12175: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12175 : BoxMarginAt BoxTrial.VBox12175.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12175.whole_ok BoxTrial.VBox12175.node_checks (by decide +kernel)
theorem marginK_12175 : BoxMarginAt BoxTrial.VBox12175.target (floorOfK 4000 12175 BoxTrial.VBox12175.target) :=
  boxMarginAt_mono marginAt_12175 (by decide +kernel)
open private BoxTrial.VBox12178.whole_ok BoxTrial.VBox12178.node_checks BoxTrial.VBox12178.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12178
/-- archive line 12178: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12178 : BoxMarginAt BoxTrial.VBox12178.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12178.whole_ok BoxTrial.VBox12178.node_checks (by decide +kernel)
theorem marginK_12178 : BoxMarginAt BoxTrial.VBox12178.target (floorOfK 4000 12178 BoxTrial.VBox12178.target) :=
  boxMarginAt_mono marginAt_12178 (by decide +kernel)
open private BoxTrial.VBox12179.whole_ok BoxTrial.VBox12179.node_checks BoxTrial.VBox12179.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12179
/-- archive line 12179: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12179 : BoxMarginAt BoxTrial.VBox12179.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12179.whole_ok BoxTrial.VBox12179.node_checks (by decide +kernel)
theorem marginK_12179 : BoxMarginAt BoxTrial.VBox12179.target (floorOfK 4000 12179 BoxTrial.VBox12179.target) :=
  boxMarginAt_mono marginAt_12179 (by decide +kernel)
open private BoxTrial.VBox12181.whole_ok BoxTrial.VBox12181.node_checks BoxTrial.VBox12181.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12181
/-- archive line 12181: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12181 : BoxMarginAt BoxTrial.VBox12181.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12181.whole_ok BoxTrial.VBox12181.node_checks (by decide +kernel)
theorem marginK_12181 : BoxMarginAt BoxTrial.VBox12181.target (floorOfK 4000 12181 BoxTrial.VBox12181.target) :=
  boxMarginAt_mono marginAt_12181 (by decide +kernel)
open private BoxTrial.VBox12182.whole_ok BoxTrial.VBox12182.node_checks BoxTrial.VBox12182.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12182
/-- archive line 12182: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12182 : BoxMarginAt BoxTrial.VBox12182.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12182.whole_ok BoxTrial.VBox12182.node_checks (by decide +kernel)
theorem marginK_12182 : BoxMarginAt BoxTrial.VBox12182.target (floorOfK 4000 12182 BoxTrial.VBox12182.target) :=
  boxMarginAt_mono marginAt_12182 (by decide +kernel)
open private BoxTrial.VBox12185.whole_ok BoxTrial.VBox12185.node_checks BoxTrial.VBox12185.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12185
/-- archive line 12185: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12185 : BoxMarginAt BoxTrial.VBox12185.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12185.whole_ok BoxTrial.VBox12185.node_checks (by decide +kernel)
theorem marginK_12185 : BoxMarginAt BoxTrial.VBox12185.target (floorOfK 4000 12185 BoxTrial.VBox12185.target) :=
  boxMarginAt_mono marginAt_12185 (by decide +kernel)
open private BoxTrial.VBox12186.whole_ok BoxTrial.VBox12186.node_checks BoxTrial.VBox12186.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12186
/-- archive line 12186: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12186 : BoxMarginAt BoxTrial.VBox12186.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12186.whole_ok BoxTrial.VBox12186.node_checks (by decide +kernel)
theorem marginK_12186 : BoxMarginAt BoxTrial.VBox12186.target (floorOfK 4000 12186 BoxTrial.VBox12186.target) :=
  boxMarginAt_mono marginAt_12186 (by decide +kernel)
open private BoxTrial.VBox12189.whole_ok BoxTrial.VBox12189.node_checks BoxTrial.VBox12189.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12189
/-- archive line 12189: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12189 : BoxMarginAt BoxTrial.VBox12189.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12189.whole_ok BoxTrial.VBox12189.node_checks (by decide +kernel)
theorem marginK_12189 : BoxMarginAt BoxTrial.VBox12189.target (floorOfK 4000 12189 BoxTrial.VBox12189.target) :=
  boxMarginAt_mono marginAt_12189 (by decide +kernel)
end BoxTrial.VAt_c082
