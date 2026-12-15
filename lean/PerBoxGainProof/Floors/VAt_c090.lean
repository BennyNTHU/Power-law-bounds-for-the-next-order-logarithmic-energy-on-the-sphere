import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13135
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13136
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13138
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13139
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13144
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13145
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13147
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13148
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13151
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13152
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13154
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13155
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13159
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13160
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13162
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13166
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13167
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13169
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13176
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13177
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13179
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13180
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13183
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13184
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13186
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13187
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13191
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13192
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13194
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13195
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13198
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13199
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13201
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13202
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13207
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13208
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13210
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13211
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13214
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13215
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13217
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13219
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13220
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13224
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13226
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13229
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13233
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13242
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13243
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13245
namespace BoxTrial.VAt_c090
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox13135.whole_ok BoxTrial.VBox13135.node_checks BoxTrial.VBox13135.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13135
/-- archive line 13135: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13135 : BoxMarginAt BoxTrial.VBox13135.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox13135.whole_ok BoxTrial.VBox13135.node_checks (by decide +kernel)
theorem marginK_13135 : BoxMarginAt BoxTrial.VBox13135.target (floorOfK 4000 13135 BoxTrial.VBox13135.target) :=
  boxMarginAt_mono marginAt_13135 (by decide +kernel)
open private BoxTrial.VBox13136.whole_ok BoxTrial.VBox13136.node_checks BoxTrial.VBox13136.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13136
/-- archive line 13136: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13136 : BoxMarginAt BoxTrial.VBox13136.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox13136.whole_ok BoxTrial.VBox13136.node_checks (by decide +kernel)
theorem marginK_13136 : BoxMarginAt BoxTrial.VBox13136.target (floorOfK 4000 13136 BoxTrial.VBox13136.target) :=
  boxMarginAt_mono marginAt_13136 (by decide +kernel)
open private BoxTrial.VBox13138.whole_ok BoxTrial.VBox13138.node_checks BoxTrial.VBox13138.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13138
/-- archive line 13138: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13138 : BoxMarginAt BoxTrial.VBox13138.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13138.whole_ok BoxTrial.VBox13138.node_checks (by decide +kernel)
theorem marginK_13138 : BoxMarginAt BoxTrial.VBox13138.target (floorOfK 4000 13138 BoxTrial.VBox13138.target) :=
  boxMarginAt_mono marginAt_13138 (by decide +kernel)
open private BoxTrial.VBox13139.whole_ok BoxTrial.VBox13139.node_checks BoxTrial.VBox13139.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13139
/-- archive line 13139: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13139 : BoxMarginAt BoxTrial.VBox13139.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13139.whole_ok BoxTrial.VBox13139.node_checks (by decide +kernel)
theorem marginK_13139 : BoxMarginAt BoxTrial.VBox13139.target (floorOfK 4000 13139 BoxTrial.VBox13139.target) :=
  boxMarginAt_mono marginAt_13139 (by decide +kernel)
open private BoxTrial.VBox13144.whole_ok BoxTrial.VBox13144.node_checks BoxTrial.VBox13144.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13144
/-- archive line 13144: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13144 : BoxMarginAt BoxTrial.VBox13144.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox13144.whole_ok BoxTrial.VBox13144.node_checks (by decide +kernel)
theorem marginK_13144 : BoxMarginAt BoxTrial.VBox13144.target (floorOfK 4000 13144 BoxTrial.VBox13144.target) :=
  boxMarginAt_mono marginAt_13144 (by decide +kernel)
open private BoxTrial.VBox13145.whole_ok BoxTrial.VBox13145.node_checks BoxTrial.VBox13145.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13145
/-- archive line 13145: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13145 : BoxMarginAt BoxTrial.VBox13145.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13145.whole_ok BoxTrial.VBox13145.node_checks (by decide +kernel)
theorem marginK_13145 : BoxMarginAt BoxTrial.VBox13145.target (floorOfK 4000 13145 BoxTrial.VBox13145.target) :=
  boxMarginAt_mono marginAt_13145 (by decide +kernel)
open private BoxTrial.VBox13147.whole_ok BoxTrial.VBox13147.node_checks BoxTrial.VBox13147.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13147
/-- archive line 13147: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13147 : BoxMarginAt BoxTrial.VBox13147.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox13147.whole_ok BoxTrial.VBox13147.node_checks (by decide +kernel)
theorem marginK_13147 : BoxMarginAt BoxTrial.VBox13147.target (floorOfK 4000 13147 BoxTrial.VBox13147.target) :=
  boxMarginAt_mono marginAt_13147 (by decide +kernel)
open private BoxTrial.VBox13148.whole_ok BoxTrial.VBox13148.node_checks BoxTrial.VBox13148.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13148
/-- archive line 13148: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13148 : BoxMarginAt BoxTrial.VBox13148.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13148.whole_ok BoxTrial.VBox13148.node_checks (by decide +kernel)
theorem marginK_13148 : BoxMarginAt BoxTrial.VBox13148.target (floorOfK 4000 13148 BoxTrial.VBox13148.target) :=
  boxMarginAt_mono marginAt_13148 (by decide +kernel)
open private BoxTrial.VBox13151.whole_ok BoxTrial.VBox13151.node_checks BoxTrial.VBox13151.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13151
/-- archive line 13151: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13151 : BoxMarginAt BoxTrial.VBox13151.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox13151.whole_ok BoxTrial.VBox13151.node_checks (by decide +kernel)
theorem marginK_13151 : BoxMarginAt BoxTrial.VBox13151.target (floorOfK 4000 13151 BoxTrial.VBox13151.target) :=
  boxMarginAt_mono marginAt_13151 (by decide +kernel)
open private BoxTrial.VBox13152.whole_ok BoxTrial.VBox13152.node_checks BoxTrial.VBox13152.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13152
/-- archive line 13152: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13152 : BoxMarginAt BoxTrial.VBox13152.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13152.whole_ok BoxTrial.VBox13152.node_checks (by decide +kernel)
theorem marginK_13152 : BoxMarginAt BoxTrial.VBox13152.target (floorOfK 4000 13152 BoxTrial.VBox13152.target) :=
  boxMarginAt_mono marginAt_13152 (by decide +kernel)
open private BoxTrial.VBox13154.whole_ok BoxTrial.VBox13154.node_checks BoxTrial.VBox13154.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13154
/-- archive line 13154: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13154 : BoxMarginAt BoxTrial.VBox13154.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox13154.whole_ok BoxTrial.VBox13154.node_checks (by decide +kernel)
theorem marginK_13154 : BoxMarginAt BoxTrial.VBox13154.target (floorOfK 4000 13154 BoxTrial.VBox13154.target) :=
  boxMarginAt_mono marginAt_13154 (by decide +kernel)
open private BoxTrial.VBox13155.whole_ok BoxTrial.VBox13155.node_checks BoxTrial.VBox13155.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13155
/-- archive line 13155: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13155 : BoxMarginAt BoxTrial.VBox13155.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13155.whole_ok BoxTrial.VBox13155.node_checks (by decide +kernel)
theorem marginK_13155 : BoxMarginAt BoxTrial.VBox13155.target (floorOfK 4000 13155 BoxTrial.VBox13155.target) :=
  boxMarginAt_mono marginAt_13155 (by decide +kernel)
open private BoxTrial.VBox13159.whole_ok BoxTrial.VBox13159.node_checks BoxTrial.VBox13159.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13159
/-- archive line 13159: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13159 : BoxMarginAt BoxTrial.VBox13159.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13159.whole_ok BoxTrial.VBox13159.node_checks (by decide +kernel)
theorem marginK_13159 : BoxMarginAt BoxTrial.VBox13159.target (floorOfK 4000 13159 BoxTrial.VBox13159.target) :=
  boxMarginAt_mono marginAt_13159 (by decide +kernel)
open private BoxTrial.VBox13160.whole_ok BoxTrial.VBox13160.node_checks BoxTrial.VBox13160.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13160
/-- archive line 13160: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13160 : BoxMarginAt BoxTrial.VBox13160.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13160.whole_ok BoxTrial.VBox13160.node_checks (by decide +kernel)
theorem marginK_13160 : BoxMarginAt BoxTrial.VBox13160.target (floorOfK 4000 13160 BoxTrial.VBox13160.target) :=
  boxMarginAt_mono marginAt_13160 (by decide +kernel)
open private BoxTrial.VBox13162.whole_ok BoxTrial.VBox13162.node_checks BoxTrial.VBox13162.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13162
/-- archive line 13162: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13162 : BoxMarginAt BoxTrial.VBox13162.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13162.whole_ok BoxTrial.VBox13162.node_checks (by decide +kernel)
theorem marginK_13162 : BoxMarginAt BoxTrial.VBox13162.target (floorOfK 4000 13162 BoxTrial.VBox13162.target) :=
  boxMarginAt_mono marginAt_13162 (by decide +kernel)
open private BoxTrial.VBox13166.whole_ok BoxTrial.VBox13166.node_checks BoxTrial.VBox13166.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13166
/-- archive line 13166: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13166 : BoxMarginAt BoxTrial.VBox13166.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13166.whole_ok BoxTrial.VBox13166.node_checks (by decide +kernel)
theorem marginK_13166 : BoxMarginAt BoxTrial.VBox13166.target (floorOfK 4000 13166 BoxTrial.VBox13166.target) :=
  boxMarginAt_mono marginAt_13166 (by decide +kernel)
open private BoxTrial.VBox13167.whole_ok BoxTrial.VBox13167.node_checks BoxTrial.VBox13167.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13167
/-- archive line 13167: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13167 : BoxMarginAt BoxTrial.VBox13167.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13167.whole_ok BoxTrial.VBox13167.node_checks (by decide +kernel)
theorem marginK_13167 : BoxMarginAt BoxTrial.VBox13167.target (floorOfK 4000 13167 BoxTrial.VBox13167.target) :=
  boxMarginAt_mono marginAt_13167 (by decide +kernel)
open private BoxTrial.VBox13169.whole_ok BoxTrial.VBox13169.node_checks BoxTrial.VBox13169.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13169
/-- archive line 13169: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13169 : BoxMarginAt BoxTrial.VBox13169.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13169.whole_ok BoxTrial.VBox13169.node_checks (by decide +kernel)
theorem marginK_13169 : BoxMarginAt BoxTrial.VBox13169.target (floorOfK 4000 13169 BoxTrial.VBox13169.target) :=
  boxMarginAt_mono marginAt_13169 (by decide +kernel)
open private BoxTrial.VBox13176.whole_ok BoxTrial.VBox13176.node_checks BoxTrial.VBox13176.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13176
/-- archive line 13176: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13176 : BoxMarginAt BoxTrial.VBox13176.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox13176.whole_ok BoxTrial.VBox13176.node_checks (by decide +kernel)
theorem marginK_13176 : BoxMarginAt BoxTrial.VBox13176.target (floorOfK 4000 13176 BoxTrial.VBox13176.target) :=
  boxMarginAt_mono marginAt_13176 (by decide +kernel)
open private BoxTrial.VBox13177.whole_ok BoxTrial.VBox13177.node_checks BoxTrial.VBox13177.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13177
/-- archive line 13177: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13177 : BoxMarginAt BoxTrial.VBox13177.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox13177.whole_ok BoxTrial.VBox13177.node_checks (by decide +kernel)
theorem marginK_13177 : BoxMarginAt BoxTrial.VBox13177.target (floorOfK 4000 13177 BoxTrial.VBox13177.target) :=
  boxMarginAt_mono marginAt_13177 (by decide +kernel)
open private BoxTrial.VBox13179.whole_ok BoxTrial.VBox13179.node_checks BoxTrial.VBox13179.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13179
/-- archive line 13179: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13179 : BoxMarginAt BoxTrial.VBox13179.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13179.whole_ok BoxTrial.VBox13179.node_checks (by decide +kernel)
theorem marginK_13179 : BoxMarginAt BoxTrial.VBox13179.target (floorOfK 4000 13179 BoxTrial.VBox13179.target) :=
  boxMarginAt_mono marginAt_13179 (by decide +kernel)
open private BoxTrial.VBox13180.whole_ok BoxTrial.VBox13180.node_checks BoxTrial.VBox13180.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13180
/-- archive line 13180: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13180 : BoxMarginAt BoxTrial.VBox13180.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13180.whole_ok BoxTrial.VBox13180.node_checks (by decide +kernel)
theorem marginK_13180 : BoxMarginAt BoxTrial.VBox13180.target (floorOfK 4000 13180 BoxTrial.VBox13180.target) :=
  boxMarginAt_mono marginAt_13180 (by decide +kernel)
open private BoxTrial.VBox13183.whole_ok BoxTrial.VBox13183.node_checks BoxTrial.VBox13183.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13183
/-- archive line 13183: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13183 : BoxMarginAt BoxTrial.VBox13183.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13183.whole_ok BoxTrial.VBox13183.node_checks (by decide +kernel)
theorem marginK_13183 : BoxMarginAt BoxTrial.VBox13183.target (floorOfK 4000 13183 BoxTrial.VBox13183.target) :=
  boxMarginAt_mono marginAt_13183 (by decide +kernel)
open private BoxTrial.VBox13184.whole_ok BoxTrial.VBox13184.node_checks BoxTrial.VBox13184.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13184
/-- archive line 13184: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13184 : BoxMarginAt BoxTrial.VBox13184.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13184.whole_ok BoxTrial.VBox13184.node_checks (by decide +kernel)
theorem marginK_13184 : BoxMarginAt BoxTrial.VBox13184.target (floorOfK 4000 13184 BoxTrial.VBox13184.target) :=
  boxMarginAt_mono marginAt_13184 (by decide +kernel)
open private BoxTrial.VBox13186.whole_ok BoxTrial.VBox13186.node_checks BoxTrial.VBox13186.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13186
/-- archive line 13186: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13186 : BoxMarginAt BoxTrial.VBox13186.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13186.whole_ok BoxTrial.VBox13186.node_checks (by decide +kernel)
theorem marginK_13186 : BoxMarginAt BoxTrial.VBox13186.target (floorOfK 4000 13186 BoxTrial.VBox13186.target) :=
  boxMarginAt_mono marginAt_13186 (by decide +kernel)
open private BoxTrial.VBox13187.whole_ok BoxTrial.VBox13187.node_checks BoxTrial.VBox13187.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13187
/-- archive line 13187: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13187 : BoxMarginAt BoxTrial.VBox13187.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13187.whole_ok BoxTrial.VBox13187.node_checks (by decide +kernel)
theorem marginK_13187 : BoxMarginAt BoxTrial.VBox13187.target (floorOfK 4000 13187 BoxTrial.VBox13187.target) :=
  boxMarginAt_mono marginAt_13187 (by decide +kernel)
open private BoxTrial.VBox13191.whole_ok BoxTrial.VBox13191.node_checks BoxTrial.VBox13191.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13191
/-- archive line 13191: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13191 : BoxMarginAt BoxTrial.VBox13191.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox13191.whole_ok BoxTrial.VBox13191.node_checks (by decide +kernel)
theorem marginK_13191 : BoxMarginAt BoxTrial.VBox13191.target (floorOfK 4000 13191 BoxTrial.VBox13191.target) :=
  boxMarginAt_mono marginAt_13191 (by decide +kernel)
open private BoxTrial.VBox13192.whole_ok BoxTrial.VBox13192.node_checks BoxTrial.VBox13192.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13192
/-- archive line 13192: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13192 : BoxMarginAt BoxTrial.VBox13192.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox13192.whole_ok BoxTrial.VBox13192.node_checks (by decide +kernel)
theorem marginK_13192 : BoxMarginAt BoxTrial.VBox13192.target (floorOfK 4000 13192 BoxTrial.VBox13192.target) :=
  boxMarginAt_mono marginAt_13192 (by decide +kernel)
open private BoxTrial.VBox13194.whole_ok BoxTrial.VBox13194.node_checks BoxTrial.VBox13194.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13194
/-- archive line 13194: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13194 : BoxMarginAt BoxTrial.VBox13194.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13194.whole_ok BoxTrial.VBox13194.node_checks (by decide +kernel)
theorem marginK_13194 : BoxMarginAt BoxTrial.VBox13194.target (floorOfK 4000 13194 BoxTrial.VBox13194.target) :=
  boxMarginAt_mono marginAt_13194 (by decide +kernel)
open private BoxTrial.VBox13195.whole_ok BoxTrial.VBox13195.node_checks BoxTrial.VBox13195.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13195
/-- archive line 13195: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13195 : BoxMarginAt BoxTrial.VBox13195.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13195.whole_ok BoxTrial.VBox13195.node_checks (by decide +kernel)
theorem marginK_13195 : BoxMarginAt BoxTrial.VBox13195.target (floorOfK 4000 13195 BoxTrial.VBox13195.target) :=
  boxMarginAt_mono marginAt_13195 (by decide +kernel)
open private BoxTrial.VBox13198.whole_ok BoxTrial.VBox13198.node_checks BoxTrial.VBox13198.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13198
/-- archive line 13198: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13198 : BoxMarginAt BoxTrial.VBox13198.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13198.whole_ok BoxTrial.VBox13198.node_checks (by decide +kernel)
theorem marginK_13198 : BoxMarginAt BoxTrial.VBox13198.target (floorOfK 4000 13198 BoxTrial.VBox13198.target) :=
  boxMarginAt_mono marginAt_13198 (by decide +kernel)
open private BoxTrial.VBox13199.whole_ok BoxTrial.VBox13199.node_checks BoxTrial.VBox13199.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13199
/-- archive line 13199: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13199 : BoxMarginAt BoxTrial.VBox13199.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13199.whole_ok BoxTrial.VBox13199.node_checks (by decide +kernel)
theorem marginK_13199 : BoxMarginAt BoxTrial.VBox13199.target (floorOfK 4000 13199 BoxTrial.VBox13199.target) :=
  boxMarginAt_mono marginAt_13199 (by decide +kernel)
open private BoxTrial.VBox13201.whole_ok BoxTrial.VBox13201.node_checks BoxTrial.VBox13201.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13201
/-- archive line 13201: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13201 : BoxMarginAt BoxTrial.VBox13201.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13201.whole_ok BoxTrial.VBox13201.node_checks (by decide +kernel)
theorem marginK_13201 : BoxMarginAt BoxTrial.VBox13201.target (floorOfK 4000 13201 BoxTrial.VBox13201.target) :=
  boxMarginAt_mono marginAt_13201 (by decide +kernel)
open private BoxTrial.VBox13202.whole_ok BoxTrial.VBox13202.node_checks BoxTrial.VBox13202.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13202
/-- archive line 13202: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13202 : BoxMarginAt BoxTrial.VBox13202.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox13202.whole_ok BoxTrial.VBox13202.node_checks (by decide +kernel)
theorem marginK_13202 : BoxMarginAt BoxTrial.VBox13202.target (floorOfK 4000 13202 BoxTrial.VBox13202.target) :=
  boxMarginAt_mono marginAt_13202 (by decide +kernel)
open private BoxTrial.VBox13207.whole_ok BoxTrial.VBox13207.node_checks BoxTrial.VBox13207.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13207
/-- archive line 13207: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13207 : BoxMarginAt BoxTrial.VBox13207.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13207.whole_ok BoxTrial.VBox13207.node_checks (by decide +kernel)
theorem marginK_13207 : BoxMarginAt BoxTrial.VBox13207.target (floorOfK 4000 13207 BoxTrial.VBox13207.target) :=
  boxMarginAt_mono marginAt_13207 (by decide +kernel)
open private BoxTrial.VBox13208.whole_ok BoxTrial.VBox13208.node_checks BoxTrial.VBox13208.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13208
/-- archive line 13208: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13208 : BoxMarginAt BoxTrial.VBox13208.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13208.whole_ok BoxTrial.VBox13208.node_checks (by decide +kernel)
theorem marginK_13208 : BoxMarginAt BoxTrial.VBox13208.target (floorOfK 4000 13208 BoxTrial.VBox13208.target) :=
  boxMarginAt_mono marginAt_13208 (by decide +kernel)
open private BoxTrial.VBox13210.whole_ok BoxTrial.VBox13210.node_checks BoxTrial.VBox13210.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13210
/-- archive line 13210: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13210 : BoxMarginAt BoxTrial.VBox13210.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13210.whole_ok BoxTrial.VBox13210.node_checks (by decide +kernel)
theorem marginK_13210 : BoxMarginAt BoxTrial.VBox13210.target (floorOfK 4000 13210 BoxTrial.VBox13210.target) :=
  boxMarginAt_mono marginAt_13210 (by decide +kernel)
open private BoxTrial.VBox13211.whole_ok BoxTrial.VBox13211.node_checks BoxTrial.VBox13211.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13211
/-- archive line 13211: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13211 : BoxMarginAt BoxTrial.VBox13211.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13211.whole_ok BoxTrial.VBox13211.node_checks (by decide +kernel)
theorem marginK_13211 : BoxMarginAt BoxTrial.VBox13211.target (floorOfK 4000 13211 BoxTrial.VBox13211.target) :=
  boxMarginAt_mono marginAt_13211 (by decide +kernel)
open private BoxTrial.VBox13214.whole_ok BoxTrial.VBox13214.node_checks BoxTrial.VBox13214.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13214
/-- archive line 13214: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13214 : BoxMarginAt BoxTrial.VBox13214.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13214.whole_ok BoxTrial.VBox13214.node_checks (by decide +kernel)
theorem marginK_13214 : BoxMarginAt BoxTrial.VBox13214.target (floorOfK 4000 13214 BoxTrial.VBox13214.target) :=
  boxMarginAt_mono marginAt_13214 (by decide +kernel)
open private BoxTrial.VBox13215.whole_ok BoxTrial.VBox13215.node_checks BoxTrial.VBox13215.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13215
/-- archive line 13215: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13215 : BoxMarginAt BoxTrial.VBox13215.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13215.whole_ok BoxTrial.VBox13215.node_checks (by decide +kernel)
theorem marginK_13215 : BoxMarginAt BoxTrial.VBox13215.target (floorOfK 4000 13215 BoxTrial.VBox13215.target) :=
  boxMarginAt_mono marginAt_13215 (by decide +kernel)
open private BoxTrial.VBox13217.whole_ok BoxTrial.VBox13217.node_checks BoxTrial.VBox13217.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13217
/-- archive line 13217: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13217 : BoxMarginAt BoxTrial.VBox13217.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13217.whole_ok BoxTrial.VBox13217.node_checks (by decide +kernel)
theorem marginK_13217 : BoxMarginAt BoxTrial.VBox13217.target (floorOfK 4000 13217 BoxTrial.VBox13217.target) :=
  boxMarginAt_mono marginAt_13217 (by decide +kernel)
open private BoxTrial.VBox13219.whole_ok BoxTrial.VBox13219.node_checks BoxTrial.VBox13219.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13219
/-- archive line 13219: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13219 : BoxMarginAt BoxTrial.VBox13219.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13219.whole_ok BoxTrial.VBox13219.node_checks (by decide +kernel)
theorem marginK_13219 : BoxMarginAt BoxTrial.VBox13219.target (floorOfK 4000 13219 BoxTrial.VBox13219.target) :=
  boxMarginAt_mono marginAt_13219 (by decide +kernel)
open private BoxTrial.VBox13220.whole_ok BoxTrial.VBox13220.node_checks BoxTrial.VBox13220.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13220
/-- archive line 13220: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13220 : BoxMarginAt BoxTrial.VBox13220.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13220.whole_ok BoxTrial.VBox13220.node_checks (by decide +kernel)
theorem marginK_13220 : BoxMarginAt BoxTrial.VBox13220.target (floorOfK 4000 13220 BoxTrial.VBox13220.target) :=
  boxMarginAt_mono marginAt_13220 (by decide +kernel)
open private BoxTrial.VBox13224.whole_ok BoxTrial.VBox13224.node_checks BoxTrial.VBox13224.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13224
/-- archive line 13224: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13224 : BoxMarginAt BoxTrial.VBox13224.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13224.whole_ok BoxTrial.VBox13224.node_checks (by decide +kernel)
theorem marginK_13224 : BoxMarginAt BoxTrial.VBox13224.target (floorOfK 4000 13224 BoxTrial.VBox13224.target) :=
  boxMarginAt_mono marginAt_13224 (by decide +kernel)
open private BoxTrial.VBox13226.whole_ok BoxTrial.VBox13226.node_checks BoxTrial.VBox13226.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13226
/-- archive line 13226: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13226 : BoxMarginAt BoxTrial.VBox13226.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13226.whole_ok BoxTrial.VBox13226.node_checks (by decide +kernel)
theorem marginK_13226 : BoxMarginAt BoxTrial.VBox13226.target (floorOfK 4000 13226 BoxTrial.VBox13226.target) :=
  boxMarginAt_mono marginAt_13226 (by decide +kernel)
open private BoxTrial.VBox13229.whole_ok BoxTrial.VBox13229.node_checks BoxTrial.VBox13229.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13229
/-- archive line 13229: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13229 : BoxMarginAt BoxTrial.VBox13229.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13229.whole_ok BoxTrial.VBox13229.node_checks (by decide +kernel)
theorem marginK_13229 : BoxMarginAt BoxTrial.VBox13229.target (floorOfK 4000 13229 BoxTrial.VBox13229.target) :=
  boxMarginAt_mono marginAt_13229 (by decide +kernel)
open private BoxTrial.VBox13233.whole_ok BoxTrial.VBox13233.node_checks BoxTrial.VBox13233.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13233
/-- archive line 13233: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13233 : BoxMarginAt BoxTrial.VBox13233.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13233.whole_ok BoxTrial.VBox13233.node_checks (by decide +kernel)
theorem marginK_13233 : BoxMarginAt BoxTrial.VBox13233.target (floorOfK 4000 13233 BoxTrial.VBox13233.target) :=
  boxMarginAt_mono marginAt_13233 (by decide +kernel)
open private BoxTrial.VBox13242.whole_ok BoxTrial.VBox13242.node_checks BoxTrial.VBox13242.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13242
/-- archive line 13242: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13242 : BoxMarginAt BoxTrial.VBox13242.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox13242.whole_ok BoxTrial.VBox13242.node_checks (by decide +kernel)
theorem marginK_13242 : BoxMarginAt BoxTrial.VBox13242.target (floorOfK 4000 13242 BoxTrial.VBox13242.target) :=
  boxMarginAt_mono marginAt_13242 (by decide +kernel)
open private BoxTrial.VBox13243.whole_ok BoxTrial.VBox13243.node_checks BoxTrial.VBox13243.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13243
/-- archive line 13243: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13243 : BoxMarginAt BoxTrial.VBox13243.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13243.whole_ok BoxTrial.VBox13243.node_checks (by decide +kernel)
theorem marginK_13243 : BoxMarginAt BoxTrial.VBox13243.target (floorOfK 4000 13243 BoxTrial.VBox13243.target) :=
  boxMarginAt_mono marginAt_13243 (by decide +kernel)
open private BoxTrial.VBox13245.whole_ok BoxTrial.VBox13245.node_checks BoxTrial.VBox13245.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13245
/-- archive line 13245: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13245 : BoxMarginAt BoxTrial.VBox13245.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox13245.whole_ok BoxTrial.VBox13245.node_checks (by decide +kernel)
theorem marginK_13245 : BoxMarginAt BoxTrial.VBox13245.target (floorOfK 4000 13245 BoxTrial.VBox13245.target) :=
  boxMarginAt_mono marginAt_13245 (by decide +kernel)
end BoxTrial.VAt_c090
