import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7110
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7111
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7114
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7118
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7119
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7121
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7122
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7125
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7126
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7128
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7129
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7136
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7137
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7139
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7140
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7143
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7144
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7146
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7147
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7151
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7153
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7154
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7156
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7158
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7159
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7163
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7164
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7166
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7167
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7170
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7171
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7173
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7174
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7179
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7180
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7182
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7183
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7186
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7188
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7189
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7192
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7193
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7195
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7196
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7200
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7202
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7203
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7206
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7207
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7209
namespace BoxTrial.VAt_c052
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox7110.whole_ok BoxTrial.VBox7110.node_checks BoxTrial.VBox7110.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7110
/-- archive line 7110: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7110 : BoxMarginAt BoxTrial.VBox7110.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7110.whole_ok BoxTrial.VBox7110.node_checks (by decide +kernel)
theorem marginK_7110 : BoxMarginAt BoxTrial.VBox7110.target (floorOfK 4000 7110 BoxTrial.VBox7110.target) :=
  boxMarginAt_mono marginAt_7110 (by decide +kernel)
open private BoxTrial.VBox7111.whole_ok BoxTrial.VBox7111.node_checks BoxTrial.VBox7111.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7111
/-- archive line 7111: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7111 : BoxMarginAt BoxTrial.VBox7111.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7111.whole_ok BoxTrial.VBox7111.node_checks (by decide +kernel)
theorem marginK_7111 : BoxMarginAt BoxTrial.VBox7111.target (floorOfK 4000 7111 BoxTrial.VBox7111.target) :=
  boxMarginAt_mono marginAt_7111 (by decide +kernel)
open private BoxTrial.VBox7114.whole_ok BoxTrial.VBox7114.node_checks BoxTrial.VBox7114.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7114
/-- archive line 7114: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7114 : BoxMarginAt BoxTrial.VBox7114.target (13/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7114.whole_ok BoxTrial.VBox7114.node_checks (by decide +kernel)
theorem marginK_7114 : BoxMarginAt BoxTrial.VBox7114.target (floorOfK 4000 7114 BoxTrial.VBox7114.target) :=
  boxMarginAt_mono marginAt_7114 (by decide +kernel)
open private BoxTrial.VBox7118.whole_ok BoxTrial.VBox7118.node_checks BoxTrial.VBox7118.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7118
/-- archive line 7118: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7118 : BoxMarginAt BoxTrial.VBox7118.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7118.whole_ok BoxTrial.VBox7118.node_checks (by decide +kernel)
theorem marginK_7118 : BoxMarginAt BoxTrial.VBox7118.target (floorOfK 4000 7118 BoxTrial.VBox7118.target) :=
  boxMarginAt_mono marginAt_7118 (by decide +kernel)
open private BoxTrial.VBox7119.whole_ok BoxTrial.VBox7119.node_checks BoxTrial.VBox7119.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7119
/-- archive line 7119: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7119 : BoxMarginAt BoxTrial.VBox7119.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7119.whole_ok BoxTrial.VBox7119.node_checks (by decide +kernel)
theorem marginK_7119 : BoxMarginAt BoxTrial.VBox7119.target (floorOfK 4000 7119 BoxTrial.VBox7119.target) :=
  boxMarginAt_mono marginAt_7119 (by decide +kernel)
open private BoxTrial.VBox7121.whole_ok BoxTrial.VBox7121.node_checks BoxTrial.VBox7121.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7121
/-- archive line 7121: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7121 : BoxMarginAt BoxTrial.VBox7121.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7121.whole_ok BoxTrial.VBox7121.node_checks (by decide +kernel)
theorem marginK_7121 : BoxMarginAt BoxTrial.VBox7121.target (floorOfK 4000 7121 BoxTrial.VBox7121.target) :=
  boxMarginAt_mono marginAt_7121 (by decide +kernel)
open private BoxTrial.VBox7122.whole_ok BoxTrial.VBox7122.node_checks BoxTrial.VBox7122.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7122
/-- archive line 7122: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7122 : BoxMarginAt BoxTrial.VBox7122.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7122.whole_ok BoxTrial.VBox7122.node_checks (by decide +kernel)
theorem marginK_7122 : BoxMarginAt BoxTrial.VBox7122.target (floorOfK 4000 7122 BoxTrial.VBox7122.target) :=
  boxMarginAt_mono marginAt_7122 (by decide +kernel)
open private BoxTrial.VBox7125.whole_ok BoxTrial.VBox7125.node_checks BoxTrial.VBox7125.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7125
/-- archive line 7125: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7125 : BoxMarginAt BoxTrial.VBox7125.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7125.whole_ok BoxTrial.VBox7125.node_checks (by decide +kernel)
theorem marginK_7125 : BoxMarginAt BoxTrial.VBox7125.target (floorOfK 4000 7125 BoxTrial.VBox7125.target) :=
  boxMarginAt_mono marginAt_7125 (by decide +kernel)
open private BoxTrial.VBox7126.whole_ok BoxTrial.VBox7126.node_checks BoxTrial.VBox7126.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7126
/-- archive line 7126: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7126 : BoxMarginAt BoxTrial.VBox7126.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7126.whole_ok BoxTrial.VBox7126.node_checks (by decide +kernel)
theorem marginK_7126 : BoxMarginAt BoxTrial.VBox7126.target (floorOfK 4000 7126 BoxTrial.VBox7126.target) :=
  boxMarginAt_mono marginAt_7126 (by decide +kernel)
open private BoxTrial.VBox7128.whole_ok BoxTrial.VBox7128.node_checks BoxTrial.VBox7128.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7128
/-- archive line 7128: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7128 : BoxMarginAt BoxTrial.VBox7128.target (41/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7128.whole_ok BoxTrial.VBox7128.node_checks (by decide +kernel)
theorem marginK_7128 : BoxMarginAt BoxTrial.VBox7128.target (floorOfK 4000 7128 BoxTrial.VBox7128.target) :=
  boxMarginAt_mono marginAt_7128 (by decide +kernel)
open private BoxTrial.VBox7129.whole_ok BoxTrial.VBox7129.node_checks BoxTrial.VBox7129.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7129
/-- archive line 7129: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7129 : BoxMarginAt BoxTrial.VBox7129.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7129.whole_ok BoxTrial.VBox7129.node_checks (by decide +kernel)
theorem marginK_7129 : BoxMarginAt BoxTrial.VBox7129.target (floorOfK 4000 7129 BoxTrial.VBox7129.target) :=
  boxMarginAt_mono marginAt_7129 (by decide +kernel)
open private BoxTrial.VBox7136.whole_ok BoxTrial.VBox7136.node_checks BoxTrial.VBox7136.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7136
/-- archive line 7136: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7136 : BoxMarginAt BoxTrial.VBox7136.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7136.whole_ok BoxTrial.VBox7136.node_checks (by decide +kernel)
theorem marginK_7136 : BoxMarginAt BoxTrial.VBox7136.target (floorOfK 4000 7136 BoxTrial.VBox7136.target) :=
  boxMarginAt_mono marginAt_7136 (by decide +kernel)
open private BoxTrial.VBox7137.whole_ok BoxTrial.VBox7137.node_checks BoxTrial.VBox7137.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7137
/-- archive line 7137: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7137 : BoxMarginAt BoxTrial.VBox7137.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7137.whole_ok BoxTrial.VBox7137.node_checks (by decide +kernel)
theorem marginK_7137 : BoxMarginAt BoxTrial.VBox7137.target (floorOfK 4000 7137 BoxTrial.VBox7137.target) :=
  boxMarginAt_mono marginAt_7137 (by decide +kernel)
open private BoxTrial.VBox7139.whole_ok BoxTrial.VBox7139.node_checks BoxTrial.VBox7139.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7139
/-- archive line 7139: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7139 : BoxMarginAt BoxTrial.VBox7139.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7139.whole_ok BoxTrial.VBox7139.node_checks (by decide +kernel)
theorem marginK_7139 : BoxMarginAt BoxTrial.VBox7139.target (floorOfK 4000 7139 BoxTrial.VBox7139.target) :=
  boxMarginAt_mono marginAt_7139 (by decide +kernel)
open private BoxTrial.VBox7140.whole_ok BoxTrial.VBox7140.node_checks BoxTrial.VBox7140.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7140
/-- archive line 7140: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7140 : BoxMarginAt BoxTrial.VBox7140.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7140.whole_ok BoxTrial.VBox7140.node_checks (by decide +kernel)
theorem marginK_7140 : BoxMarginAt BoxTrial.VBox7140.target (floorOfK 4000 7140 BoxTrial.VBox7140.target) :=
  boxMarginAt_mono marginAt_7140 (by decide +kernel)
open private BoxTrial.VBox7143.whole_ok BoxTrial.VBox7143.node_checks BoxTrial.VBox7143.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7143
/-- archive line 7143: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7143 : BoxMarginAt BoxTrial.VBox7143.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7143.whole_ok BoxTrial.VBox7143.node_checks (by decide +kernel)
theorem marginK_7143 : BoxMarginAt BoxTrial.VBox7143.target (floorOfK 4000 7143 BoxTrial.VBox7143.target) :=
  boxMarginAt_mono marginAt_7143 (by decide +kernel)
open private BoxTrial.VBox7144.whole_ok BoxTrial.VBox7144.node_checks BoxTrial.VBox7144.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7144
/-- archive line 7144: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7144 : BoxMarginAt BoxTrial.VBox7144.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7144.whole_ok BoxTrial.VBox7144.node_checks (by decide +kernel)
theorem marginK_7144 : BoxMarginAt BoxTrial.VBox7144.target (floorOfK 4000 7144 BoxTrial.VBox7144.target) :=
  boxMarginAt_mono marginAt_7144 (by decide +kernel)
open private BoxTrial.VBox7146.whole_ok BoxTrial.VBox7146.node_checks BoxTrial.VBox7146.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7146
/-- archive line 7146: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7146 : BoxMarginAt BoxTrial.VBox7146.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7146.whole_ok BoxTrial.VBox7146.node_checks (by decide +kernel)
theorem marginK_7146 : BoxMarginAt BoxTrial.VBox7146.target (floorOfK 4000 7146 BoxTrial.VBox7146.target) :=
  boxMarginAt_mono marginAt_7146 (by decide +kernel)
open private BoxTrial.VBox7147.whole_ok BoxTrial.VBox7147.node_checks BoxTrial.VBox7147.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7147
/-- archive line 7147: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7147 : BoxMarginAt BoxTrial.VBox7147.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7147.whole_ok BoxTrial.VBox7147.node_checks (by decide +kernel)
theorem marginK_7147 : BoxMarginAt BoxTrial.VBox7147.target (floorOfK 4000 7147 BoxTrial.VBox7147.target) :=
  boxMarginAt_mono marginAt_7147 (by decide +kernel)
open private BoxTrial.VBox7151.whole_ok BoxTrial.VBox7151.node_checks BoxTrial.VBox7151.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7151
/-- archive line 7151: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7151 : BoxMarginAt BoxTrial.VBox7151.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox7151.whole_ok BoxTrial.VBox7151.node_checks (by decide +kernel)
theorem marginK_7151 : BoxMarginAt BoxTrial.VBox7151.target (floorOfK 4000 7151 BoxTrial.VBox7151.target) :=
  boxMarginAt_mono marginAt_7151 (by decide +kernel)
open private BoxTrial.VBox7153.whole_ok BoxTrial.VBox7153.node_checks BoxTrial.VBox7153.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7153
/-- archive line 7153: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7153 : BoxMarginAt BoxTrial.VBox7153.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7153.whole_ok BoxTrial.VBox7153.node_checks (by decide +kernel)
theorem marginK_7153 : BoxMarginAt BoxTrial.VBox7153.target (floorOfK 4000 7153 BoxTrial.VBox7153.target) :=
  boxMarginAt_mono marginAt_7153 (by decide +kernel)
open private BoxTrial.VBox7154.whole_ok BoxTrial.VBox7154.node_checks BoxTrial.VBox7154.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7154
/-- archive line 7154: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7154 : BoxMarginAt BoxTrial.VBox7154.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7154.whole_ok BoxTrial.VBox7154.node_checks (by decide +kernel)
theorem marginK_7154 : BoxMarginAt BoxTrial.VBox7154.target (floorOfK 4000 7154 BoxTrial.VBox7154.target) :=
  boxMarginAt_mono marginAt_7154 (by decide +kernel)
open private BoxTrial.VBox7156.whole_ok BoxTrial.VBox7156.node_checks BoxTrial.VBox7156.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7156
/-- archive line 7156: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7156 : BoxMarginAt BoxTrial.VBox7156.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7156.whole_ok BoxTrial.VBox7156.node_checks (by decide +kernel)
theorem marginK_7156 : BoxMarginAt BoxTrial.VBox7156.target (floorOfK 4000 7156 BoxTrial.VBox7156.target) :=
  boxMarginAt_mono marginAt_7156 (by decide +kernel)
open private BoxTrial.VBox7158.whole_ok BoxTrial.VBox7158.node_checks BoxTrial.VBox7158.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7158
/-- archive line 7158: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7158 : BoxMarginAt BoxTrial.VBox7158.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7158.whole_ok BoxTrial.VBox7158.node_checks (by decide +kernel)
theorem marginK_7158 : BoxMarginAt BoxTrial.VBox7158.target (floorOfK 4000 7158 BoxTrial.VBox7158.target) :=
  boxMarginAt_mono marginAt_7158 (by decide +kernel)
open private BoxTrial.VBox7159.whole_ok BoxTrial.VBox7159.node_checks BoxTrial.VBox7159.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7159
/-- archive line 7159: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7159 : BoxMarginAt BoxTrial.VBox7159.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7159.whole_ok BoxTrial.VBox7159.node_checks (by decide +kernel)
theorem marginK_7159 : BoxMarginAt BoxTrial.VBox7159.target (floorOfK 4000 7159 BoxTrial.VBox7159.target) :=
  boxMarginAt_mono marginAt_7159 (by decide +kernel)
open private BoxTrial.VBox7163.whole_ok BoxTrial.VBox7163.node_checks BoxTrial.VBox7163.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7163
/-- archive line 7163: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7163 : BoxMarginAt BoxTrial.VBox7163.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7163.whole_ok BoxTrial.VBox7163.node_checks (by decide +kernel)
theorem marginK_7163 : BoxMarginAt BoxTrial.VBox7163.target (floorOfK 4000 7163 BoxTrial.VBox7163.target) :=
  boxMarginAt_mono marginAt_7163 (by decide +kernel)
open private BoxTrial.VBox7164.whole_ok BoxTrial.VBox7164.node_checks BoxTrial.VBox7164.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7164
/-- archive line 7164: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7164 : BoxMarginAt BoxTrial.VBox7164.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7164.whole_ok BoxTrial.VBox7164.node_checks (by decide +kernel)
theorem marginK_7164 : BoxMarginAt BoxTrial.VBox7164.target (floorOfK 4000 7164 BoxTrial.VBox7164.target) :=
  boxMarginAt_mono marginAt_7164 (by decide +kernel)
open private BoxTrial.VBox7166.whole_ok BoxTrial.VBox7166.node_checks BoxTrial.VBox7166.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7166
/-- archive line 7166: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7166 : BoxMarginAt BoxTrial.VBox7166.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7166.whole_ok BoxTrial.VBox7166.node_checks (by decide +kernel)
theorem marginK_7166 : BoxMarginAt BoxTrial.VBox7166.target (floorOfK 4000 7166 BoxTrial.VBox7166.target) :=
  boxMarginAt_mono marginAt_7166 (by decide +kernel)
open private BoxTrial.VBox7167.whole_ok BoxTrial.VBox7167.node_checks BoxTrial.VBox7167.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7167
/-- archive line 7167: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7167 : BoxMarginAt BoxTrial.VBox7167.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7167.whole_ok BoxTrial.VBox7167.node_checks (by decide +kernel)
theorem marginK_7167 : BoxMarginAt BoxTrial.VBox7167.target (floorOfK 4000 7167 BoxTrial.VBox7167.target) :=
  boxMarginAt_mono marginAt_7167 (by decide +kernel)
open private BoxTrial.VBox7170.whole_ok BoxTrial.VBox7170.node_checks BoxTrial.VBox7170.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7170
/-- archive line 7170: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7170 : BoxMarginAt BoxTrial.VBox7170.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7170.whole_ok BoxTrial.VBox7170.node_checks (by decide +kernel)
theorem marginK_7170 : BoxMarginAt BoxTrial.VBox7170.target (floorOfK 4000 7170 BoxTrial.VBox7170.target) :=
  boxMarginAt_mono marginAt_7170 (by decide +kernel)
open private BoxTrial.VBox7171.whole_ok BoxTrial.VBox7171.node_checks BoxTrial.VBox7171.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7171
/-- archive line 7171: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7171 : BoxMarginAt BoxTrial.VBox7171.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7171.whole_ok BoxTrial.VBox7171.node_checks (by decide +kernel)
theorem marginK_7171 : BoxMarginAt BoxTrial.VBox7171.target (floorOfK 4000 7171 BoxTrial.VBox7171.target) :=
  boxMarginAt_mono marginAt_7171 (by decide +kernel)
open private BoxTrial.VBox7173.whole_ok BoxTrial.VBox7173.node_checks BoxTrial.VBox7173.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7173
/-- archive line 7173: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7173 : BoxMarginAt BoxTrial.VBox7173.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7173.whole_ok BoxTrial.VBox7173.node_checks (by decide +kernel)
theorem marginK_7173 : BoxMarginAt BoxTrial.VBox7173.target (floorOfK 4000 7173 BoxTrial.VBox7173.target) :=
  boxMarginAt_mono marginAt_7173 (by decide +kernel)
open private BoxTrial.VBox7174.whole_ok BoxTrial.VBox7174.node_checks BoxTrial.VBox7174.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7174
/-- archive line 7174: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7174 : BoxMarginAt BoxTrial.VBox7174.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7174.whole_ok BoxTrial.VBox7174.node_checks (by decide +kernel)
theorem marginK_7174 : BoxMarginAt BoxTrial.VBox7174.target (floorOfK 4000 7174 BoxTrial.VBox7174.target) :=
  boxMarginAt_mono marginAt_7174 (by decide +kernel)
open private BoxTrial.VBox7179.whole_ok BoxTrial.VBox7179.node_checks BoxTrial.VBox7179.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7179
/-- archive line 7179: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7179 : BoxMarginAt BoxTrial.VBox7179.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7179.whole_ok BoxTrial.VBox7179.node_checks (by decide +kernel)
theorem marginK_7179 : BoxMarginAt BoxTrial.VBox7179.target (floorOfK 4000 7179 BoxTrial.VBox7179.target) :=
  boxMarginAt_mono marginAt_7179 (by decide +kernel)
open private BoxTrial.VBox7180.whole_ok BoxTrial.VBox7180.node_checks BoxTrial.VBox7180.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7180
/-- archive line 7180: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7180 : BoxMarginAt BoxTrial.VBox7180.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7180.whole_ok BoxTrial.VBox7180.node_checks (by decide +kernel)
theorem marginK_7180 : BoxMarginAt BoxTrial.VBox7180.target (floorOfK 4000 7180 BoxTrial.VBox7180.target) :=
  boxMarginAt_mono marginAt_7180 (by decide +kernel)
open private BoxTrial.VBox7182.whole_ok BoxTrial.VBox7182.node_checks BoxTrial.VBox7182.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7182
/-- archive line 7182: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7182 : BoxMarginAt BoxTrial.VBox7182.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7182.whole_ok BoxTrial.VBox7182.node_checks (by decide +kernel)
theorem marginK_7182 : BoxMarginAt BoxTrial.VBox7182.target (floorOfK 4000 7182 BoxTrial.VBox7182.target) :=
  boxMarginAt_mono marginAt_7182 (by decide +kernel)
open private BoxTrial.VBox7183.whole_ok BoxTrial.VBox7183.node_checks BoxTrial.VBox7183.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7183
/-- archive line 7183: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7183 : BoxMarginAt BoxTrial.VBox7183.target (7/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7183.whole_ok BoxTrial.VBox7183.node_checks (by decide +kernel)
theorem marginK_7183 : BoxMarginAt BoxTrial.VBox7183.target (floorOfK 4000 7183 BoxTrial.VBox7183.target) :=
  boxMarginAt_mono marginAt_7183 (by decide +kernel)
open private BoxTrial.VBox7186.whole_ok BoxTrial.VBox7186.node_checks BoxTrial.VBox7186.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7186
/-- archive line 7186: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7186 : BoxMarginAt BoxTrial.VBox7186.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7186.whole_ok BoxTrial.VBox7186.node_checks (by decide +kernel)
theorem marginK_7186 : BoxMarginAt BoxTrial.VBox7186.target (floorOfK 4000 7186 BoxTrial.VBox7186.target) :=
  boxMarginAt_mono marginAt_7186 (by decide +kernel)
open private BoxTrial.VBox7188.whole_ok BoxTrial.VBox7188.node_checks BoxTrial.VBox7188.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7188
/-- archive line 7188: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7188 : BoxMarginAt BoxTrial.VBox7188.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7188.whole_ok BoxTrial.VBox7188.node_checks (by decide +kernel)
theorem marginK_7188 : BoxMarginAt BoxTrial.VBox7188.target (floorOfK 4000 7188 BoxTrial.VBox7188.target) :=
  boxMarginAt_mono marginAt_7188 (by decide +kernel)
open private BoxTrial.VBox7189.whole_ok BoxTrial.VBox7189.node_checks BoxTrial.VBox7189.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7189
/-- archive line 7189: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7189 : BoxMarginAt BoxTrial.VBox7189.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7189.whole_ok BoxTrial.VBox7189.node_checks (by decide +kernel)
theorem marginK_7189 : BoxMarginAt BoxTrial.VBox7189.target (floorOfK 4000 7189 BoxTrial.VBox7189.target) :=
  boxMarginAt_mono marginAt_7189 (by decide +kernel)
open private BoxTrial.VBox7192.whole_ok BoxTrial.VBox7192.node_checks BoxTrial.VBox7192.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7192
/-- archive line 7192: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7192 : BoxMarginAt BoxTrial.VBox7192.target (3/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox7192.whole_ok BoxTrial.VBox7192.node_checks (by decide +kernel)
theorem marginK_7192 : BoxMarginAt BoxTrial.VBox7192.target (floorOfK 4000 7192 BoxTrial.VBox7192.target) :=
  boxMarginAt_mono marginAt_7192 (by decide +kernel)
open private BoxTrial.VBox7193.whole_ok BoxTrial.VBox7193.node_checks BoxTrial.VBox7193.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7193
/-- archive line 7193: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7193 : BoxMarginAt BoxTrial.VBox7193.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7193.whole_ok BoxTrial.VBox7193.node_checks (by decide +kernel)
theorem marginK_7193 : BoxMarginAt BoxTrial.VBox7193.target (floorOfK 4000 7193 BoxTrial.VBox7193.target) :=
  boxMarginAt_mono marginAt_7193 (by decide +kernel)
open private BoxTrial.VBox7195.whole_ok BoxTrial.VBox7195.node_checks BoxTrial.VBox7195.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7195
/-- archive line 7195: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7195 : BoxMarginAt BoxTrial.VBox7195.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox7195.whole_ok BoxTrial.VBox7195.node_checks (by decide +kernel)
theorem marginK_7195 : BoxMarginAt BoxTrial.VBox7195.target (floorOfK 4000 7195 BoxTrial.VBox7195.target) :=
  boxMarginAt_mono marginAt_7195 (by decide +kernel)
open private BoxTrial.VBox7196.whole_ok BoxTrial.VBox7196.node_checks BoxTrial.VBox7196.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7196
/-- archive line 7196: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7196 : BoxMarginAt BoxTrial.VBox7196.target (7/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7196.whole_ok BoxTrial.VBox7196.node_checks (by decide +kernel)
theorem marginK_7196 : BoxMarginAt BoxTrial.VBox7196.target (floorOfK 4000 7196 BoxTrial.VBox7196.target) :=
  boxMarginAt_mono marginAt_7196 (by decide +kernel)
open private BoxTrial.VBox7200.whole_ok BoxTrial.VBox7200.node_checks BoxTrial.VBox7200.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7200
/-- archive line 7200: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7200 : BoxMarginAt BoxTrial.VBox7200.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7200.whole_ok BoxTrial.VBox7200.node_checks (by decide +kernel)
theorem marginK_7200 : BoxMarginAt BoxTrial.VBox7200.target (floorOfK 4000 7200 BoxTrial.VBox7200.target) :=
  boxMarginAt_mono marginAt_7200 (by decide +kernel)
open private BoxTrial.VBox7202.whole_ok BoxTrial.VBox7202.node_checks BoxTrial.VBox7202.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7202
/-- archive line 7202: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7202 : BoxMarginAt BoxTrial.VBox7202.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7202.whole_ok BoxTrial.VBox7202.node_checks (by decide +kernel)
theorem marginK_7202 : BoxMarginAt BoxTrial.VBox7202.target (floorOfK 4000 7202 BoxTrial.VBox7202.target) :=
  boxMarginAt_mono marginAt_7202 (by decide +kernel)
open private BoxTrial.VBox7203.whole_ok BoxTrial.VBox7203.node_checks BoxTrial.VBox7203.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7203
/-- archive line 7203: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7203 : BoxMarginAt BoxTrial.VBox7203.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7203.whole_ok BoxTrial.VBox7203.node_checks (by decide +kernel)
theorem marginK_7203 : BoxMarginAt BoxTrial.VBox7203.target (floorOfK 4000 7203 BoxTrial.VBox7203.target) :=
  boxMarginAt_mono marginAt_7203 (by decide +kernel)
open private BoxTrial.VBox7206.whole_ok BoxTrial.VBox7206.node_checks BoxTrial.VBox7206.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7206
/-- archive line 7206: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7206 : BoxMarginAt BoxTrial.VBox7206.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7206.whole_ok BoxTrial.VBox7206.node_checks (by decide +kernel)
theorem marginK_7206 : BoxMarginAt BoxTrial.VBox7206.target (floorOfK 4000 7206 BoxTrial.VBox7206.target) :=
  boxMarginAt_mono marginAt_7206 (by decide +kernel)
open private BoxTrial.VBox7207.whole_ok BoxTrial.VBox7207.node_checks BoxTrial.VBox7207.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7207
/-- archive line 7207: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7207 : BoxMarginAt BoxTrial.VBox7207.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7207.whole_ok BoxTrial.VBox7207.node_checks (by decide +kernel)
theorem marginK_7207 : BoxMarginAt BoxTrial.VBox7207.target (floorOfK 4000 7207 BoxTrial.VBox7207.target) :=
  boxMarginAt_mono marginAt_7207 (by decide +kernel)
open private BoxTrial.VBox7209.whole_ok BoxTrial.VBox7209.node_checks BoxTrial.VBox7209.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7209
/-- archive line 7209: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7209 : BoxMarginAt BoxTrial.VBox7209.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7209.whole_ok BoxTrial.VBox7209.node_checks (by decide +kernel)
theorem marginK_7209 : BoxMarginAt BoxTrial.VBox7209.target (floorOfK 4000 7209 BoxTrial.VBox7209.target) :=
  boxMarginAt_mono marginAt_7209 (by decide +kernel)
end BoxTrial.VAt_c052
