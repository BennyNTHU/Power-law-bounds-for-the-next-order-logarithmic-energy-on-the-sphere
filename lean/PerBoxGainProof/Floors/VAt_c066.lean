import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9130
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9131
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9133
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9134
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9138
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9139
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9141
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9142
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9145
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9146
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9148
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9149
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9154
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9156
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9157
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9159
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9161
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9163
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9164
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9167
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9169
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9171
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9172
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9174
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9177
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9178
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9180
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9181
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9186
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9187
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9189
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9194
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9201
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9202
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9211
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9212
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9214
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9218
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9219
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9221
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9230
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9231
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9234
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9239
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9252
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9254
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9255
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9258
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9259
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9261
namespace BoxTrial.VAt_c066
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox9130.whole_ok BoxTrial.VBox9130.node_checks BoxTrial.VBox9130.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9130
/-- archive line 9130: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9130 : BoxMarginAt BoxTrial.VBox9130.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9130.whole_ok BoxTrial.VBox9130.node_checks (by decide +kernel)
theorem marginK_9130 : BoxMarginAt BoxTrial.VBox9130.target (floorOfK 4000 9130 BoxTrial.VBox9130.target) :=
  boxMarginAt_mono marginAt_9130 (by decide +kernel)
open private BoxTrial.VBox9131.whole_ok BoxTrial.VBox9131.node_checks BoxTrial.VBox9131.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9131
/-- archive line 9131: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9131 : BoxMarginAt BoxTrial.VBox9131.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9131.whole_ok BoxTrial.VBox9131.node_checks (by decide +kernel)
theorem marginK_9131 : BoxMarginAt BoxTrial.VBox9131.target (floorOfK 4000 9131 BoxTrial.VBox9131.target) :=
  boxMarginAt_mono marginAt_9131 (by decide +kernel)
open private BoxTrial.VBox9133.whole_ok BoxTrial.VBox9133.node_checks BoxTrial.VBox9133.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9133
/-- archive line 9133: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9133 : BoxMarginAt BoxTrial.VBox9133.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9133.whole_ok BoxTrial.VBox9133.node_checks (by decide +kernel)
theorem marginK_9133 : BoxMarginAt BoxTrial.VBox9133.target (floorOfK 4000 9133 BoxTrial.VBox9133.target) :=
  boxMarginAt_mono marginAt_9133 (by decide +kernel)
open private BoxTrial.VBox9134.whole_ok BoxTrial.VBox9134.node_checks BoxTrial.VBox9134.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9134
/-- archive line 9134: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9134 : BoxMarginAt BoxTrial.VBox9134.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9134.whole_ok BoxTrial.VBox9134.node_checks (by decide +kernel)
theorem marginK_9134 : BoxMarginAt BoxTrial.VBox9134.target (floorOfK 4000 9134 BoxTrial.VBox9134.target) :=
  boxMarginAt_mono marginAt_9134 (by decide +kernel)
open private BoxTrial.VBox9138.whole_ok BoxTrial.VBox9138.node_checks BoxTrial.VBox9138.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9138
/-- archive line 9138: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9138 : BoxMarginAt BoxTrial.VBox9138.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9138.whole_ok BoxTrial.VBox9138.node_checks (by decide +kernel)
theorem marginK_9138 : BoxMarginAt BoxTrial.VBox9138.target (floorOfK 4000 9138 BoxTrial.VBox9138.target) :=
  boxMarginAt_mono marginAt_9138 (by decide +kernel)
open private BoxTrial.VBox9139.whole_ok BoxTrial.VBox9139.node_checks BoxTrial.VBox9139.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9139
/-- archive line 9139: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9139 : BoxMarginAt BoxTrial.VBox9139.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9139.whole_ok BoxTrial.VBox9139.node_checks (by decide +kernel)
theorem marginK_9139 : BoxMarginAt BoxTrial.VBox9139.target (floorOfK 4000 9139 BoxTrial.VBox9139.target) :=
  boxMarginAt_mono marginAt_9139 (by decide +kernel)
open private BoxTrial.VBox9141.whole_ok BoxTrial.VBox9141.node_checks BoxTrial.VBox9141.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9141
/-- archive line 9141: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9141 : BoxMarginAt BoxTrial.VBox9141.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9141.whole_ok BoxTrial.VBox9141.node_checks (by decide +kernel)
theorem marginK_9141 : BoxMarginAt BoxTrial.VBox9141.target (floorOfK 4000 9141 BoxTrial.VBox9141.target) :=
  boxMarginAt_mono marginAt_9141 (by decide +kernel)
open private BoxTrial.VBox9142.whole_ok BoxTrial.VBox9142.node_checks BoxTrial.VBox9142.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9142
/-- archive line 9142: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9142 : BoxMarginAt BoxTrial.VBox9142.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9142.whole_ok BoxTrial.VBox9142.node_checks (by decide +kernel)
theorem marginK_9142 : BoxMarginAt BoxTrial.VBox9142.target (floorOfK 4000 9142 BoxTrial.VBox9142.target) :=
  boxMarginAt_mono marginAt_9142 (by decide +kernel)
open private BoxTrial.VBox9145.whole_ok BoxTrial.VBox9145.node_checks BoxTrial.VBox9145.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9145
/-- archive line 9145: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9145 : BoxMarginAt BoxTrial.VBox9145.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9145.whole_ok BoxTrial.VBox9145.node_checks (by decide +kernel)
theorem marginK_9145 : BoxMarginAt BoxTrial.VBox9145.target (floorOfK 4000 9145 BoxTrial.VBox9145.target) :=
  boxMarginAt_mono marginAt_9145 (by decide +kernel)
open private BoxTrial.VBox9146.whole_ok BoxTrial.VBox9146.node_checks BoxTrial.VBox9146.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9146
/-- archive line 9146: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9146 : BoxMarginAt BoxTrial.VBox9146.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9146.whole_ok BoxTrial.VBox9146.node_checks (by decide +kernel)
theorem marginK_9146 : BoxMarginAt BoxTrial.VBox9146.target (floorOfK 4000 9146 BoxTrial.VBox9146.target) :=
  boxMarginAt_mono marginAt_9146 (by decide +kernel)
open private BoxTrial.VBox9148.whole_ok BoxTrial.VBox9148.node_checks BoxTrial.VBox9148.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9148
/-- archive line 9148: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9148 : BoxMarginAt BoxTrial.VBox9148.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9148.whole_ok BoxTrial.VBox9148.node_checks (by decide +kernel)
theorem marginK_9148 : BoxMarginAt BoxTrial.VBox9148.target (floorOfK 4000 9148 BoxTrial.VBox9148.target) :=
  boxMarginAt_mono marginAt_9148 (by decide +kernel)
open private BoxTrial.VBox9149.whole_ok BoxTrial.VBox9149.node_checks BoxTrial.VBox9149.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9149
/-- archive line 9149: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9149 : BoxMarginAt BoxTrial.VBox9149.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9149.whole_ok BoxTrial.VBox9149.node_checks (by decide +kernel)
theorem marginK_9149 : BoxMarginAt BoxTrial.VBox9149.target (floorOfK 4000 9149 BoxTrial.VBox9149.target) :=
  boxMarginAt_mono marginAt_9149 (by decide +kernel)
open private BoxTrial.VBox9154.whole_ok BoxTrial.VBox9154.node_checks BoxTrial.VBox9154.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9154
/-- archive line 9154: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9154 : BoxMarginAt BoxTrial.VBox9154.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox9154.whole_ok BoxTrial.VBox9154.node_checks (by decide +kernel)
theorem marginK_9154 : BoxMarginAt BoxTrial.VBox9154.target (floorOfK 4000 9154 BoxTrial.VBox9154.target) :=
  boxMarginAt_mono marginAt_9154 (by decide +kernel)
open private BoxTrial.VBox9156.whole_ok BoxTrial.VBox9156.node_checks BoxTrial.VBox9156.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9156
/-- archive line 9156: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9156 : BoxMarginAt BoxTrial.VBox9156.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9156.whole_ok BoxTrial.VBox9156.node_checks (by decide +kernel)
theorem marginK_9156 : BoxMarginAt BoxTrial.VBox9156.target (floorOfK 4000 9156 BoxTrial.VBox9156.target) :=
  boxMarginAt_mono marginAt_9156 (by decide +kernel)
open private BoxTrial.VBox9157.whole_ok BoxTrial.VBox9157.node_checks BoxTrial.VBox9157.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9157
/-- archive line 9157: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9157 : BoxMarginAt BoxTrial.VBox9157.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9157.whole_ok BoxTrial.VBox9157.node_checks (by decide +kernel)
theorem marginK_9157 : BoxMarginAt BoxTrial.VBox9157.target (floorOfK 4000 9157 BoxTrial.VBox9157.target) :=
  boxMarginAt_mono marginAt_9157 (by decide +kernel)
open private BoxTrial.VBox9159.whole_ok BoxTrial.VBox9159.node_checks BoxTrial.VBox9159.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9159
/-- archive line 9159: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9159 : BoxMarginAt BoxTrial.VBox9159.target (49/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9159.whole_ok BoxTrial.VBox9159.node_checks (by decide +kernel)
theorem marginK_9159 : BoxMarginAt BoxTrial.VBox9159.target (floorOfK 4000 9159 BoxTrial.VBox9159.target) :=
  boxMarginAt_mono marginAt_9159 (by decide +kernel)
open private BoxTrial.VBox9161.whole_ok BoxTrial.VBox9161.node_checks BoxTrial.VBox9161.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9161
/-- archive line 9161: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9161 : BoxMarginAt BoxTrial.VBox9161.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9161.whole_ok BoxTrial.VBox9161.node_checks (by decide +kernel)
theorem marginK_9161 : BoxMarginAt BoxTrial.VBox9161.target (floorOfK 4000 9161 BoxTrial.VBox9161.target) :=
  boxMarginAt_mono marginAt_9161 (by decide +kernel)
open private BoxTrial.VBox9163.whole_ok BoxTrial.VBox9163.node_checks BoxTrial.VBox9163.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9163
/-- archive line 9163: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9163 : BoxMarginAt BoxTrial.VBox9163.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9163.whole_ok BoxTrial.VBox9163.node_checks (by decide +kernel)
theorem marginK_9163 : BoxMarginAt BoxTrial.VBox9163.target (floorOfK 4000 9163 BoxTrial.VBox9163.target) :=
  boxMarginAt_mono marginAt_9163 (by decide +kernel)
open private BoxTrial.VBox9164.whole_ok BoxTrial.VBox9164.node_checks BoxTrial.VBox9164.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9164
/-- archive line 9164: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9164 : BoxMarginAt BoxTrial.VBox9164.target (47/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9164.whole_ok BoxTrial.VBox9164.node_checks (by decide +kernel)
theorem marginK_9164 : BoxMarginAt BoxTrial.VBox9164.target (floorOfK 4000 9164 BoxTrial.VBox9164.target) :=
  boxMarginAt_mono marginAt_9164 (by decide +kernel)
open private BoxTrial.VBox9167.whole_ok BoxTrial.VBox9167.node_checks BoxTrial.VBox9167.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9167
/-- archive line 9167: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9167 : BoxMarginAt BoxTrial.VBox9167.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9167.whole_ok BoxTrial.VBox9167.node_checks (by decide +kernel)
theorem marginK_9167 : BoxMarginAt BoxTrial.VBox9167.target (floorOfK 4000 9167 BoxTrial.VBox9167.target) :=
  boxMarginAt_mono marginAt_9167 (by decide +kernel)
open private BoxTrial.VBox9169.whole_ok BoxTrial.VBox9169.node_checks BoxTrial.VBox9169.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9169
/-- archive line 9169: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9169 : BoxMarginAt BoxTrial.VBox9169.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9169.whole_ok BoxTrial.VBox9169.node_checks (by decide +kernel)
theorem marginK_9169 : BoxMarginAt BoxTrial.VBox9169.target (floorOfK 4000 9169 BoxTrial.VBox9169.target) :=
  boxMarginAt_mono marginAt_9169 (by decide +kernel)
open private BoxTrial.VBox9171.whole_ok BoxTrial.VBox9171.node_checks BoxTrial.VBox9171.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9171
/-- archive line 9171: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9171 : BoxMarginAt BoxTrial.VBox9171.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9171.whole_ok BoxTrial.VBox9171.node_checks (by decide +kernel)
theorem marginK_9171 : BoxMarginAt BoxTrial.VBox9171.target (floorOfK 4000 9171 BoxTrial.VBox9171.target) :=
  boxMarginAt_mono marginAt_9171 (by decide +kernel)
open private BoxTrial.VBox9172.whole_ok BoxTrial.VBox9172.node_checks BoxTrial.VBox9172.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9172
/-- archive line 9172: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9172 : BoxMarginAt BoxTrial.VBox9172.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9172.whole_ok BoxTrial.VBox9172.node_checks (by decide +kernel)
theorem marginK_9172 : BoxMarginAt BoxTrial.VBox9172.target (floorOfK 4000 9172 BoxTrial.VBox9172.target) :=
  boxMarginAt_mono marginAt_9172 (by decide +kernel)
open private BoxTrial.VBox9174.whole_ok BoxTrial.VBox9174.node_checks BoxTrial.VBox9174.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9174
/-- archive line 9174: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9174 : BoxMarginAt BoxTrial.VBox9174.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9174.whole_ok BoxTrial.VBox9174.node_checks (by decide +kernel)
theorem marginK_9174 : BoxMarginAt BoxTrial.VBox9174.target (floorOfK 4000 9174 BoxTrial.VBox9174.target) :=
  boxMarginAt_mono marginAt_9174 (by decide +kernel)
open private BoxTrial.VBox9177.whole_ok BoxTrial.VBox9177.node_checks BoxTrial.VBox9177.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9177
/-- archive line 9177: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9177 : BoxMarginAt BoxTrial.VBox9177.target (99/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9177.whole_ok BoxTrial.VBox9177.node_checks (by decide +kernel)
theorem marginK_9177 : BoxMarginAt BoxTrial.VBox9177.target (floorOfK 4000 9177 BoxTrial.VBox9177.target) :=
  boxMarginAt_mono marginAt_9177 (by decide +kernel)
open private BoxTrial.VBox9178.whole_ok BoxTrial.VBox9178.node_checks BoxTrial.VBox9178.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9178
/-- archive line 9178: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9178 : BoxMarginAt BoxTrial.VBox9178.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9178.whole_ok BoxTrial.VBox9178.node_checks (by decide +kernel)
theorem marginK_9178 : BoxMarginAt BoxTrial.VBox9178.target (floorOfK 4000 9178 BoxTrial.VBox9178.target) :=
  boxMarginAt_mono marginAt_9178 (by decide +kernel)
open private BoxTrial.VBox9180.whole_ok BoxTrial.VBox9180.node_checks BoxTrial.VBox9180.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9180
/-- archive line 9180: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9180 : BoxMarginAt BoxTrial.VBox9180.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9180.whole_ok BoxTrial.VBox9180.node_checks (by decide +kernel)
theorem marginK_9180 : BoxMarginAt BoxTrial.VBox9180.target (floorOfK 4000 9180 BoxTrial.VBox9180.target) :=
  boxMarginAt_mono marginAt_9180 (by decide +kernel)
open private BoxTrial.VBox9181.whole_ok BoxTrial.VBox9181.node_checks BoxTrial.VBox9181.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9181
/-- archive line 9181: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9181 : BoxMarginAt BoxTrial.VBox9181.target (7/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9181.whole_ok BoxTrial.VBox9181.node_checks (by decide +kernel)
theorem marginK_9181 : BoxMarginAt BoxTrial.VBox9181.target (floorOfK 4000 9181 BoxTrial.VBox9181.target) :=
  boxMarginAt_mono marginAt_9181 (by decide +kernel)
open private BoxTrial.VBox9186.whole_ok BoxTrial.VBox9186.node_checks BoxTrial.VBox9186.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9186
/-- archive line 9186: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9186 : BoxMarginAt BoxTrial.VBox9186.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9186.whole_ok BoxTrial.VBox9186.node_checks (by decide +kernel)
theorem marginK_9186 : BoxMarginAt BoxTrial.VBox9186.target (floorOfK 4000 9186 BoxTrial.VBox9186.target) :=
  boxMarginAt_mono marginAt_9186 (by decide +kernel)
open private BoxTrial.VBox9187.whole_ok BoxTrial.VBox9187.node_checks BoxTrial.VBox9187.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9187
/-- archive line 9187: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9187 : BoxMarginAt BoxTrial.VBox9187.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9187.whole_ok BoxTrial.VBox9187.node_checks (by decide +kernel)
theorem marginK_9187 : BoxMarginAt BoxTrial.VBox9187.target (floorOfK 4000 9187 BoxTrial.VBox9187.target) :=
  boxMarginAt_mono marginAt_9187 (by decide +kernel)
open private BoxTrial.VBox9189.whole_ok BoxTrial.VBox9189.node_checks BoxTrial.VBox9189.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9189
/-- archive line 9189: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9189 : BoxMarginAt BoxTrial.VBox9189.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox9189.whole_ok BoxTrial.VBox9189.node_checks (by decide +kernel)
theorem marginK_9189 : BoxMarginAt BoxTrial.VBox9189.target (floorOfK 4000 9189 BoxTrial.VBox9189.target) :=
  boxMarginAt_mono marginAt_9189 (by decide +kernel)
open private BoxTrial.VBox9194.whole_ok BoxTrial.VBox9194.node_checks BoxTrial.VBox9194.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9194
/-- archive line 9194: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9194 : BoxMarginAt BoxTrial.VBox9194.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9194.whole_ok BoxTrial.VBox9194.node_checks (by decide +kernel)
theorem marginK_9194 : BoxMarginAt BoxTrial.VBox9194.target (floorOfK 4000 9194 BoxTrial.VBox9194.target) :=
  boxMarginAt_mono marginAt_9194 (by decide +kernel)
open private BoxTrial.VBox9201.whole_ok BoxTrial.VBox9201.node_checks BoxTrial.VBox9201.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9201
/-- archive line 9201: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9201 : BoxMarginAt BoxTrial.VBox9201.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9201.whole_ok BoxTrial.VBox9201.node_checks (by decide +kernel)
theorem marginK_9201 : BoxMarginAt BoxTrial.VBox9201.target (floorOfK 4000 9201 BoxTrial.VBox9201.target) :=
  boxMarginAt_mono marginAt_9201 (by decide +kernel)
open private BoxTrial.VBox9202.whole_ok BoxTrial.VBox9202.node_checks BoxTrial.VBox9202.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9202
/-- archive line 9202: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9202 : BoxMarginAt BoxTrial.VBox9202.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9202.whole_ok BoxTrial.VBox9202.node_checks (by decide +kernel)
theorem marginK_9202 : BoxMarginAt BoxTrial.VBox9202.target (floorOfK 4000 9202 BoxTrial.VBox9202.target) :=
  boxMarginAt_mono marginAt_9202 (by decide +kernel)
open private BoxTrial.VBox9211.whole_ok BoxTrial.VBox9211.node_checks BoxTrial.VBox9211.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9211
/-- archive line 9211: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9211 : BoxMarginAt BoxTrial.VBox9211.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox9211.whole_ok BoxTrial.VBox9211.node_checks (by decide +kernel)
theorem marginK_9211 : BoxMarginAt BoxTrial.VBox9211.target (floorOfK 4000 9211 BoxTrial.VBox9211.target) :=
  boxMarginAt_mono marginAt_9211 (by decide +kernel)
open private BoxTrial.VBox9212.whole_ok BoxTrial.VBox9212.node_checks BoxTrial.VBox9212.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9212
/-- archive line 9212: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9212 : BoxMarginAt BoxTrial.VBox9212.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9212.whole_ok BoxTrial.VBox9212.node_checks (by decide +kernel)
theorem marginK_9212 : BoxMarginAt BoxTrial.VBox9212.target (floorOfK 4000 9212 BoxTrial.VBox9212.target) :=
  boxMarginAt_mono marginAt_9212 (by decide +kernel)
open private BoxTrial.VBox9214.whole_ok BoxTrial.VBox9214.node_checks BoxTrial.VBox9214.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9214
/-- archive line 9214: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9214 : BoxMarginAt BoxTrial.VBox9214.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9214.whole_ok BoxTrial.VBox9214.node_checks (by decide +kernel)
theorem marginK_9214 : BoxMarginAt BoxTrial.VBox9214.target (floorOfK 4000 9214 BoxTrial.VBox9214.target) :=
  boxMarginAt_mono marginAt_9214 (by decide +kernel)
open private BoxTrial.VBox9218.whole_ok BoxTrial.VBox9218.node_checks BoxTrial.VBox9218.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9218
/-- archive line 9218: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9218 : BoxMarginAt BoxTrial.VBox9218.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9218.whole_ok BoxTrial.VBox9218.node_checks (by decide +kernel)
theorem marginK_9218 : BoxMarginAt BoxTrial.VBox9218.target (floorOfK 4000 9218 BoxTrial.VBox9218.target) :=
  boxMarginAt_mono marginAt_9218 (by decide +kernel)
open private BoxTrial.VBox9219.whole_ok BoxTrial.VBox9219.node_checks BoxTrial.VBox9219.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9219
/-- archive line 9219: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9219 : BoxMarginAt BoxTrial.VBox9219.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9219.whole_ok BoxTrial.VBox9219.node_checks (by decide +kernel)
theorem marginK_9219 : BoxMarginAt BoxTrial.VBox9219.target (floorOfK 4000 9219 BoxTrial.VBox9219.target) :=
  boxMarginAt_mono marginAt_9219 (by decide +kernel)
open private BoxTrial.VBox9221.whole_ok BoxTrial.VBox9221.node_checks BoxTrial.VBox9221.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9221
/-- archive line 9221: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9221 : BoxMarginAt BoxTrial.VBox9221.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9221.whole_ok BoxTrial.VBox9221.node_checks (by decide +kernel)
theorem marginK_9221 : BoxMarginAt BoxTrial.VBox9221.target (floorOfK 4000 9221 BoxTrial.VBox9221.target) :=
  boxMarginAt_mono marginAt_9221 (by decide +kernel)
open private BoxTrial.VBox9230.whole_ok BoxTrial.VBox9230.node_checks BoxTrial.VBox9230.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9230
/-- archive line 9230: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9230 : BoxMarginAt BoxTrial.VBox9230.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9230.whole_ok BoxTrial.VBox9230.node_checks (by decide +kernel)
theorem marginK_9230 : BoxMarginAt BoxTrial.VBox9230.target (floorOfK 4000 9230 BoxTrial.VBox9230.target) :=
  boxMarginAt_mono marginAt_9230 (by decide +kernel)
open private BoxTrial.VBox9231.whole_ok BoxTrial.VBox9231.node_checks BoxTrial.VBox9231.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9231
/-- archive line 9231: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9231 : BoxMarginAt BoxTrial.VBox9231.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9231.whole_ok BoxTrial.VBox9231.node_checks (by decide +kernel)
theorem marginK_9231 : BoxMarginAt BoxTrial.VBox9231.target (floorOfK 4000 9231 BoxTrial.VBox9231.target) :=
  boxMarginAt_mono marginAt_9231 (by decide +kernel)
open private BoxTrial.VBox9234.whole_ok BoxTrial.VBox9234.node_checks BoxTrial.VBox9234.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9234
/-- archive line 9234: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9234 : BoxMarginAt BoxTrial.VBox9234.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9234.whole_ok BoxTrial.VBox9234.node_checks (by decide +kernel)
theorem marginK_9234 : BoxMarginAt BoxTrial.VBox9234.target (floorOfK 4000 9234 BoxTrial.VBox9234.target) :=
  boxMarginAt_mono marginAt_9234 (by decide +kernel)
open private BoxTrial.VBox9239.whole_ok BoxTrial.VBox9239.node_checks BoxTrial.VBox9239.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9239
/-- archive line 9239: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9239 : BoxMarginAt BoxTrial.VBox9239.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9239.whole_ok BoxTrial.VBox9239.node_checks (by decide +kernel)
theorem marginK_9239 : BoxMarginAt BoxTrial.VBox9239.target (floorOfK 4000 9239 BoxTrial.VBox9239.target) :=
  boxMarginAt_mono marginAt_9239 (by decide +kernel)
open private BoxTrial.VBox9252.whole_ok BoxTrial.VBox9252.node_checks BoxTrial.VBox9252.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9252
/-- archive line 9252: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9252 : BoxMarginAt BoxTrial.VBox9252.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9252.whole_ok BoxTrial.VBox9252.node_checks (by decide +kernel)
theorem marginK_9252 : BoxMarginAt BoxTrial.VBox9252.target (floorOfK 4000 9252 BoxTrial.VBox9252.target) :=
  boxMarginAt_mono marginAt_9252 (by decide +kernel)
open private BoxTrial.VBox9254.whole_ok BoxTrial.VBox9254.node_checks BoxTrial.VBox9254.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9254
/-- archive line 9254: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9254 : BoxMarginAt BoxTrial.VBox9254.target (63/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9254.whole_ok BoxTrial.VBox9254.node_checks (by decide +kernel)
theorem marginK_9254 : BoxMarginAt BoxTrial.VBox9254.target (floorOfK 4000 9254 BoxTrial.VBox9254.target) :=
  boxMarginAt_mono marginAt_9254 (by decide +kernel)
open private BoxTrial.VBox9255.whole_ok BoxTrial.VBox9255.node_checks BoxTrial.VBox9255.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9255
/-- archive line 9255: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9255 : BoxMarginAt BoxTrial.VBox9255.target (3/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9255.whole_ok BoxTrial.VBox9255.node_checks (by decide +kernel)
theorem marginK_9255 : BoxMarginAt BoxTrial.VBox9255.target (floorOfK 4000 9255 BoxTrial.VBox9255.target) :=
  boxMarginAt_mono marginAt_9255 (by decide +kernel)
open private BoxTrial.VBox9258.whole_ok BoxTrial.VBox9258.node_checks BoxTrial.VBox9258.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9258
/-- archive line 9258: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9258 : BoxMarginAt BoxTrial.VBox9258.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9258.whole_ok BoxTrial.VBox9258.node_checks (by decide +kernel)
theorem marginK_9258 : BoxMarginAt BoxTrial.VBox9258.target (floorOfK 4000 9258 BoxTrial.VBox9258.target) :=
  boxMarginAt_mono marginAt_9258 (by decide +kernel)
open private BoxTrial.VBox9259.whole_ok BoxTrial.VBox9259.node_checks BoxTrial.VBox9259.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9259
/-- archive line 9259: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9259 : BoxMarginAt BoxTrial.VBox9259.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9259.whole_ok BoxTrial.VBox9259.node_checks (by decide +kernel)
theorem marginK_9259 : BoxMarginAt BoxTrial.VBox9259.target (floorOfK 4000 9259 BoxTrial.VBox9259.target) :=
  boxMarginAt_mono marginAt_9259 (by decide +kernel)
open private BoxTrial.VBox9261.whole_ok BoxTrial.VBox9261.node_checks BoxTrial.VBox9261.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9261
/-- archive line 9261: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9261 : BoxMarginAt BoxTrial.VBox9261.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9261.whole_ok BoxTrial.VBox9261.node_checks (by decide +kernel)
theorem marginK_9261 : BoxMarginAt BoxTrial.VBox9261.target (floorOfK 4000 9261 BoxTrial.VBox9261.target) :=
  boxMarginAt_mono marginAt_9261 (by decide +kernel)
end BoxTrial.VAt_c066
