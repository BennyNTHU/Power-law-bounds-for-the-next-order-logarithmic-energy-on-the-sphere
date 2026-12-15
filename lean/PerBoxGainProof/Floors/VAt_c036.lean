import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5069
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5071
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5072
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5075
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5076
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5078
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5079
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5084
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5085
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5087
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5088
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5092
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5093
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5095
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5096
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5099
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5100
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5102
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5103
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5107
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5108
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5110
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5112
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5113
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5117
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5118
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5120
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5121
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5124
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5125
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5127
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5128
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5134
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5136
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5137
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5140
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5141
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5143
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5144
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5148
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5149
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5151
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5152
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5156
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5157
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5159
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5160
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5163
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5164
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5166
namespace BoxTrial.VAt_c036
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox5069.whole_ok BoxTrial.VBox5069.node_checks BoxTrial.VBox5069.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5069
/-- archive line 5069: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5069 : BoxMarginAt BoxTrial.VBox5069.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5069.whole_ok BoxTrial.VBox5069.node_checks (by decide +kernel)
theorem marginK_5069 : BoxMarginAt BoxTrial.VBox5069.target (floorOfK 4000 5069 BoxTrial.VBox5069.target) :=
  boxMarginAt_mono marginAt_5069 (by decide +kernel)
open private BoxTrial.VBox5071.whole_ok BoxTrial.VBox5071.node_checks BoxTrial.VBox5071.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5071
/-- archive line 5071: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5071 : BoxMarginAt BoxTrial.VBox5071.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox5071.whole_ok BoxTrial.VBox5071.node_checks (by decide +kernel)
theorem marginK_5071 : BoxMarginAt BoxTrial.VBox5071.target (floorOfK 4000 5071 BoxTrial.VBox5071.target) :=
  boxMarginAt_mono marginAt_5071 (by decide +kernel)
open private BoxTrial.VBox5072.whole_ok BoxTrial.VBox5072.node_checks BoxTrial.VBox5072.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5072
/-- archive line 5072: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5072 : BoxMarginAt BoxTrial.VBox5072.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5072.whole_ok BoxTrial.VBox5072.node_checks (by decide +kernel)
theorem marginK_5072 : BoxMarginAt BoxTrial.VBox5072.target (floorOfK 4000 5072 BoxTrial.VBox5072.target) :=
  boxMarginAt_mono marginAt_5072 (by decide +kernel)
open private BoxTrial.VBox5075.whole_ok BoxTrial.VBox5075.node_checks BoxTrial.VBox5075.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5075
/-- archive line 5075: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5075 : BoxMarginAt BoxTrial.VBox5075.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5075.whole_ok BoxTrial.VBox5075.node_checks (by decide +kernel)
theorem marginK_5075 : BoxMarginAt BoxTrial.VBox5075.target (floorOfK 4000 5075 BoxTrial.VBox5075.target) :=
  boxMarginAt_mono marginAt_5075 (by decide +kernel)
open private BoxTrial.VBox5076.whole_ok BoxTrial.VBox5076.node_checks BoxTrial.VBox5076.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5076
/-- archive line 5076: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5076 : BoxMarginAt BoxTrial.VBox5076.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5076.whole_ok BoxTrial.VBox5076.node_checks (by decide +kernel)
theorem marginK_5076 : BoxMarginAt BoxTrial.VBox5076.target (floorOfK 4000 5076 BoxTrial.VBox5076.target) :=
  boxMarginAt_mono marginAt_5076 (by decide +kernel)
open private BoxTrial.VBox5078.whole_ok BoxTrial.VBox5078.node_checks BoxTrial.VBox5078.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5078
/-- archive line 5078: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5078 : BoxMarginAt BoxTrial.VBox5078.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5078.whole_ok BoxTrial.VBox5078.node_checks (by decide +kernel)
theorem marginK_5078 : BoxMarginAt BoxTrial.VBox5078.target (floorOfK 4000 5078 BoxTrial.VBox5078.target) :=
  boxMarginAt_mono marginAt_5078 (by decide +kernel)
open private BoxTrial.VBox5079.whole_ok BoxTrial.VBox5079.node_checks BoxTrial.VBox5079.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5079
/-- archive line 5079: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5079 : BoxMarginAt BoxTrial.VBox5079.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5079.whole_ok BoxTrial.VBox5079.node_checks (by decide +kernel)
theorem marginK_5079 : BoxMarginAt BoxTrial.VBox5079.target (floorOfK 4000 5079 BoxTrial.VBox5079.target) :=
  boxMarginAt_mono marginAt_5079 (by decide +kernel)
open private BoxTrial.VBox5084.whole_ok BoxTrial.VBox5084.node_checks BoxTrial.VBox5084.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5084
/-- archive line 5084: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5084 : BoxMarginAt BoxTrial.VBox5084.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5084.whole_ok BoxTrial.VBox5084.node_checks (by decide +kernel)
theorem marginK_5084 : BoxMarginAt BoxTrial.VBox5084.target (floorOfK 4000 5084 BoxTrial.VBox5084.target) :=
  boxMarginAt_mono marginAt_5084 (by decide +kernel)
open private BoxTrial.VBox5085.whole_ok BoxTrial.VBox5085.node_checks BoxTrial.VBox5085.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5085
/-- archive line 5085: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5085 : BoxMarginAt BoxTrial.VBox5085.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5085.whole_ok BoxTrial.VBox5085.node_checks (by decide +kernel)
theorem marginK_5085 : BoxMarginAt BoxTrial.VBox5085.target (floorOfK 4000 5085 BoxTrial.VBox5085.target) :=
  boxMarginAt_mono marginAt_5085 (by decide +kernel)
open private BoxTrial.VBox5087.whole_ok BoxTrial.VBox5087.node_checks BoxTrial.VBox5087.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5087
/-- archive line 5087: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5087 : BoxMarginAt BoxTrial.VBox5087.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5087.whole_ok BoxTrial.VBox5087.node_checks (by decide +kernel)
theorem marginK_5087 : BoxMarginAt BoxTrial.VBox5087.target (floorOfK 4000 5087 BoxTrial.VBox5087.target) :=
  boxMarginAt_mono marginAt_5087 (by decide +kernel)
open private BoxTrial.VBox5088.whole_ok BoxTrial.VBox5088.node_checks BoxTrial.VBox5088.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5088
/-- archive line 5088: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5088 : BoxMarginAt BoxTrial.VBox5088.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5088.whole_ok BoxTrial.VBox5088.node_checks (by decide +kernel)
theorem marginK_5088 : BoxMarginAt BoxTrial.VBox5088.target (floorOfK 4000 5088 BoxTrial.VBox5088.target) :=
  boxMarginAt_mono marginAt_5088 (by decide +kernel)
open private BoxTrial.VBox5092.whole_ok BoxTrial.VBox5092.node_checks BoxTrial.VBox5092.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5092
/-- archive line 5092: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5092 : BoxMarginAt BoxTrial.VBox5092.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5092.whole_ok BoxTrial.VBox5092.node_checks (by decide +kernel)
theorem marginK_5092 : BoxMarginAt BoxTrial.VBox5092.target (floorOfK 4000 5092 BoxTrial.VBox5092.target) :=
  boxMarginAt_mono marginAt_5092 (by decide +kernel)
open private BoxTrial.VBox5093.whole_ok BoxTrial.VBox5093.node_checks BoxTrial.VBox5093.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5093
/-- archive line 5093: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5093 : BoxMarginAt BoxTrial.VBox5093.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5093.whole_ok BoxTrial.VBox5093.node_checks (by decide +kernel)
theorem marginK_5093 : BoxMarginAt BoxTrial.VBox5093.target (floorOfK 4000 5093 BoxTrial.VBox5093.target) :=
  boxMarginAt_mono marginAt_5093 (by decide +kernel)
open private BoxTrial.VBox5095.whole_ok BoxTrial.VBox5095.node_checks BoxTrial.VBox5095.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5095
/-- archive line 5095: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5095 : BoxMarginAt BoxTrial.VBox5095.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5095.whole_ok BoxTrial.VBox5095.node_checks (by decide +kernel)
theorem marginK_5095 : BoxMarginAt BoxTrial.VBox5095.target (floorOfK 4000 5095 BoxTrial.VBox5095.target) :=
  boxMarginAt_mono marginAt_5095 (by decide +kernel)
open private BoxTrial.VBox5096.whole_ok BoxTrial.VBox5096.node_checks BoxTrial.VBox5096.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5096
/-- archive line 5096: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5096 : BoxMarginAt BoxTrial.VBox5096.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5096.whole_ok BoxTrial.VBox5096.node_checks (by decide +kernel)
theorem marginK_5096 : BoxMarginAt BoxTrial.VBox5096.target (floorOfK 4000 5096 BoxTrial.VBox5096.target) :=
  boxMarginAt_mono marginAt_5096 (by decide +kernel)
open private BoxTrial.VBox5099.whole_ok BoxTrial.VBox5099.node_checks BoxTrial.VBox5099.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5099
/-- archive line 5099: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5099 : BoxMarginAt BoxTrial.VBox5099.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5099.whole_ok BoxTrial.VBox5099.node_checks (by decide +kernel)
theorem marginK_5099 : BoxMarginAt BoxTrial.VBox5099.target (floorOfK 4000 5099 BoxTrial.VBox5099.target) :=
  boxMarginAt_mono marginAt_5099 (by decide +kernel)
open private BoxTrial.VBox5100.whole_ok BoxTrial.VBox5100.node_checks BoxTrial.VBox5100.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5100
/-- archive line 5100: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5100 : BoxMarginAt BoxTrial.VBox5100.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5100.whole_ok BoxTrial.VBox5100.node_checks (by decide +kernel)
theorem marginK_5100 : BoxMarginAt BoxTrial.VBox5100.target (floorOfK 4000 5100 BoxTrial.VBox5100.target) :=
  boxMarginAt_mono marginAt_5100 (by decide +kernel)
open private BoxTrial.VBox5102.whole_ok BoxTrial.VBox5102.node_checks BoxTrial.VBox5102.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5102
/-- archive line 5102: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5102 : BoxMarginAt BoxTrial.VBox5102.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5102.whole_ok BoxTrial.VBox5102.node_checks (by decide +kernel)
theorem marginK_5102 : BoxMarginAt BoxTrial.VBox5102.target (floorOfK 4000 5102 BoxTrial.VBox5102.target) :=
  boxMarginAt_mono marginAt_5102 (by decide +kernel)
open private BoxTrial.VBox5103.whole_ok BoxTrial.VBox5103.node_checks BoxTrial.VBox5103.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5103
/-- archive line 5103: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5103 : BoxMarginAt BoxTrial.VBox5103.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5103.whole_ok BoxTrial.VBox5103.node_checks (by decide +kernel)
theorem marginK_5103 : BoxMarginAt BoxTrial.VBox5103.target (floorOfK 4000 5103 BoxTrial.VBox5103.target) :=
  boxMarginAt_mono marginAt_5103 (by decide +kernel)
open private BoxTrial.VBox5107.whole_ok BoxTrial.VBox5107.node_checks BoxTrial.VBox5107.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5107
/-- archive line 5107: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5107 : BoxMarginAt BoxTrial.VBox5107.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5107.whole_ok BoxTrial.VBox5107.node_checks (by decide +kernel)
theorem marginK_5107 : BoxMarginAt BoxTrial.VBox5107.target (floorOfK 4000 5107 BoxTrial.VBox5107.target) :=
  boxMarginAt_mono marginAt_5107 (by decide +kernel)
open private BoxTrial.VBox5108.whole_ok BoxTrial.VBox5108.node_checks BoxTrial.VBox5108.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5108
/-- archive line 5108: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5108 : BoxMarginAt BoxTrial.VBox5108.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5108.whole_ok BoxTrial.VBox5108.node_checks (by decide +kernel)
theorem marginK_5108 : BoxMarginAt BoxTrial.VBox5108.target (floorOfK 4000 5108 BoxTrial.VBox5108.target) :=
  boxMarginAt_mono marginAt_5108 (by decide +kernel)
open private BoxTrial.VBox5110.whole_ok BoxTrial.VBox5110.node_checks BoxTrial.VBox5110.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5110
/-- archive line 5110: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5110 : BoxMarginAt BoxTrial.VBox5110.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5110.whole_ok BoxTrial.VBox5110.node_checks (by decide +kernel)
theorem marginK_5110 : BoxMarginAt BoxTrial.VBox5110.target (floorOfK 4000 5110 BoxTrial.VBox5110.target) :=
  boxMarginAt_mono marginAt_5110 (by decide +kernel)
open private BoxTrial.VBox5112.whole_ok BoxTrial.VBox5112.node_checks BoxTrial.VBox5112.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5112
/-- archive line 5112: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5112 : BoxMarginAt BoxTrial.VBox5112.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5112.whole_ok BoxTrial.VBox5112.node_checks (by decide +kernel)
theorem marginK_5112 : BoxMarginAt BoxTrial.VBox5112.target (floorOfK 4000 5112 BoxTrial.VBox5112.target) :=
  boxMarginAt_mono marginAt_5112 (by decide +kernel)
open private BoxTrial.VBox5113.whole_ok BoxTrial.VBox5113.node_checks BoxTrial.VBox5113.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5113
/-- archive line 5113: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5113 : BoxMarginAt BoxTrial.VBox5113.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5113.whole_ok BoxTrial.VBox5113.node_checks (by decide +kernel)
theorem marginK_5113 : BoxMarginAt BoxTrial.VBox5113.target (floorOfK 4000 5113 BoxTrial.VBox5113.target) :=
  boxMarginAt_mono marginAt_5113 (by decide +kernel)
open private BoxTrial.VBox5117.whole_ok BoxTrial.VBox5117.node_checks BoxTrial.VBox5117.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5117
/-- archive line 5117: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5117 : BoxMarginAt BoxTrial.VBox5117.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5117.whole_ok BoxTrial.VBox5117.node_checks (by decide +kernel)
theorem marginK_5117 : BoxMarginAt BoxTrial.VBox5117.target (floorOfK 4000 5117 BoxTrial.VBox5117.target) :=
  boxMarginAt_mono marginAt_5117 (by decide +kernel)
open private BoxTrial.VBox5118.whole_ok BoxTrial.VBox5118.node_checks BoxTrial.VBox5118.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5118
/-- archive line 5118: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5118 : BoxMarginAt BoxTrial.VBox5118.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5118.whole_ok BoxTrial.VBox5118.node_checks (by decide +kernel)
theorem marginK_5118 : BoxMarginAt BoxTrial.VBox5118.target (floorOfK 4000 5118 BoxTrial.VBox5118.target) :=
  boxMarginAt_mono marginAt_5118 (by decide +kernel)
open private BoxTrial.VBox5120.whole_ok BoxTrial.VBox5120.node_checks BoxTrial.VBox5120.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5120
/-- archive line 5120: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5120 : BoxMarginAt BoxTrial.VBox5120.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5120.whole_ok BoxTrial.VBox5120.node_checks (by decide +kernel)
theorem marginK_5120 : BoxMarginAt BoxTrial.VBox5120.target (floorOfK 4000 5120 BoxTrial.VBox5120.target) :=
  boxMarginAt_mono marginAt_5120 (by decide +kernel)
open private BoxTrial.VBox5121.whole_ok BoxTrial.VBox5121.node_checks BoxTrial.VBox5121.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5121
/-- archive line 5121: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5121 : BoxMarginAt BoxTrial.VBox5121.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5121.whole_ok BoxTrial.VBox5121.node_checks (by decide +kernel)
theorem marginK_5121 : BoxMarginAt BoxTrial.VBox5121.target (floorOfK 4000 5121 BoxTrial.VBox5121.target) :=
  boxMarginAt_mono marginAt_5121 (by decide +kernel)
open private BoxTrial.VBox5124.whole_ok BoxTrial.VBox5124.node_checks BoxTrial.VBox5124.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5124
/-- archive line 5124: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5124 : BoxMarginAt BoxTrial.VBox5124.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5124.whole_ok BoxTrial.VBox5124.node_checks (by decide +kernel)
theorem marginK_5124 : BoxMarginAt BoxTrial.VBox5124.target (floorOfK 4000 5124 BoxTrial.VBox5124.target) :=
  boxMarginAt_mono marginAt_5124 (by decide +kernel)
open private BoxTrial.VBox5125.whole_ok BoxTrial.VBox5125.node_checks BoxTrial.VBox5125.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5125
/-- archive line 5125: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5125 : BoxMarginAt BoxTrial.VBox5125.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5125.whole_ok BoxTrial.VBox5125.node_checks (by decide +kernel)
theorem marginK_5125 : BoxMarginAt BoxTrial.VBox5125.target (floorOfK 4000 5125 BoxTrial.VBox5125.target) :=
  boxMarginAt_mono marginAt_5125 (by decide +kernel)
open private BoxTrial.VBox5127.whole_ok BoxTrial.VBox5127.node_checks BoxTrial.VBox5127.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5127
/-- archive line 5127: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5127 : BoxMarginAt BoxTrial.VBox5127.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5127.whole_ok BoxTrial.VBox5127.node_checks (by decide +kernel)
theorem marginK_5127 : BoxMarginAt BoxTrial.VBox5127.target (floorOfK 4000 5127 BoxTrial.VBox5127.target) :=
  boxMarginAt_mono marginAt_5127 (by decide +kernel)
open private BoxTrial.VBox5128.whole_ok BoxTrial.VBox5128.node_checks BoxTrial.VBox5128.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5128
/-- archive line 5128: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5128 : BoxMarginAt BoxTrial.VBox5128.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5128.whole_ok BoxTrial.VBox5128.node_checks (by decide +kernel)
theorem marginK_5128 : BoxMarginAt BoxTrial.VBox5128.target (floorOfK 4000 5128 BoxTrial.VBox5128.target) :=
  boxMarginAt_mono marginAt_5128 (by decide +kernel)
open private BoxTrial.VBox5134.whole_ok BoxTrial.VBox5134.node_checks BoxTrial.VBox5134.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5134
/-- archive line 5134: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5134 : BoxMarginAt BoxTrial.VBox5134.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5134.whole_ok BoxTrial.VBox5134.node_checks (by decide +kernel)
theorem marginK_5134 : BoxMarginAt BoxTrial.VBox5134.target (floorOfK 4000 5134 BoxTrial.VBox5134.target) :=
  boxMarginAt_mono marginAt_5134 (by decide +kernel)
open private BoxTrial.VBox5136.whole_ok BoxTrial.VBox5136.node_checks BoxTrial.VBox5136.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5136
/-- archive line 5136: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5136 : BoxMarginAt BoxTrial.VBox5136.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5136.whole_ok BoxTrial.VBox5136.node_checks (by decide +kernel)
theorem marginK_5136 : BoxMarginAt BoxTrial.VBox5136.target (floorOfK 4000 5136 BoxTrial.VBox5136.target) :=
  boxMarginAt_mono marginAt_5136 (by decide +kernel)
open private BoxTrial.VBox5137.whole_ok BoxTrial.VBox5137.node_checks BoxTrial.VBox5137.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5137
/-- archive line 5137: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5137 : BoxMarginAt BoxTrial.VBox5137.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5137.whole_ok BoxTrial.VBox5137.node_checks (by decide +kernel)
theorem marginK_5137 : BoxMarginAt BoxTrial.VBox5137.target (floorOfK 4000 5137 BoxTrial.VBox5137.target) :=
  boxMarginAt_mono marginAt_5137 (by decide +kernel)
open private BoxTrial.VBox5140.whole_ok BoxTrial.VBox5140.node_checks BoxTrial.VBox5140.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5140
/-- archive line 5140: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5140 : BoxMarginAt BoxTrial.VBox5140.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5140.whole_ok BoxTrial.VBox5140.node_checks (by decide +kernel)
theorem marginK_5140 : BoxMarginAt BoxTrial.VBox5140.target (floorOfK 4000 5140 BoxTrial.VBox5140.target) :=
  boxMarginAt_mono marginAt_5140 (by decide +kernel)
open private BoxTrial.VBox5141.whole_ok BoxTrial.VBox5141.node_checks BoxTrial.VBox5141.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5141
/-- archive line 5141: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5141 : BoxMarginAt BoxTrial.VBox5141.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5141.whole_ok BoxTrial.VBox5141.node_checks (by decide +kernel)
theorem marginK_5141 : BoxMarginAt BoxTrial.VBox5141.target (floorOfK 4000 5141 BoxTrial.VBox5141.target) :=
  boxMarginAt_mono marginAt_5141 (by decide +kernel)
open private BoxTrial.VBox5143.whole_ok BoxTrial.VBox5143.node_checks BoxTrial.VBox5143.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5143
/-- archive line 5143: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5143 : BoxMarginAt BoxTrial.VBox5143.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5143.whole_ok BoxTrial.VBox5143.node_checks (by decide +kernel)
theorem marginK_5143 : BoxMarginAt BoxTrial.VBox5143.target (floorOfK 4000 5143 BoxTrial.VBox5143.target) :=
  boxMarginAt_mono marginAt_5143 (by decide +kernel)
open private BoxTrial.VBox5144.whole_ok BoxTrial.VBox5144.node_checks BoxTrial.VBox5144.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5144
/-- archive line 5144: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5144 : BoxMarginAt BoxTrial.VBox5144.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5144.whole_ok BoxTrial.VBox5144.node_checks (by decide +kernel)
theorem marginK_5144 : BoxMarginAt BoxTrial.VBox5144.target (floorOfK 4000 5144 BoxTrial.VBox5144.target) :=
  boxMarginAt_mono marginAt_5144 (by decide +kernel)
open private BoxTrial.VBox5148.whole_ok BoxTrial.VBox5148.node_checks BoxTrial.VBox5148.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5148
/-- archive line 5148: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5148 : BoxMarginAt BoxTrial.VBox5148.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox5148.whole_ok BoxTrial.VBox5148.node_checks (by decide +kernel)
theorem marginK_5148 : BoxMarginAt BoxTrial.VBox5148.target (floorOfK 4000 5148 BoxTrial.VBox5148.target) :=
  boxMarginAt_mono marginAt_5148 (by decide +kernel)
open private BoxTrial.VBox5149.whole_ok BoxTrial.VBox5149.node_checks BoxTrial.VBox5149.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5149
/-- archive line 5149: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5149 : BoxMarginAt BoxTrial.VBox5149.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5149.whole_ok BoxTrial.VBox5149.node_checks (by decide +kernel)
theorem marginK_5149 : BoxMarginAt BoxTrial.VBox5149.target (floorOfK 4000 5149 BoxTrial.VBox5149.target) :=
  boxMarginAt_mono marginAt_5149 (by decide +kernel)
open private BoxTrial.VBox5151.whole_ok BoxTrial.VBox5151.node_checks BoxTrial.VBox5151.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5151
/-- archive line 5151: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5151 : BoxMarginAt BoxTrial.VBox5151.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5151.whole_ok BoxTrial.VBox5151.node_checks (by decide +kernel)
theorem marginK_5151 : BoxMarginAt BoxTrial.VBox5151.target (floorOfK 4000 5151 BoxTrial.VBox5151.target) :=
  boxMarginAt_mono marginAt_5151 (by decide +kernel)
open private BoxTrial.VBox5152.whole_ok BoxTrial.VBox5152.node_checks BoxTrial.VBox5152.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5152
/-- archive line 5152: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5152 : BoxMarginAt BoxTrial.VBox5152.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5152.whole_ok BoxTrial.VBox5152.node_checks (by decide +kernel)
theorem marginK_5152 : BoxMarginAt BoxTrial.VBox5152.target (floorOfK 4000 5152 BoxTrial.VBox5152.target) :=
  boxMarginAt_mono marginAt_5152 (by decide +kernel)
open private BoxTrial.VBox5156.whole_ok BoxTrial.VBox5156.node_checks BoxTrial.VBox5156.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5156
/-- archive line 5156: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5156 : BoxMarginAt BoxTrial.VBox5156.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5156.whole_ok BoxTrial.VBox5156.node_checks (by decide +kernel)
theorem marginK_5156 : BoxMarginAt BoxTrial.VBox5156.target (floorOfK 4000 5156 BoxTrial.VBox5156.target) :=
  boxMarginAt_mono marginAt_5156 (by decide +kernel)
open private BoxTrial.VBox5157.whole_ok BoxTrial.VBox5157.node_checks BoxTrial.VBox5157.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5157
/-- archive line 5157: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5157 : BoxMarginAt BoxTrial.VBox5157.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5157.whole_ok BoxTrial.VBox5157.node_checks (by decide +kernel)
theorem marginK_5157 : BoxMarginAt BoxTrial.VBox5157.target (floorOfK 4000 5157 BoxTrial.VBox5157.target) :=
  boxMarginAt_mono marginAt_5157 (by decide +kernel)
open private BoxTrial.VBox5159.whole_ok BoxTrial.VBox5159.node_checks BoxTrial.VBox5159.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5159
/-- archive line 5159: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5159 : BoxMarginAt BoxTrial.VBox5159.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox5159.whole_ok BoxTrial.VBox5159.node_checks (by decide +kernel)
theorem marginK_5159 : BoxMarginAt BoxTrial.VBox5159.target (floorOfK 4000 5159 BoxTrial.VBox5159.target) :=
  boxMarginAt_mono marginAt_5159 (by decide +kernel)
open private BoxTrial.VBox5160.whole_ok BoxTrial.VBox5160.node_checks BoxTrial.VBox5160.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5160
/-- archive line 5160: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5160 : BoxMarginAt BoxTrial.VBox5160.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5160.whole_ok BoxTrial.VBox5160.node_checks (by decide +kernel)
theorem marginK_5160 : BoxMarginAt BoxTrial.VBox5160.target (floorOfK 4000 5160 BoxTrial.VBox5160.target) :=
  boxMarginAt_mono marginAt_5160 (by decide +kernel)
open private BoxTrial.VBox5163.whole_ok BoxTrial.VBox5163.node_checks BoxTrial.VBox5163.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5163
/-- archive line 5163: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5163 : BoxMarginAt BoxTrial.VBox5163.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5163.whole_ok BoxTrial.VBox5163.node_checks (by decide +kernel)
theorem marginK_5163 : BoxMarginAt BoxTrial.VBox5163.target (floorOfK 4000 5163 BoxTrial.VBox5163.target) :=
  boxMarginAt_mono marginAt_5163 (by decide +kernel)
open private BoxTrial.VBox5164.whole_ok BoxTrial.VBox5164.node_checks BoxTrial.VBox5164.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5164
/-- archive line 5164: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5164 : BoxMarginAt BoxTrial.VBox5164.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5164.whole_ok BoxTrial.VBox5164.node_checks (by decide +kernel)
theorem marginK_5164 : BoxMarginAt BoxTrial.VBox5164.target (floorOfK 4000 5164 BoxTrial.VBox5164.target) :=
  boxMarginAt_mono marginAt_5164 (by decide +kernel)
open private BoxTrial.VBox5166.whole_ok BoxTrial.VBox5166.node_checks BoxTrial.VBox5166.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5166
/-- archive line 5166: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5166 : BoxMarginAt BoxTrial.VBox5166.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5166.whole_ok BoxTrial.VBox5166.node_checks (by decide +kernel)
theorem marginK_5166 : BoxMarginAt BoxTrial.VBox5166.target (floorOfK 4000 5166 BoxTrial.VBox5166.target) :=
  boxMarginAt_mono marginAt_5166 (by decide +kernel)
end BoxTrial.VAt_c036
