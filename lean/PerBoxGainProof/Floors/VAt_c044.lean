import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6084
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6091
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6093
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6094
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6096
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6098
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6099
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6103
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6104
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6106
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6110
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6111
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6113
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6119
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6120
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6122
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6126
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6127
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6129
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6138
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6143
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6156
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6157
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6159
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6160
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6163
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6164
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6166
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6167
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6171
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6172
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6174
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6176
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6177
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6181
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6182
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6184
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6185
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6188
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6189
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6191
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6192
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6197
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6198
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6200
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6201
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6204
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6206
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6207
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6209
namespace BoxTrial.VAt_c044
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox6084.whole_ok BoxTrial.VBox6084.node_checks BoxTrial.VBox6084.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6084
/-- archive line 6084: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6084 : BoxMarginAt BoxTrial.VBox6084.target (47/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6084.whole_ok BoxTrial.VBox6084.node_checks (by decide +kernel)
theorem marginK_6084 : BoxMarginAt BoxTrial.VBox6084.target (floorOfK 4000 6084 BoxTrial.VBox6084.target) :=
  boxMarginAt_mono marginAt_6084 (by decide +kernel)
open private BoxTrial.VBox6091.whole_ok BoxTrial.VBox6091.node_checks BoxTrial.VBox6091.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6091
/-- archive line 6091: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6091 : BoxMarginAt BoxTrial.VBox6091.target (9/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6091.whole_ok BoxTrial.VBox6091.node_checks (by decide +kernel)
theorem marginK_6091 : BoxMarginAt BoxTrial.VBox6091.target (floorOfK 4000 6091 BoxTrial.VBox6091.target) :=
  boxMarginAt_mono marginAt_6091 (by decide +kernel)
open private BoxTrial.VBox6093.whole_ok BoxTrial.VBox6093.node_checks BoxTrial.VBox6093.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6093
/-- archive line 6093: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6093 : BoxMarginAt BoxTrial.VBox6093.target (43/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6093.whole_ok BoxTrial.VBox6093.node_checks (by decide +kernel)
theorem marginK_6093 : BoxMarginAt BoxTrial.VBox6093.target (floorOfK 4000 6093 BoxTrial.VBox6093.target) :=
  boxMarginAt_mono marginAt_6093 (by decide +kernel)
open private BoxTrial.VBox6094.whole_ok BoxTrial.VBox6094.node_checks BoxTrial.VBox6094.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6094
/-- archive line 6094: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6094 : BoxMarginAt BoxTrial.VBox6094.target (21/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6094.whole_ok BoxTrial.VBox6094.node_checks (by decide +kernel)
theorem marginK_6094 : BoxMarginAt BoxTrial.VBox6094.target (floorOfK 4000 6094 BoxTrial.VBox6094.target) :=
  boxMarginAt_mono marginAt_6094 (by decide +kernel)
open private BoxTrial.VBox6096.whole_ok BoxTrial.VBox6096.node_checks BoxTrial.VBox6096.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6096
/-- archive line 6096: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6096 : BoxMarginAt BoxTrial.VBox6096.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6096.whole_ok BoxTrial.VBox6096.node_checks (by decide +kernel)
theorem marginK_6096 : BoxMarginAt BoxTrial.VBox6096.target (floorOfK 4000 6096 BoxTrial.VBox6096.target) :=
  boxMarginAt_mono marginAt_6096 (by decide +kernel)
open private BoxTrial.VBox6098.whole_ok BoxTrial.VBox6098.node_checks BoxTrial.VBox6098.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6098
/-- archive line 6098: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6098 : BoxMarginAt BoxTrial.VBox6098.target (73/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6098.whole_ok BoxTrial.VBox6098.node_checks (by decide +kernel)
theorem marginK_6098 : BoxMarginAt BoxTrial.VBox6098.target (floorOfK 4000 6098 BoxTrial.VBox6098.target) :=
  boxMarginAt_mono marginAt_6098 (by decide +kernel)
open private BoxTrial.VBox6099.whole_ok BoxTrial.VBox6099.node_checks BoxTrial.VBox6099.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6099
/-- archive line 6099: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6099 : BoxMarginAt BoxTrial.VBox6099.target (9/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6099.whole_ok BoxTrial.VBox6099.node_checks (by decide +kernel)
theorem marginK_6099 : BoxMarginAt BoxTrial.VBox6099.target (floorOfK 4000 6099 BoxTrial.VBox6099.target) :=
  boxMarginAt_mono marginAt_6099 (by decide +kernel)
open private BoxTrial.VBox6103.whole_ok BoxTrial.VBox6103.node_checks BoxTrial.VBox6103.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6103
/-- archive line 6103: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6103 : BoxMarginAt BoxTrial.VBox6103.target (81/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6103.whole_ok BoxTrial.VBox6103.node_checks (by decide +kernel)
theorem marginK_6103 : BoxMarginAt BoxTrial.VBox6103.target (floorOfK 4000 6103 BoxTrial.VBox6103.target) :=
  boxMarginAt_mono marginAt_6103 (by decide +kernel)
open private BoxTrial.VBox6104.whole_ok BoxTrial.VBox6104.node_checks BoxTrial.VBox6104.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6104
/-- archive line 6104: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6104 : BoxMarginAt BoxTrial.VBox6104.target (39/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6104.whole_ok BoxTrial.VBox6104.node_checks (by decide +kernel)
theorem marginK_6104 : BoxMarginAt BoxTrial.VBox6104.target (floorOfK 4000 6104 BoxTrial.VBox6104.target) :=
  boxMarginAt_mono marginAt_6104 (by decide +kernel)
open private BoxTrial.VBox6106.whole_ok BoxTrial.VBox6106.node_checks BoxTrial.VBox6106.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6106
/-- archive line 6106: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6106 : BoxMarginAt BoxTrial.VBox6106.target (41/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6106.whole_ok BoxTrial.VBox6106.node_checks (by decide +kernel)
theorem marginK_6106 : BoxMarginAt BoxTrial.VBox6106.target (floorOfK 4000 6106 BoxTrial.VBox6106.target) :=
  boxMarginAt_mono marginAt_6106 (by decide +kernel)
open private BoxTrial.VBox6110.whole_ok BoxTrial.VBox6110.node_checks BoxTrial.VBox6110.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6110
/-- archive line 6110: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6110 : BoxMarginAt BoxTrial.VBox6110.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6110.whole_ok BoxTrial.VBox6110.node_checks (by decide +kernel)
theorem marginK_6110 : BoxMarginAt BoxTrial.VBox6110.target (floorOfK 4000 6110 BoxTrial.VBox6110.target) :=
  boxMarginAt_mono marginAt_6110 (by decide +kernel)
open private BoxTrial.VBox6111.whole_ok BoxTrial.VBox6111.node_checks BoxTrial.VBox6111.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6111
/-- archive line 6111: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6111 : BoxMarginAt BoxTrial.VBox6111.target (67/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6111.whole_ok BoxTrial.VBox6111.node_checks (by decide +kernel)
theorem marginK_6111 : BoxMarginAt BoxTrial.VBox6111.target (floorOfK 4000 6111 BoxTrial.VBox6111.target) :=
  boxMarginAt_mono marginAt_6111 (by decide +kernel)
open private BoxTrial.VBox6113.whole_ok BoxTrial.VBox6113.node_checks BoxTrial.VBox6113.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6113
/-- archive line 6113: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6113 : BoxMarginAt BoxTrial.VBox6113.target (7/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6113.whole_ok BoxTrial.VBox6113.node_checks (by decide +kernel)
theorem marginK_6113 : BoxMarginAt BoxTrial.VBox6113.target (floorOfK 4000 6113 BoxTrial.VBox6113.target) :=
  boxMarginAt_mono marginAt_6113 (by decide +kernel)
open private BoxTrial.VBox6119.whole_ok BoxTrial.VBox6119.node_checks BoxTrial.VBox6119.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6119
/-- archive line 6119: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6119 : BoxMarginAt BoxTrial.VBox6119.target (41/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6119.whole_ok BoxTrial.VBox6119.node_checks (by decide +kernel)
theorem marginK_6119 : BoxMarginAt BoxTrial.VBox6119.target (floorOfK 4000 6119 BoxTrial.VBox6119.target) :=
  boxMarginAt_mono marginAt_6119 (by decide +kernel)
open private BoxTrial.VBox6120.whole_ok BoxTrial.VBox6120.node_checks BoxTrial.VBox6120.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6120
/-- archive line 6120: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6120 : BoxMarginAt BoxTrial.VBox6120.target (79/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6120.whole_ok BoxTrial.VBox6120.node_checks (by decide +kernel)
theorem marginK_6120 : BoxMarginAt BoxTrial.VBox6120.target (floorOfK 4000 6120 BoxTrial.VBox6120.target) :=
  boxMarginAt_mono marginAt_6120 (by decide +kernel)
open private BoxTrial.VBox6122.whole_ok BoxTrial.VBox6122.node_checks BoxTrial.VBox6122.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6122
/-- archive line 6122: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6122 : BoxMarginAt BoxTrial.VBox6122.target (41/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6122.whole_ok BoxTrial.VBox6122.node_checks (by decide +kernel)
theorem marginK_6122 : BoxMarginAt BoxTrial.VBox6122.target (floorOfK 4000 6122 BoxTrial.VBox6122.target) :=
  boxMarginAt_mono marginAt_6122 (by decide +kernel)
open private BoxTrial.VBox6126.whole_ok BoxTrial.VBox6126.node_checks BoxTrial.VBox6126.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6126
/-- archive line 6126: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6126 : BoxMarginAt BoxTrial.VBox6126.target (7/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6126.whole_ok BoxTrial.VBox6126.node_checks (by decide +kernel)
theorem marginK_6126 : BoxMarginAt BoxTrial.VBox6126.target (floorOfK 4000 6126 BoxTrial.VBox6126.target) :=
  boxMarginAt_mono marginAt_6126 (by decide +kernel)
open private BoxTrial.VBox6127.whole_ok BoxTrial.VBox6127.node_checks BoxTrial.VBox6127.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6127
/-- archive line 6127: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6127 : BoxMarginAt BoxTrial.VBox6127.target (33/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6127.whole_ok BoxTrial.VBox6127.node_checks (by decide +kernel)
theorem marginK_6127 : BoxMarginAt BoxTrial.VBox6127.target (floorOfK 4000 6127 BoxTrial.VBox6127.target) :=
  boxMarginAt_mono marginAt_6127 (by decide +kernel)
open private BoxTrial.VBox6129.whole_ok BoxTrial.VBox6129.node_checks BoxTrial.VBox6129.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6129
/-- archive line 6129: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6129 : BoxMarginAt BoxTrial.VBox6129.target (7/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6129.whole_ok BoxTrial.VBox6129.node_checks (by decide +kernel)
theorem marginK_6129 : BoxMarginAt BoxTrial.VBox6129.target (floorOfK 4000 6129 BoxTrial.VBox6129.target) :=
  boxMarginAt_mono marginAt_6129 (by decide +kernel)
open private BoxTrial.VBox6138.whole_ok BoxTrial.VBox6138.node_checks BoxTrial.VBox6138.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6138
/-- archive line 6138: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6138 : BoxMarginAt BoxTrial.VBox6138.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox6138.whole_ok BoxTrial.VBox6138.node_checks (by decide +kernel)
theorem marginK_6138 : BoxMarginAt BoxTrial.VBox6138.target (floorOfK 4000 6138 BoxTrial.VBox6138.target) :=
  boxMarginAt_mono marginAt_6138 (by decide +kernel)
open private BoxTrial.VBox6143.whole_ok BoxTrial.VBox6143.node_checks BoxTrial.VBox6143.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6143
/-- archive line 6143: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6143 : BoxMarginAt BoxTrial.VBox6143.target (89/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6143.whole_ok BoxTrial.VBox6143.node_checks (by decide +kernel)
theorem marginK_6143 : BoxMarginAt BoxTrial.VBox6143.target (floorOfK 4000 6143 BoxTrial.VBox6143.target) :=
  boxMarginAt_mono marginAt_6143 (by decide +kernel)
open private BoxTrial.VBox6156.whole_ok BoxTrial.VBox6156.node_checks BoxTrial.VBox6156.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6156
/-- archive line 6156: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6156 : BoxMarginAt BoxTrial.VBox6156.target (31/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6156.whole_ok BoxTrial.VBox6156.node_checks (by decide +kernel)
theorem marginK_6156 : BoxMarginAt BoxTrial.VBox6156.target (floorOfK 4000 6156 BoxTrial.VBox6156.target) :=
  boxMarginAt_mono marginAt_6156 (by decide +kernel)
open private BoxTrial.VBox6157.whole_ok BoxTrial.VBox6157.node_checks BoxTrial.VBox6157.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6157
/-- archive line 6157: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6157 : BoxMarginAt BoxTrial.VBox6157.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6157.whole_ok BoxTrial.VBox6157.node_checks (by decide +kernel)
theorem marginK_6157 : BoxMarginAt BoxTrial.VBox6157.target (floorOfK 4000 6157 BoxTrial.VBox6157.target) :=
  boxMarginAt_mono marginAt_6157 (by decide +kernel)
open private BoxTrial.VBox6159.whole_ok BoxTrial.VBox6159.node_checks BoxTrial.VBox6159.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6159
/-- archive line 6159: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6159 : BoxMarginAt BoxTrial.VBox6159.target (29/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6159.whole_ok BoxTrial.VBox6159.node_checks (by decide +kernel)
theorem marginK_6159 : BoxMarginAt BoxTrial.VBox6159.target (floorOfK 4000 6159 BoxTrial.VBox6159.target) :=
  boxMarginAt_mono marginAt_6159 (by decide +kernel)
open private BoxTrial.VBox6160.whole_ok BoxTrial.VBox6160.node_checks BoxTrial.VBox6160.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6160
/-- archive line 6160: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6160 : BoxMarginAt BoxTrial.VBox6160.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6160.whole_ok BoxTrial.VBox6160.node_checks (by decide +kernel)
theorem marginK_6160 : BoxMarginAt BoxTrial.VBox6160.target (floorOfK 4000 6160 BoxTrial.VBox6160.target) :=
  boxMarginAt_mono marginAt_6160 (by decide +kernel)
open private BoxTrial.VBox6163.whole_ok BoxTrial.VBox6163.node_checks BoxTrial.VBox6163.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6163
/-- archive line 6163: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6163 : BoxMarginAt BoxTrial.VBox6163.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6163.whole_ok BoxTrial.VBox6163.node_checks (by decide +kernel)
theorem marginK_6163 : BoxMarginAt BoxTrial.VBox6163.target (floorOfK 4000 6163 BoxTrial.VBox6163.target) :=
  boxMarginAt_mono marginAt_6163 (by decide +kernel)
open private BoxTrial.VBox6164.whole_ok BoxTrial.VBox6164.node_checks BoxTrial.VBox6164.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6164
/-- archive line 6164: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6164 : BoxMarginAt BoxTrial.VBox6164.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6164.whole_ok BoxTrial.VBox6164.node_checks (by decide +kernel)
theorem marginK_6164 : BoxMarginAt BoxTrial.VBox6164.target (floorOfK 4000 6164 BoxTrial.VBox6164.target) :=
  boxMarginAt_mono marginAt_6164 (by decide +kernel)
open private BoxTrial.VBox6166.whole_ok BoxTrial.VBox6166.node_checks BoxTrial.VBox6166.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6166
/-- archive line 6166: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6166 : BoxMarginAt BoxTrial.VBox6166.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6166.whole_ok BoxTrial.VBox6166.node_checks (by decide +kernel)
theorem marginK_6166 : BoxMarginAt BoxTrial.VBox6166.target (floorOfK 4000 6166 BoxTrial.VBox6166.target) :=
  boxMarginAt_mono marginAt_6166 (by decide +kernel)
open private BoxTrial.VBox6167.whole_ok BoxTrial.VBox6167.node_checks BoxTrial.VBox6167.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6167
/-- archive line 6167: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6167 : BoxMarginAt BoxTrial.VBox6167.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox6167.whole_ok BoxTrial.VBox6167.node_checks (by decide +kernel)
theorem marginK_6167 : BoxMarginAt BoxTrial.VBox6167.target (floorOfK 4000 6167 BoxTrial.VBox6167.target) :=
  boxMarginAt_mono marginAt_6167 (by decide +kernel)
open private BoxTrial.VBox6171.whole_ok BoxTrial.VBox6171.node_checks BoxTrial.VBox6171.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6171
/-- archive line 6171: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6171 : BoxMarginAt BoxTrial.VBox6171.target (3/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6171.whole_ok BoxTrial.VBox6171.node_checks (by decide +kernel)
theorem marginK_6171 : BoxMarginAt BoxTrial.VBox6171.target (floorOfK 4000 6171 BoxTrial.VBox6171.target) :=
  boxMarginAt_mono marginAt_6171 (by decide +kernel)
open private BoxTrial.VBox6172.whole_ok BoxTrial.VBox6172.node_checks BoxTrial.VBox6172.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6172
/-- archive line 6172: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6172 : BoxMarginAt BoxTrial.VBox6172.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6172.whole_ok BoxTrial.VBox6172.node_checks (by decide +kernel)
theorem marginK_6172 : BoxMarginAt BoxTrial.VBox6172.target (floorOfK 4000 6172 BoxTrial.VBox6172.target) :=
  boxMarginAt_mono marginAt_6172 (by decide +kernel)
open private BoxTrial.VBox6174.whole_ok BoxTrial.VBox6174.node_checks BoxTrial.VBox6174.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6174
/-- archive line 6174: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6174 : BoxMarginAt BoxTrial.VBox6174.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6174.whole_ok BoxTrial.VBox6174.node_checks (by decide +kernel)
theorem marginK_6174 : BoxMarginAt BoxTrial.VBox6174.target (floorOfK 4000 6174 BoxTrial.VBox6174.target) :=
  boxMarginAt_mono marginAt_6174 (by decide +kernel)
open private BoxTrial.VBox6176.whole_ok BoxTrial.VBox6176.node_checks BoxTrial.VBox6176.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6176
/-- archive line 6176: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6176 : BoxMarginAt BoxTrial.VBox6176.target (3/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6176.whole_ok BoxTrial.VBox6176.node_checks (by decide +kernel)
theorem marginK_6176 : BoxMarginAt BoxTrial.VBox6176.target (floorOfK 4000 6176 BoxTrial.VBox6176.target) :=
  boxMarginAt_mono marginAt_6176 (by decide +kernel)
open private BoxTrial.VBox6177.whole_ok BoxTrial.VBox6177.node_checks BoxTrial.VBox6177.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6177
/-- archive line 6177: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6177 : BoxMarginAt BoxTrial.VBox6177.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6177.whole_ok BoxTrial.VBox6177.node_checks (by decide +kernel)
theorem marginK_6177 : BoxMarginAt BoxTrial.VBox6177.target (floorOfK 4000 6177 BoxTrial.VBox6177.target) :=
  boxMarginAt_mono marginAt_6177 (by decide +kernel)
open private BoxTrial.VBox6181.whole_ok BoxTrial.VBox6181.node_checks BoxTrial.VBox6181.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6181
/-- archive line 6181: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6181 : BoxMarginAt BoxTrial.VBox6181.target (4/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6181.whole_ok BoxTrial.VBox6181.node_checks (by decide +kernel)
theorem marginK_6181 : BoxMarginAt BoxTrial.VBox6181.target (floorOfK 4000 6181 BoxTrial.VBox6181.target) :=
  boxMarginAt_mono marginAt_6181 (by decide +kernel)
open private BoxTrial.VBox6182.whole_ok BoxTrial.VBox6182.node_checks BoxTrial.VBox6182.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6182
/-- archive line 6182: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6182 : BoxMarginAt BoxTrial.VBox6182.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6182.whole_ok BoxTrial.VBox6182.node_checks (by decide +kernel)
theorem marginK_6182 : BoxMarginAt BoxTrial.VBox6182.target (floorOfK 4000 6182 BoxTrial.VBox6182.target) :=
  boxMarginAt_mono marginAt_6182 (by decide +kernel)
open private BoxTrial.VBox6184.whole_ok BoxTrial.VBox6184.node_checks BoxTrial.VBox6184.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6184
/-- archive line 6184: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6184 : BoxMarginAt BoxTrial.VBox6184.target (4/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6184.whole_ok BoxTrial.VBox6184.node_checks (by decide +kernel)
theorem marginK_6184 : BoxMarginAt BoxTrial.VBox6184.target (floorOfK 4000 6184 BoxTrial.VBox6184.target) :=
  boxMarginAt_mono marginAt_6184 (by decide +kernel)
open private BoxTrial.VBox6185.whole_ok BoxTrial.VBox6185.node_checks BoxTrial.VBox6185.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6185
/-- archive line 6185: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6185 : BoxMarginAt BoxTrial.VBox6185.target (3/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6185.whole_ok BoxTrial.VBox6185.node_checks (by decide +kernel)
theorem marginK_6185 : BoxMarginAt BoxTrial.VBox6185.target (floorOfK 4000 6185 BoxTrial.VBox6185.target) :=
  boxMarginAt_mono marginAt_6185 (by decide +kernel)
open private BoxTrial.VBox6188.whole_ok BoxTrial.VBox6188.node_checks BoxTrial.VBox6188.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6188
/-- archive line 6188: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6188 : BoxMarginAt BoxTrial.VBox6188.target (3/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6188.whole_ok BoxTrial.VBox6188.node_checks (by decide +kernel)
theorem marginK_6188 : BoxMarginAt BoxTrial.VBox6188.target (floorOfK 4000 6188 BoxTrial.VBox6188.target) :=
  boxMarginAt_mono marginAt_6188 (by decide +kernel)
open private BoxTrial.VBox6189.whole_ok BoxTrial.VBox6189.node_checks BoxTrial.VBox6189.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6189
/-- archive line 6189: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6189 : BoxMarginAt BoxTrial.VBox6189.target (7/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6189.whole_ok BoxTrial.VBox6189.node_checks (by decide +kernel)
theorem marginK_6189 : BoxMarginAt BoxTrial.VBox6189.target (floorOfK 4000 6189 BoxTrial.VBox6189.target) :=
  boxMarginAt_mono marginAt_6189 (by decide +kernel)
open private BoxTrial.VBox6191.whole_ok BoxTrial.VBox6191.node_checks BoxTrial.VBox6191.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6191
/-- archive line 6191: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6191 : BoxMarginAt BoxTrial.VBox6191.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6191.whole_ok BoxTrial.VBox6191.node_checks (by decide +kernel)
theorem marginK_6191 : BoxMarginAt BoxTrial.VBox6191.target (floorOfK 4000 6191 BoxTrial.VBox6191.target) :=
  boxMarginAt_mono marginAt_6191 (by decide +kernel)
open private BoxTrial.VBox6192.whole_ok BoxTrial.VBox6192.node_checks BoxTrial.VBox6192.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6192
/-- archive line 6192: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6192 : BoxMarginAt BoxTrial.VBox6192.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6192.whole_ok BoxTrial.VBox6192.node_checks (by decide +kernel)
theorem marginK_6192 : BoxMarginAt BoxTrial.VBox6192.target (floorOfK 4000 6192 BoxTrial.VBox6192.target) :=
  boxMarginAt_mono marginAt_6192 (by decide +kernel)
open private BoxTrial.VBox6197.whole_ok BoxTrial.VBox6197.node_checks BoxTrial.VBox6197.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6197
/-- archive line 6197: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6197 : BoxMarginAt BoxTrial.VBox6197.target (3/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6197.whole_ok BoxTrial.VBox6197.node_checks (by decide +kernel)
theorem marginK_6197 : BoxMarginAt BoxTrial.VBox6197.target (floorOfK 4000 6197 BoxTrial.VBox6197.target) :=
  boxMarginAt_mono marginAt_6197 (by decide +kernel)
open private BoxTrial.VBox6198.whole_ok BoxTrial.VBox6198.node_checks BoxTrial.VBox6198.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6198
/-- archive line 6198: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6198 : BoxMarginAt BoxTrial.VBox6198.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6198.whole_ok BoxTrial.VBox6198.node_checks (by decide +kernel)
theorem marginK_6198 : BoxMarginAt BoxTrial.VBox6198.target (floorOfK 4000 6198 BoxTrial.VBox6198.target) :=
  boxMarginAt_mono marginAt_6198 (by decide +kernel)
open private BoxTrial.VBox6200.whole_ok BoxTrial.VBox6200.node_checks BoxTrial.VBox6200.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6200
/-- archive line 6200: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6200 : BoxMarginAt BoxTrial.VBox6200.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6200.whole_ok BoxTrial.VBox6200.node_checks (by decide +kernel)
theorem marginK_6200 : BoxMarginAt BoxTrial.VBox6200.target (floorOfK 4000 6200 BoxTrial.VBox6200.target) :=
  boxMarginAt_mono marginAt_6200 (by decide +kernel)
open private BoxTrial.VBox6201.whole_ok BoxTrial.VBox6201.node_checks BoxTrial.VBox6201.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6201
/-- archive line 6201: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6201 : BoxMarginAt BoxTrial.VBox6201.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6201.whole_ok BoxTrial.VBox6201.node_checks (by decide +kernel)
theorem marginK_6201 : BoxMarginAt BoxTrial.VBox6201.target (floorOfK 4000 6201 BoxTrial.VBox6201.target) :=
  boxMarginAt_mono marginAt_6201 (by decide +kernel)
open private BoxTrial.VBox6204.whole_ok BoxTrial.VBox6204.node_checks BoxTrial.VBox6204.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6204
/-- archive line 6204: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6204 : BoxMarginAt BoxTrial.VBox6204.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6204.whole_ok BoxTrial.VBox6204.node_checks (by decide +kernel)
theorem marginK_6204 : BoxMarginAt BoxTrial.VBox6204.target (floorOfK 4000 6204 BoxTrial.VBox6204.target) :=
  boxMarginAt_mono marginAt_6204 (by decide +kernel)
open private BoxTrial.VBox6206.whole_ok BoxTrial.VBox6206.node_checks BoxTrial.VBox6206.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6206
/-- archive line 6206: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6206 : BoxMarginAt BoxTrial.VBox6206.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6206.whole_ok BoxTrial.VBox6206.node_checks (by decide +kernel)
theorem marginK_6206 : BoxMarginAt BoxTrial.VBox6206.target (floorOfK 4000 6206 BoxTrial.VBox6206.target) :=
  boxMarginAt_mono marginAt_6206 (by decide +kernel)
open private BoxTrial.VBox6207.whole_ok BoxTrial.VBox6207.node_checks BoxTrial.VBox6207.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6207
/-- archive line 6207: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6207 : BoxMarginAt BoxTrial.VBox6207.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6207.whole_ok BoxTrial.VBox6207.node_checks (by decide +kernel)
theorem marginK_6207 : BoxMarginAt BoxTrial.VBox6207.target (floorOfK 4000 6207 BoxTrial.VBox6207.target) :=
  boxMarginAt_mono marginAt_6207 (by decide +kernel)
open private BoxTrial.VBox6209.whole_ok BoxTrial.VBox6209.node_checks BoxTrial.VBox6209.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6209
/-- archive line 6209: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6209 : BoxMarginAt BoxTrial.VBox6209.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6209.whole_ok BoxTrial.VBox6209.node_checks (by decide +kernel)
theorem marginK_6209 : BoxMarginAt BoxTrial.VBox6209.target (floorOfK 4000 6209 BoxTrial.VBox6209.target) :=
  boxMarginAt_mono marginAt_6209 (by decide +kernel)
end BoxTrial.VAt_c044
