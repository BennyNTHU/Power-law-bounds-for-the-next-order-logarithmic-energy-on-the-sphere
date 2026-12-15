import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5167
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5172
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5173
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5175
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5176
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5179
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5181
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5182
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5184
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5186
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5187
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5191
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5192
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5194
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5195
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5199
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5200
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5202
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5203
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5206
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5207
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5209
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5210
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5217
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5218
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5220
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5221
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5224
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5225
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5227
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5228
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5232
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5233
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5235
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5239
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5246
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5247
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5249
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5253
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5262
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5263
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5265
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5266
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5269
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5270
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5272
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5273
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5277
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5282
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5289
namespace BoxTrial.VAt_c037
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox5167.whole_ok BoxTrial.VBox5167.node_checks BoxTrial.VBox5167.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5167
/-- archive line 5167: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5167 : BoxMarginAt BoxTrial.VBox5167.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5167.whole_ok BoxTrial.VBox5167.node_checks (by decide +kernel)
theorem marginK_5167 : BoxMarginAt BoxTrial.VBox5167.target (floorOfK 4000 5167 BoxTrial.VBox5167.target) :=
  boxMarginAt_mono marginAt_5167 (by decide +kernel)
open private BoxTrial.VBox5172.whole_ok BoxTrial.VBox5172.node_checks BoxTrial.VBox5172.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5172
/-- archive line 5172: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5172 : BoxMarginAt BoxTrial.VBox5172.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5172.whole_ok BoxTrial.VBox5172.node_checks (by decide +kernel)
theorem marginK_5172 : BoxMarginAt BoxTrial.VBox5172.target (floorOfK 4000 5172 BoxTrial.VBox5172.target) :=
  boxMarginAt_mono marginAt_5172 (by decide +kernel)
open private BoxTrial.VBox5173.whole_ok BoxTrial.VBox5173.node_checks BoxTrial.VBox5173.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5173
/-- archive line 5173: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5173 : BoxMarginAt BoxTrial.VBox5173.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5173.whole_ok BoxTrial.VBox5173.node_checks (by decide +kernel)
theorem marginK_5173 : BoxMarginAt BoxTrial.VBox5173.target (floorOfK 4000 5173 BoxTrial.VBox5173.target) :=
  boxMarginAt_mono marginAt_5173 (by decide +kernel)
open private BoxTrial.VBox5175.whole_ok BoxTrial.VBox5175.node_checks BoxTrial.VBox5175.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5175
/-- archive line 5175: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5175 : BoxMarginAt BoxTrial.VBox5175.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5175.whole_ok BoxTrial.VBox5175.node_checks (by decide +kernel)
theorem marginK_5175 : BoxMarginAt BoxTrial.VBox5175.target (floorOfK 4000 5175 BoxTrial.VBox5175.target) :=
  boxMarginAt_mono marginAt_5175 (by decide +kernel)
open private BoxTrial.VBox5176.whole_ok BoxTrial.VBox5176.node_checks BoxTrial.VBox5176.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5176
/-- archive line 5176: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5176 : BoxMarginAt BoxTrial.VBox5176.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5176.whole_ok BoxTrial.VBox5176.node_checks (by decide +kernel)
theorem marginK_5176 : BoxMarginAt BoxTrial.VBox5176.target (floorOfK 4000 5176 BoxTrial.VBox5176.target) :=
  boxMarginAt_mono marginAt_5176 (by decide +kernel)
open private BoxTrial.VBox5179.whole_ok BoxTrial.VBox5179.node_checks BoxTrial.VBox5179.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5179
/-- archive line 5179: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5179 : BoxMarginAt BoxTrial.VBox5179.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5179.whole_ok BoxTrial.VBox5179.node_checks (by decide +kernel)
theorem marginK_5179 : BoxMarginAt BoxTrial.VBox5179.target (floorOfK 4000 5179 BoxTrial.VBox5179.target) :=
  boxMarginAt_mono marginAt_5179 (by decide +kernel)
open private BoxTrial.VBox5181.whole_ok BoxTrial.VBox5181.node_checks BoxTrial.VBox5181.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5181
/-- archive line 5181: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5181 : BoxMarginAt BoxTrial.VBox5181.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5181.whole_ok BoxTrial.VBox5181.node_checks (by decide +kernel)
theorem marginK_5181 : BoxMarginAt BoxTrial.VBox5181.target (floorOfK 4000 5181 BoxTrial.VBox5181.target) :=
  boxMarginAt_mono marginAt_5181 (by decide +kernel)
open private BoxTrial.VBox5182.whole_ok BoxTrial.VBox5182.node_checks BoxTrial.VBox5182.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5182
/-- archive line 5182: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5182 : BoxMarginAt BoxTrial.VBox5182.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5182.whole_ok BoxTrial.VBox5182.node_checks (by decide +kernel)
theorem marginK_5182 : BoxMarginAt BoxTrial.VBox5182.target (floorOfK 4000 5182 BoxTrial.VBox5182.target) :=
  boxMarginAt_mono marginAt_5182 (by decide +kernel)
open private BoxTrial.VBox5184.whole_ok BoxTrial.VBox5184.node_checks BoxTrial.VBox5184.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5184
/-- archive line 5184: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5184 : BoxMarginAt BoxTrial.VBox5184.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5184.whole_ok BoxTrial.VBox5184.node_checks (by decide +kernel)
theorem marginK_5184 : BoxMarginAt BoxTrial.VBox5184.target (floorOfK 4000 5184 BoxTrial.VBox5184.target) :=
  boxMarginAt_mono marginAt_5184 (by decide +kernel)
open private BoxTrial.VBox5186.whole_ok BoxTrial.VBox5186.node_checks BoxTrial.VBox5186.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5186
/-- archive line 5186: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5186 : BoxMarginAt BoxTrial.VBox5186.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5186.whole_ok BoxTrial.VBox5186.node_checks (by decide +kernel)
theorem marginK_5186 : BoxMarginAt BoxTrial.VBox5186.target (floorOfK 4000 5186 BoxTrial.VBox5186.target) :=
  boxMarginAt_mono marginAt_5186 (by decide +kernel)
open private BoxTrial.VBox5187.whole_ok BoxTrial.VBox5187.node_checks BoxTrial.VBox5187.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5187
/-- archive line 5187: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5187 : BoxMarginAt BoxTrial.VBox5187.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5187.whole_ok BoxTrial.VBox5187.node_checks (by decide +kernel)
theorem marginK_5187 : BoxMarginAt BoxTrial.VBox5187.target (floorOfK 4000 5187 BoxTrial.VBox5187.target) :=
  boxMarginAt_mono marginAt_5187 (by decide +kernel)
open private BoxTrial.VBox5191.whole_ok BoxTrial.VBox5191.node_checks BoxTrial.VBox5191.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5191
/-- archive line 5191: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5191 : BoxMarginAt BoxTrial.VBox5191.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5191.whole_ok BoxTrial.VBox5191.node_checks (by decide +kernel)
theorem marginK_5191 : BoxMarginAt BoxTrial.VBox5191.target (floorOfK 4000 5191 BoxTrial.VBox5191.target) :=
  boxMarginAt_mono marginAt_5191 (by decide +kernel)
open private BoxTrial.VBox5192.whole_ok BoxTrial.VBox5192.node_checks BoxTrial.VBox5192.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5192
/-- archive line 5192: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5192 : BoxMarginAt BoxTrial.VBox5192.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5192.whole_ok BoxTrial.VBox5192.node_checks (by decide +kernel)
theorem marginK_5192 : BoxMarginAt BoxTrial.VBox5192.target (floorOfK 4000 5192 BoxTrial.VBox5192.target) :=
  boxMarginAt_mono marginAt_5192 (by decide +kernel)
open private BoxTrial.VBox5194.whole_ok BoxTrial.VBox5194.node_checks BoxTrial.VBox5194.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5194
/-- archive line 5194: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5194 : BoxMarginAt BoxTrial.VBox5194.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5194.whole_ok BoxTrial.VBox5194.node_checks (by decide +kernel)
theorem marginK_5194 : BoxMarginAt BoxTrial.VBox5194.target (floorOfK 4000 5194 BoxTrial.VBox5194.target) :=
  boxMarginAt_mono marginAt_5194 (by decide +kernel)
open private BoxTrial.VBox5195.whole_ok BoxTrial.VBox5195.node_checks BoxTrial.VBox5195.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5195
/-- archive line 5195: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5195 : BoxMarginAt BoxTrial.VBox5195.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5195.whole_ok BoxTrial.VBox5195.node_checks (by decide +kernel)
theorem marginK_5195 : BoxMarginAt BoxTrial.VBox5195.target (floorOfK 4000 5195 BoxTrial.VBox5195.target) :=
  boxMarginAt_mono marginAt_5195 (by decide +kernel)
open private BoxTrial.VBox5199.whole_ok BoxTrial.VBox5199.node_checks BoxTrial.VBox5199.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5199
/-- archive line 5199: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5199 : BoxMarginAt BoxTrial.VBox5199.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5199.whole_ok BoxTrial.VBox5199.node_checks (by decide +kernel)
theorem marginK_5199 : BoxMarginAt BoxTrial.VBox5199.target (floorOfK 4000 5199 BoxTrial.VBox5199.target) :=
  boxMarginAt_mono marginAt_5199 (by decide +kernel)
open private BoxTrial.VBox5200.whole_ok BoxTrial.VBox5200.node_checks BoxTrial.VBox5200.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5200
/-- archive line 5200: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5200 : BoxMarginAt BoxTrial.VBox5200.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5200.whole_ok BoxTrial.VBox5200.node_checks (by decide +kernel)
theorem marginK_5200 : BoxMarginAt BoxTrial.VBox5200.target (floorOfK 4000 5200 BoxTrial.VBox5200.target) :=
  boxMarginAt_mono marginAt_5200 (by decide +kernel)
open private BoxTrial.VBox5202.whole_ok BoxTrial.VBox5202.node_checks BoxTrial.VBox5202.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5202
/-- archive line 5202: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5202 : BoxMarginAt BoxTrial.VBox5202.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5202.whole_ok BoxTrial.VBox5202.node_checks (by decide +kernel)
theorem marginK_5202 : BoxMarginAt BoxTrial.VBox5202.target (floorOfK 4000 5202 BoxTrial.VBox5202.target) :=
  boxMarginAt_mono marginAt_5202 (by decide +kernel)
open private BoxTrial.VBox5203.whole_ok BoxTrial.VBox5203.node_checks BoxTrial.VBox5203.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5203
/-- archive line 5203: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5203 : BoxMarginAt BoxTrial.VBox5203.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5203.whole_ok BoxTrial.VBox5203.node_checks (by decide +kernel)
theorem marginK_5203 : BoxMarginAt BoxTrial.VBox5203.target (floorOfK 4000 5203 BoxTrial.VBox5203.target) :=
  boxMarginAt_mono marginAt_5203 (by decide +kernel)
open private BoxTrial.VBox5206.whole_ok BoxTrial.VBox5206.node_checks BoxTrial.VBox5206.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5206
/-- archive line 5206: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5206 : BoxMarginAt BoxTrial.VBox5206.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5206.whole_ok BoxTrial.VBox5206.node_checks (by decide +kernel)
theorem marginK_5206 : BoxMarginAt BoxTrial.VBox5206.target (floorOfK 4000 5206 BoxTrial.VBox5206.target) :=
  boxMarginAt_mono marginAt_5206 (by decide +kernel)
open private BoxTrial.VBox5207.whole_ok BoxTrial.VBox5207.node_checks BoxTrial.VBox5207.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5207
/-- archive line 5207: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5207 : BoxMarginAt BoxTrial.VBox5207.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5207.whole_ok BoxTrial.VBox5207.node_checks (by decide +kernel)
theorem marginK_5207 : BoxMarginAt BoxTrial.VBox5207.target (floorOfK 4000 5207 BoxTrial.VBox5207.target) :=
  boxMarginAt_mono marginAt_5207 (by decide +kernel)
open private BoxTrial.VBox5209.whole_ok BoxTrial.VBox5209.node_checks BoxTrial.VBox5209.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5209
/-- archive line 5209: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5209 : BoxMarginAt BoxTrial.VBox5209.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5209.whole_ok BoxTrial.VBox5209.node_checks (by decide +kernel)
theorem marginK_5209 : BoxMarginAt BoxTrial.VBox5209.target (floorOfK 4000 5209 BoxTrial.VBox5209.target) :=
  boxMarginAt_mono marginAt_5209 (by decide +kernel)
open private BoxTrial.VBox5210.whole_ok BoxTrial.VBox5210.node_checks BoxTrial.VBox5210.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5210
/-- archive line 5210: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5210 : BoxMarginAt BoxTrial.VBox5210.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5210.whole_ok BoxTrial.VBox5210.node_checks (by decide +kernel)
theorem marginK_5210 : BoxMarginAt BoxTrial.VBox5210.target (floorOfK 4000 5210 BoxTrial.VBox5210.target) :=
  boxMarginAt_mono marginAt_5210 (by decide +kernel)
open private BoxTrial.VBox5217.whole_ok BoxTrial.VBox5217.node_checks BoxTrial.VBox5217.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5217
/-- archive line 5217: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5217 : BoxMarginAt BoxTrial.VBox5217.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5217.whole_ok BoxTrial.VBox5217.node_checks (by decide +kernel)
theorem marginK_5217 : BoxMarginAt BoxTrial.VBox5217.target (floorOfK 4000 5217 BoxTrial.VBox5217.target) :=
  boxMarginAt_mono marginAt_5217 (by decide +kernel)
open private BoxTrial.VBox5218.whole_ok BoxTrial.VBox5218.node_checks BoxTrial.VBox5218.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5218
/-- archive line 5218: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5218 : BoxMarginAt BoxTrial.VBox5218.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5218.whole_ok BoxTrial.VBox5218.node_checks (by decide +kernel)
theorem marginK_5218 : BoxMarginAt BoxTrial.VBox5218.target (floorOfK 4000 5218 BoxTrial.VBox5218.target) :=
  boxMarginAt_mono marginAt_5218 (by decide +kernel)
open private BoxTrial.VBox5220.whole_ok BoxTrial.VBox5220.node_checks BoxTrial.VBox5220.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5220
/-- archive line 5220: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5220 : BoxMarginAt BoxTrial.VBox5220.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5220.whole_ok BoxTrial.VBox5220.node_checks (by decide +kernel)
theorem marginK_5220 : BoxMarginAt BoxTrial.VBox5220.target (floorOfK 4000 5220 BoxTrial.VBox5220.target) :=
  boxMarginAt_mono marginAt_5220 (by decide +kernel)
open private BoxTrial.VBox5221.whole_ok BoxTrial.VBox5221.node_checks BoxTrial.VBox5221.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5221
/-- archive line 5221: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5221 : BoxMarginAt BoxTrial.VBox5221.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5221.whole_ok BoxTrial.VBox5221.node_checks (by decide +kernel)
theorem marginK_5221 : BoxMarginAt BoxTrial.VBox5221.target (floorOfK 4000 5221 BoxTrial.VBox5221.target) :=
  boxMarginAt_mono marginAt_5221 (by decide +kernel)
open private BoxTrial.VBox5224.whole_ok BoxTrial.VBox5224.node_checks BoxTrial.VBox5224.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5224
/-- archive line 5224: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5224 : BoxMarginAt BoxTrial.VBox5224.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox5224.whole_ok BoxTrial.VBox5224.node_checks (by decide +kernel)
theorem marginK_5224 : BoxMarginAt BoxTrial.VBox5224.target (floorOfK 4000 5224 BoxTrial.VBox5224.target) :=
  boxMarginAt_mono marginAt_5224 (by decide +kernel)
open private BoxTrial.VBox5225.whole_ok BoxTrial.VBox5225.node_checks BoxTrial.VBox5225.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5225
/-- archive line 5225: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5225 : BoxMarginAt BoxTrial.VBox5225.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5225.whole_ok BoxTrial.VBox5225.node_checks (by decide +kernel)
theorem marginK_5225 : BoxMarginAt BoxTrial.VBox5225.target (floorOfK 4000 5225 BoxTrial.VBox5225.target) :=
  boxMarginAt_mono marginAt_5225 (by decide +kernel)
open private BoxTrial.VBox5227.whole_ok BoxTrial.VBox5227.node_checks BoxTrial.VBox5227.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5227
/-- archive line 5227: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5227 : BoxMarginAt BoxTrial.VBox5227.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5227.whole_ok BoxTrial.VBox5227.node_checks (by decide +kernel)
theorem marginK_5227 : BoxMarginAt BoxTrial.VBox5227.target (floorOfK 4000 5227 BoxTrial.VBox5227.target) :=
  boxMarginAt_mono marginAt_5227 (by decide +kernel)
open private BoxTrial.VBox5228.whole_ok BoxTrial.VBox5228.node_checks BoxTrial.VBox5228.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5228
/-- archive line 5228: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5228 : BoxMarginAt BoxTrial.VBox5228.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5228.whole_ok BoxTrial.VBox5228.node_checks (by decide +kernel)
theorem marginK_5228 : BoxMarginAt BoxTrial.VBox5228.target (floorOfK 4000 5228 BoxTrial.VBox5228.target) :=
  boxMarginAt_mono marginAt_5228 (by decide +kernel)
open private BoxTrial.VBox5232.whole_ok BoxTrial.VBox5232.node_checks BoxTrial.VBox5232.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5232
/-- archive line 5232: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5232 : BoxMarginAt BoxTrial.VBox5232.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5232.whole_ok BoxTrial.VBox5232.node_checks (by decide +kernel)
theorem marginK_5232 : BoxMarginAt BoxTrial.VBox5232.target (floorOfK 4000 5232 BoxTrial.VBox5232.target) :=
  boxMarginAt_mono marginAt_5232 (by decide +kernel)
open private BoxTrial.VBox5233.whole_ok BoxTrial.VBox5233.node_checks BoxTrial.VBox5233.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5233
/-- archive line 5233: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5233 : BoxMarginAt BoxTrial.VBox5233.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox5233.whole_ok BoxTrial.VBox5233.node_checks (by decide +kernel)
theorem marginK_5233 : BoxMarginAt BoxTrial.VBox5233.target (floorOfK 4000 5233 BoxTrial.VBox5233.target) :=
  boxMarginAt_mono marginAt_5233 (by decide +kernel)
open private BoxTrial.VBox5235.whole_ok BoxTrial.VBox5235.node_checks BoxTrial.VBox5235.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5235
/-- archive line 5235: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5235 : BoxMarginAt BoxTrial.VBox5235.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox5235.whole_ok BoxTrial.VBox5235.node_checks (by decide +kernel)
theorem marginK_5235 : BoxMarginAt BoxTrial.VBox5235.target (floorOfK 4000 5235 BoxTrial.VBox5235.target) :=
  boxMarginAt_mono marginAt_5235 (by decide +kernel)
open private BoxTrial.VBox5239.whole_ok BoxTrial.VBox5239.node_checks BoxTrial.VBox5239.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5239
/-- archive line 5239: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5239 : BoxMarginAt BoxTrial.VBox5239.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5239.whole_ok BoxTrial.VBox5239.node_checks (by decide +kernel)
theorem marginK_5239 : BoxMarginAt BoxTrial.VBox5239.target (floorOfK 4000 5239 BoxTrial.VBox5239.target) :=
  boxMarginAt_mono marginAt_5239 (by decide +kernel)
open private BoxTrial.VBox5246.whole_ok BoxTrial.VBox5246.node_checks BoxTrial.VBox5246.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5246
/-- archive line 5246: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5246 : BoxMarginAt BoxTrial.VBox5246.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5246.whole_ok BoxTrial.VBox5246.node_checks (by decide +kernel)
theorem marginK_5246 : BoxMarginAt BoxTrial.VBox5246.target (floorOfK 4000 5246 BoxTrial.VBox5246.target) :=
  boxMarginAt_mono marginAt_5246 (by decide +kernel)
open private BoxTrial.VBox5247.whole_ok BoxTrial.VBox5247.node_checks BoxTrial.VBox5247.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5247
/-- archive line 5247: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5247 : BoxMarginAt BoxTrial.VBox5247.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5247.whole_ok BoxTrial.VBox5247.node_checks (by decide +kernel)
theorem marginK_5247 : BoxMarginAt BoxTrial.VBox5247.target (floorOfK 4000 5247 BoxTrial.VBox5247.target) :=
  boxMarginAt_mono marginAt_5247 (by decide +kernel)
open private BoxTrial.VBox5249.whole_ok BoxTrial.VBox5249.node_checks BoxTrial.VBox5249.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5249
/-- archive line 5249: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5249 : BoxMarginAt BoxTrial.VBox5249.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5249.whole_ok BoxTrial.VBox5249.node_checks (by decide +kernel)
theorem marginK_5249 : BoxMarginAt BoxTrial.VBox5249.target (floorOfK 4000 5249 BoxTrial.VBox5249.target) :=
  boxMarginAt_mono marginAt_5249 (by decide +kernel)
open private BoxTrial.VBox5253.whole_ok BoxTrial.VBox5253.node_checks BoxTrial.VBox5253.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5253
/-- archive line 5253: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5253 : BoxMarginAt BoxTrial.VBox5253.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5253.whole_ok BoxTrial.VBox5253.node_checks (by decide +kernel)
theorem marginK_5253 : BoxMarginAt BoxTrial.VBox5253.target (floorOfK 4000 5253 BoxTrial.VBox5253.target) :=
  boxMarginAt_mono marginAt_5253 (by decide +kernel)
open private BoxTrial.VBox5262.whole_ok BoxTrial.VBox5262.node_checks BoxTrial.VBox5262.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5262
/-- archive line 5262: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5262 : BoxMarginAt BoxTrial.VBox5262.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5262.whole_ok BoxTrial.VBox5262.node_checks (by decide +kernel)
theorem marginK_5262 : BoxMarginAt BoxTrial.VBox5262.target (floorOfK 4000 5262 BoxTrial.VBox5262.target) :=
  boxMarginAt_mono marginAt_5262 (by decide +kernel)
open private BoxTrial.VBox5263.whole_ok BoxTrial.VBox5263.node_checks BoxTrial.VBox5263.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5263
/-- archive line 5263: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5263 : BoxMarginAt BoxTrial.VBox5263.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5263.whole_ok BoxTrial.VBox5263.node_checks (by decide +kernel)
theorem marginK_5263 : BoxMarginAt BoxTrial.VBox5263.target (floorOfK 4000 5263 BoxTrial.VBox5263.target) :=
  boxMarginAt_mono marginAt_5263 (by decide +kernel)
open private BoxTrial.VBox5265.whole_ok BoxTrial.VBox5265.node_checks BoxTrial.VBox5265.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5265
/-- archive line 5265: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5265 : BoxMarginAt BoxTrial.VBox5265.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5265.whole_ok BoxTrial.VBox5265.node_checks (by decide +kernel)
theorem marginK_5265 : BoxMarginAt BoxTrial.VBox5265.target (floorOfK 4000 5265 BoxTrial.VBox5265.target) :=
  boxMarginAt_mono marginAt_5265 (by decide +kernel)
open private BoxTrial.VBox5266.whole_ok BoxTrial.VBox5266.node_checks BoxTrial.VBox5266.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5266
/-- archive line 5266: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5266 : BoxMarginAt BoxTrial.VBox5266.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5266.whole_ok BoxTrial.VBox5266.node_checks (by decide +kernel)
theorem marginK_5266 : BoxMarginAt BoxTrial.VBox5266.target (floorOfK 4000 5266 BoxTrial.VBox5266.target) :=
  boxMarginAt_mono marginAt_5266 (by decide +kernel)
open private BoxTrial.VBox5269.whole_ok BoxTrial.VBox5269.node_checks BoxTrial.VBox5269.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5269
/-- archive line 5269: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5269 : BoxMarginAt BoxTrial.VBox5269.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5269.whole_ok BoxTrial.VBox5269.node_checks (by decide +kernel)
theorem marginK_5269 : BoxMarginAt BoxTrial.VBox5269.target (floorOfK 4000 5269 BoxTrial.VBox5269.target) :=
  boxMarginAt_mono marginAt_5269 (by decide +kernel)
open private BoxTrial.VBox5270.whole_ok BoxTrial.VBox5270.node_checks BoxTrial.VBox5270.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5270
/-- archive line 5270: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5270 : BoxMarginAt BoxTrial.VBox5270.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5270.whole_ok BoxTrial.VBox5270.node_checks (by decide +kernel)
theorem marginK_5270 : BoxMarginAt BoxTrial.VBox5270.target (floorOfK 4000 5270 BoxTrial.VBox5270.target) :=
  boxMarginAt_mono marginAt_5270 (by decide +kernel)
open private BoxTrial.VBox5272.whole_ok BoxTrial.VBox5272.node_checks BoxTrial.VBox5272.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5272
/-- archive line 5272: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5272 : BoxMarginAt BoxTrial.VBox5272.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5272.whole_ok BoxTrial.VBox5272.node_checks (by decide +kernel)
theorem marginK_5272 : BoxMarginAt BoxTrial.VBox5272.target (floorOfK 4000 5272 BoxTrial.VBox5272.target) :=
  boxMarginAt_mono marginAt_5272 (by decide +kernel)
open private BoxTrial.VBox5273.whole_ok BoxTrial.VBox5273.node_checks BoxTrial.VBox5273.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5273
/-- archive line 5273: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5273 : BoxMarginAt BoxTrial.VBox5273.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5273.whole_ok BoxTrial.VBox5273.node_checks (by decide +kernel)
theorem marginK_5273 : BoxMarginAt BoxTrial.VBox5273.target (floorOfK 4000 5273 BoxTrial.VBox5273.target) :=
  boxMarginAt_mono marginAt_5273 (by decide +kernel)
open private BoxTrial.VBox5277.whole_ok BoxTrial.VBox5277.node_checks BoxTrial.VBox5277.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5277
/-- archive line 5277: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5277 : BoxMarginAt BoxTrial.VBox5277.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5277.whole_ok BoxTrial.VBox5277.node_checks (by decide +kernel)
theorem marginK_5277 : BoxMarginAt BoxTrial.VBox5277.target (floorOfK 4000 5277 BoxTrial.VBox5277.target) :=
  boxMarginAt_mono marginAt_5277 (by decide +kernel)
open private BoxTrial.VBox5282.whole_ok BoxTrial.VBox5282.node_checks BoxTrial.VBox5282.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5282
/-- archive line 5282: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5282 : BoxMarginAt BoxTrial.VBox5282.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5282.whole_ok BoxTrial.VBox5282.node_checks (by decide +kernel)
theorem marginK_5282 : BoxMarginAt BoxTrial.VBox5282.target (floorOfK 4000 5282 BoxTrial.VBox5282.target) :=
  boxMarginAt_mono marginAt_5282 (by decide +kernel)
open private BoxTrial.VBox5289.whole_ok BoxTrial.VBox5289.node_checks BoxTrial.VBox5289.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5289
/-- archive line 5289: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5289 : BoxMarginAt BoxTrial.VBox5289.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5289.whole_ok BoxTrial.VBox5289.node_checks (by decide +kernel)
theorem marginK_5289 : BoxMarginAt BoxTrial.VBox5289.target (floorOfK 4000 5289 BoxTrial.VBox5289.target) :=
  boxMarginAt_mono marginAt_5289 (by decide +kernel)
end BoxTrial.VAt_c037
