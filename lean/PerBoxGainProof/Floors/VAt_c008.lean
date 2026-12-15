import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1141
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1142
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1145
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1146
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1148
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1150
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1151
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1156
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1157
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1159
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1161
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1162
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1166
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1167
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1169
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1170
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1173
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1174
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1176
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1177
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1182
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1183
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1185
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1186
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1189
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1190
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1192
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1193
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1197
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1198
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1200
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1204
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1205
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1207
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1215
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1216
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1218
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1219
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1222
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1223
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1225
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1227
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1228
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1232
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1238
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1239
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1246
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1252
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1253
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1262
namespace BoxTrial.VAt_c008
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox1141.whole_ok BoxTrial.VBox1141.node_checks BoxTrial.VBox1141.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1141
/-- archive line 1141: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1141 : BoxMarginAt BoxTrial.VBox1141.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1141.whole_ok BoxTrial.VBox1141.node_checks (by decide +kernel)
theorem marginK_1141 : BoxMarginAt BoxTrial.VBox1141.target (floorOfK 4000 1141 BoxTrial.VBox1141.target) :=
  boxMarginAt_mono marginAt_1141 (by decide +kernel)
open private BoxTrial.VBox1142.whole_ok BoxTrial.VBox1142.node_checks BoxTrial.VBox1142.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1142
/-- archive line 1142: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1142 : BoxMarginAt BoxTrial.VBox1142.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1142.whole_ok BoxTrial.VBox1142.node_checks (by decide +kernel)
theorem marginK_1142 : BoxMarginAt BoxTrial.VBox1142.target (floorOfK 4000 1142 BoxTrial.VBox1142.target) :=
  boxMarginAt_mono marginAt_1142 (by decide +kernel)
open private BoxTrial.VBox1145.whole_ok BoxTrial.VBox1145.node_checks BoxTrial.VBox1145.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1145
/-- archive line 1145: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1145 : BoxMarginAt BoxTrial.VBox1145.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1145.whole_ok BoxTrial.VBox1145.node_checks (by decide +kernel)
theorem marginK_1145 : BoxMarginAt BoxTrial.VBox1145.target (floorOfK 4000 1145 BoxTrial.VBox1145.target) :=
  boxMarginAt_mono marginAt_1145 (by decide +kernel)
open private BoxTrial.VBox1146.whole_ok BoxTrial.VBox1146.node_checks BoxTrial.VBox1146.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1146
/-- archive line 1146: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1146 : BoxMarginAt BoxTrial.VBox1146.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1146.whole_ok BoxTrial.VBox1146.node_checks (by decide +kernel)
theorem marginK_1146 : BoxMarginAt BoxTrial.VBox1146.target (floorOfK 4000 1146 BoxTrial.VBox1146.target) :=
  boxMarginAt_mono marginAt_1146 (by decide +kernel)
open private BoxTrial.VBox1148.whole_ok BoxTrial.VBox1148.node_checks BoxTrial.VBox1148.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1148
/-- archive line 1148: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1148 : BoxMarginAt BoxTrial.VBox1148.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1148.whole_ok BoxTrial.VBox1148.node_checks (by decide +kernel)
theorem marginK_1148 : BoxMarginAt BoxTrial.VBox1148.target (floorOfK 4000 1148 BoxTrial.VBox1148.target) :=
  boxMarginAt_mono marginAt_1148 (by decide +kernel)
open private BoxTrial.VBox1150.whole_ok BoxTrial.VBox1150.node_checks BoxTrial.VBox1150.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1150
/-- archive line 1150: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1150 : BoxMarginAt BoxTrial.VBox1150.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1150.whole_ok BoxTrial.VBox1150.node_checks (by decide +kernel)
theorem marginK_1150 : BoxMarginAt BoxTrial.VBox1150.target (floorOfK 4000 1150 BoxTrial.VBox1150.target) :=
  boxMarginAt_mono marginAt_1150 (by decide +kernel)
open private BoxTrial.VBox1151.whole_ok BoxTrial.VBox1151.node_checks BoxTrial.VBox1151.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1151
/-- archive line 1151: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1151 : BoxMarginAt BoxTrial.VBox1151.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1151.whole_ok BoxTrial.VBox1151.node_checks (by decide +kernel)
theorem marginK_1151 : BoxMarginAt BoxTrial.VBox1151.target (floorOfK 4000 1151 BoxTrial.VBox1151.target) :=
  boxMarginAt_mono marginAt_1151 (by decide +kernel)
open private BoxTrial.VBox1156.whole_ok BoxTrial.VBox1156.node_checks BoxTrial.VBox1156.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1156
/-- archive line 1156: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1156 : BoxMarginAt BoxTrial.VBox1156.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1156.whole_ok BoxTrial.VBox1156.node_checks (by decide +kernel)
theorem marginK_1156 : BoxMarginAt BoxTrial.VBox1156.target (floorOfK 4000 1156 BoxTrial.VBox1156.target) :=
  boxMarginAt_mono marginAt_1156 (by decide +kernel)
open private BoxTrial.VBox1157.whole_ok BoxTrial.VBox1157.node_checks BoxTrial.VBox1157.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1157
/-- archive line 1157: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1157 : BoxMarginAt BoxTrial.VBox1157.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1157.whole_ok BoxTrial.VBox1157.node_checks (by decide +kernel)
theorem marginK_1157 : BoxMarginAt BoxTrial.VBox1157.target (floorOfK 4000 1157 BoxTrial.VBox1157.target) :=
  boxMarginAt_mono marginAt_1157 (by decide +kernel)
open private BoxTrial.VBox1159.whole_ok BoxTrial.VBox1159.node_checks BoxTrial.VBox1159.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1159
/-- archive line 1159: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1159 : BoxMarginAt BoxTrial.VBox1159.target (73/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1159.whole_ok BoxTrial.VBox1159.node_checks (by decide +kernel)
theorem marginK_1159 : BoxMarginAt BoxTrial.VBox1159.target (floorOfK 4000 1159 BoxTrial.VBox1159.target) :=
  boxMarginAt_mono marginAt_1159 (by decide +kernel)
open private BoxTrial.VBox1161.whole_ok BoxTrial.VBox1161.node_checks BoxTrial.VBox1161.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1161
/-- archive line 1161: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1161 : BoxMarginAt BoxTrial.VBox1161.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1161.whole_ok BoxTrial.VBox1161.node_checks (by decide +kernel)
theorem marginK_1161 : BoxMarginAt BoxTrial.VBox1161.target (floorOfK 4000 1161 BoxTrial.VBox1161.target) :=
  boxMarginAt_mono marginAt_1161 (by decide +kernel)
open private BoxTrial.VBox1162.whole_ok BoxTrial.VBox1162.node_checks BoxTrial.VBox1162.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1162
/-- archive line 1162: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1162 : BoxMarginAt BoxTrial.VBox1162.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1162.whole_ok BoxTrial.VBox1162.node_checks (by decide +kernel)
theorem marginK_1162 : BoxMarginAt BoxTrial.VBox1162.target (floorOfK 4000 1162 BoxTrial.VBox1162.target) :=
  boxMarginAt_mono marginAt_1162 (by decide +kernel)
open private BoxTrial.VBox1166.whole_ok BoxTrial.VBox1166.node_checks BoxTrial.VBox1166.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1166
/-- archive line 1166: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1166 : BoxMarginAt BoxTrial.VBox1166.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox1166.whole_ok BoxTrial.VBox1166.node_checks (by decide +kernel)
theorem marginK_1166 : BoxMarginAt BoxTrial.VBox1166.target (floorOfK 4000 1166 BoxTrial.VBox1166.target) :=
  boxMarginAt_mono marginAt_1166 (by decide +kernel)
open private BoxTrial.VBox1167.whole_ok BoxTrial.VBox1167.node_checks BoxTrial.VBox1167.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1167
/-- archive line 1167: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1167 : BoxMarginAt BoxTrial.VBox1167.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1167.whole_ok BoxTrial.VBox1167.node_checks (by decide +kernel)
theorem marginK_1167 : BoxMarginAt BoxTrial.VBox1167.target (floorOfK 4000 1167 BoxTrial.VBox1167.target) :=
  boxMarginAt_mono marginAt_1167 (by decide +kernel)
open private BoxTrial.VBox1169.whole_ok BoxTrial.VBox1169.node_checks BoxTrial.VBox1169.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1169
/-- archive line 1169: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1169 : BoxMarginAt BoxTrial.VBox1169.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1169.whole_ok BoxTrial.VBox1169.node_checks (by decide +kernel)
theorem marginK_1169 : BoxMarginAt BoxTrial.VBox1169.target (floorOfK 4000 1169 BoxTrial.VBox1169.target) :=
  boxMarginAt_mono marginAt_1169 (by decide +kernel)
open private BoxTrial.VBox1170.whole_ok BoxTrial.VBox1170.node_checks BoxTrial.VBox1170.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1170
/-- archive line 1170: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1170 : BoxMarginAt BoxTrial.VBox1170.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1170.whole_ok BoxTrial.VBox1170.node_checks (by decide +kernel)
theorem marginK_1170 : BoxMarginAt BoxTrial.VBox1170.target (floorOfK 4000 1170 BoxTrial.VBox1170.target) :=
  boxMarginAt_mono marginAt_1170 (by decide +kernel)
open private BoxTrial.VBox1173.whole_ok BoxTrial.VBox1173.node_checks BoxTrial.VBox1173.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1173
/-- archive line 1173: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1173 : BoxMarginAt BoxTrial.VBox1173.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1173.whole_ok BoxTrial.VBox1173.node_checks (by decide +kernel)
theorem marginK_1173 : BoxMarginAt BoxTrial.VBox1173.target (floorOfK 4000 1173 BoxTrial.VBox1173.target) :=
  boxMarginAt_mono marginAt_1173 (by decide +kernel)
open private BoxTrial.VBox1174.whole_ok BoxTrial.VBox1174.node_checks BoxTrial.VBox1174.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1174
/-- archive line 1174: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1174 : BoxMarginAt BoxTrial.VBox1174.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1174.whole_ok BoxTrial.VBox1174.node_checks (by decide +kernel)
theorem marginK_1174 : BoxMarginAt BoxTrial.VBox1174.target (floorOfK 4000 1174 BoxTrial.VBox1174.target) :=
  boxMarginAt_mono marginAt_1174 (by decide +kernel)
open private BoxTrial.VBox1176.whole_ok BoxTrial.VBox1176.node_checks BoxTrial.VBox1176.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1176
/-- archive line 1176: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1176 : BoxMarginAt BoxTrial.VBox1176.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1176.whole_ok BoxTrial.VBox1176.node_checks (by decide +kernel)
theorem marginK_1176 : BoxMarginAt BoxTrial.VBox1176.target (floorOfK 4000 1176 BoxTrial.VBox1176.target) :=
  boxMarginAt_mono marginAt_1176 (by decide +kernel)
open private BoxTrial.VBox1177.whole_ok BoxTrial.VBox1177.node_checks BoxTrial.VBox1177.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1177
/-- archive line 1177: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1177 : BoxMarginAt BoxTrial.VBox1177.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1177.whole_ok BoxTrial.VBox1177.node_checks (by decide +kernel)
theorem marginK_1177 : BoxMarginAt BoxTrial.VBox1177.target (floorOfK 4000 1177 BoxTrial.VBox1177.target) :=
  boxMarginAt_mono marginAt_1177 (by decide +kernel)
open private BoxTrial.VBox1182.whole_ok BoxTrial.VBox1182.node_checks BoxTrial.VBox1182.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1182
/-- archive line 1182: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1182 : BoxMarginAt BoxTrial.VBox1182.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1182.whole_ok BoxTrial.VBox1182.node_checks (by decide +kernel)
theorem marginK_1182 : BoxMarginAt BoxTrial.VBox1182.target (floorOfK 4000 1182 BoxTrial.VBox1182.target) :=
  boxMarginAt_mono marginAt_1182 (by decide +kernel)
open private BoxTrial.VBox1183.whole_ok BoxTrial.VBox1183.node_checks BoxTrial.VBox1183.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1183
/-- archive line 1183: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1183 : BoxMarginAt BoxTrial.VBox1183.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1183.whole_ok BoxTrial.VBox1183.node_checks (by decide +kernel)
theorem marginK_1183 : BoxMarginAt BoxTrial.VBox1183.target (floorOfK 4000 1183 BoxTrial.VBox1183.target) :=
  boxMarginAt_mono marginAt_1183 (by decide +kernel)
open private BoxTrial.VBox1185.whole_ok BoxTrial.VBox1185.node_checks BoxTrial.VBox1185.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1185
/-- archive line 1185: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1185 : BoxMarginAt BoxTrial.VBox1185.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1185.whole_ok BoxTrial.VBox1185.node_checks (by decide +kernel)
theorem marginK_1185 : BoxMarginAt BoxTrial.VBox1185.target (floorOfK 4000 1185 BoxTrial.VBox1185.target) :=
  boxMarginAt_mono marginAt_1185 (by decide +kernel)
open private BoxTrial.VBox1186.whole_ok BoxTrial.VBox1186.node_checks BoxTrial.VBox1186.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1186
/-- archive line 1186: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1186 : BoxMarginAt BoxTrial.VBox1186.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1186.whole_ok BoxTrial.VBox1186.node_checks (by decide +kernel)
theorem marginK_1186 : BoxMarginAt BoxTrial.VBox1186.target (floorOfK 4000 1186 BoxTrial.VBox1186.target) :=
  boxMarginAt_mono marginAt_1186 (by decide +kernel)
open private BoxTrial.VBox1189.whole_ok BoxTrial.VBox1189.node_checks BoxTrial.VBox1189.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1189
/-- archive line 1189: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1189 : BoxMarginAt BoxTrial.VBox1189.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1189.whole_ok BoxTrial.VBox1189.node_checks (by decide +kernel)
theorem marginK_1189 : BoxMarginAt BoxTrial.VBox1189.target (floorOfK 4000 1189 BoxTrial.VBox1189.target) :=
  boxMarginAt_mono marginAt_1189 (by decide +kernel)
open private BoxTrial.VBox1190.whole_ok BoxTrial.VBox1190.node_checks BoxTrial.VBox1190.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1190
/-- archive line 1190: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1190 : BoxMarginAt BoxTrial.VBox1190.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1190.whole_ok BoxTrial.VBox1190.node_checks (by decide +kernel)
theorem marginK_1190 : BoxMarginAt BoxTrial.VBox1190.target (floorOfK 4000 1190 BoxTrial.VBox1190.target) :=
  boxMarginAt_mono marginAt_1190 (by decide +kernel)
open private BoxTrial.VBox1192.whole_ok BoxTrial.VBox1192.node_checks BoxTrial.VBox1192.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1192
/-- archive line 1192: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1192 : BoxMarginAt BoxTrial.VBox1192.target (6/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox1192.whole_ok BoxTrial.VBox1192.node_checks (by decide +kernel)
theorem marginK_1192 : BoxMarginAt BoxTrial.VBox1192.target (floorOfK 4000 1192 BoxTrial.VBox1192.target) :=
  boxMarginAt_mono marginAt_1192 (by decide +kernel)
open private BoxTrial.VBox1193.whole_ok BoxTrial.VBox1193.node_checks BoxTrial.VBox1193.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1193
/-- archive line 1193: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1193 : BoxMarginAt BoxTrial.VBox1193.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1193.whole_ok BoxTrial.VBox1193.node_checks (by decide +kernel)
theorem marginK_1193 : BoxMarginAt BoxTrial.VBox1193.target (floorOfK 4000 1193 BoxTrial.VBox1193.target) :=
  boxMarginAt_mono marginAt_1193 (by decide +kernel)
open private BoxTrial.VBox1197.whole_ok BoxTrial.VBox1197.node_checks BoxTrial.VBox1197.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1197
/-- archive line 1197: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1197 : BoxMarginAt BoxTrial.VBox1197.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1197.whole_ok BoxTrial.VBox1197.node_checks (by decide +kernel)
theorem marginK_1197 : BoxMarginAt BoxTrial.VBox1197.target (floorOfK 4000 1197 BoxTrial.VBox1197.target) :=
  boxMarginAt_mono marginAt_1197 (by decide +kernel)
open private BoxTrial.VBox1198.whole_ok BoxTrial.VBox1198.node_checks BoxTrial.VBox1198.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1198
/-- archive line 1198: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1198 : BoxMarginAt BoxTrial.VBox1198.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1198.whole_ok BoxTrial.VBox1198.node_checks (by decide +kernel)
theorem marginK_1198 : BoxMarginAt BoxTrial.VBox1198.target (floorOfK 4000 1198 BoxTrial.VBox1198.target) :=
  boxMarginAt_mono marginAt_1198 (by decide +kernel)
open private BoxTrial.VBox1200.whole_ok BoxTrial.VBox1200.node_checks BoxTrial.VBox1200.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1200
/-- archive line 1200: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1200 : BoxMarginAt BoxTrial.VBox1200.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1200.whole_ok BoxTrial.VBox1200.node_checks (by decide +kernel)
theorem marginK_1200 : BoxMarginAt BoxTrial.VBox1200.target (floorOfK 4000 1200 BoxTrial.VBox1200.target) :=
  boxMarginAt_mono marginAt_1200 (by decide +kernel)
open private BoxTrial.VBox1204.whole_ok BoxTrial.VBox1204.node_checks BoxTrial.VBox1204.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1204
/-- archive line 1204: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1204 : BoxMarginAt BoxTrial.VBox1204.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1204.whole_ok BoxTrial.VBox1204.node_checks (by decide +kernel)
theorem marginK_1204 : BoxMarginAt BoxTrial.VBox1204.target (floorOfK 4000 1204 BoxTrial.VBox1204.target) :=
  boxMarginAt_mono marginAt_1204 (by decide +kernel)
open private BoxTrial.VBox1205.whole_ok BoxTrial.VBox1205.node_checks BoxTrial.VBox1205.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1205
/-- archive line 1205: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1205 : BoxMarginAt BoxTrial.VBox1205.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1205.whole_ok BoxTrial.VBox1205.node_checks (by decide +kernel)
theorem marginK_1205 : BoxMarginAt BoxTrial.VBox1205.target (floorOfK 4000 1205 BoxTrial.VBox1205.target) :=
  boxMarginAt_mono marginAt_1205 (by decide +kernel)
open private BoxTrial.VBox1207.whole_ok BoxTrial.VBox1207.node_checks BoxTrial.VBox1207.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1207
/-- archive line 1207: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1207 : BoxMarginAt BoxTrial.VBox1207.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1207.whole_ok BoxTrial.VBox1207.node_checks (by decide +kernel)
theorem marginK_1207 : BoxMarginAt BoxTrial.VBox1207.target (floorOfK 4000 1207 BoxTrial.VBox1207.target) :=
  boxMarginAt_mono marginAt_1207 (by decide +kernel)
open private BoxTrial.VBox1215.whole_ok BoxTrial.VBox1215.node_checks BoxTrial.VBox1215.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1215
/-- archive line 1215: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1215 : BoxMarginAt BoxTrial.VBox1215.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1215.whole_ok BoxTrial.VBox1215.node_checks (by decide +kernel)
theorem marginK_1215 : BoxMarginAt BoxTrial.VBox1215.target (floorOfK 4000 1215 BoxTrial.VBox1215.target) :=
  boxMarginAt_mono marginAt_1215 (by decide +kernel)
open private BoxTrial.VBox1216.whole_ok BoxTrial.VBox1216.node_checks BoxTrial.VBox1216.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1216
/-- archive line 1216: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1216 : BoxMarginAt BoxTrial.VBox1216.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1216.whole_ok BoxTrial.VBox1216.node_checks (by decide +kernel)
theorem marginK_1216 : BoxMarginAt BoxTrial.VBox1216.target (floorOfK 4000 1216 BoxTrial.VBox1216.target) :=
  boxMarginAt_mono marginAt_1216 (by decide +kernel)
open private BoxTrial.VBox1218.whole_ok BoxTrial.VBox1218.node_checks BoxTrial.VBox1218.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1218
/-- archive line 1218: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1218 : BoxMarginAt BoxTrial.VBox1218.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1218.whole_ok BoxTrial.VBox1218.node_checks (by decide +kernel)
theorem marginK_1218 : BoxMarginAt BoxTrial.VBox1218.target (floorOfK 4000 1218 BoxTrial.VBox1218.target) :=
  boxMarginAt_mono marginAt_1218 (by decide +kernel)
open private BoxTrial.VBox1219.whole_ok BoxTrial.VBox1219.node_checks BoxTrial.VBox1219.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1219
/-- archive line 1219: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1219 : BoxMarginAt BoxTrial.VBox1219.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1219.whole_ok BoxTrial.VBox1219.node_checks (by decide +kernel)
theorem marginK_1219 : BoxMarginAt BoxTrial.VBox1219.target (floorOfK 4000 1219 BoxTrial.VBox1219.target) :=
  boxMarginAt_mono marginAt_1219 (by decide +kernel)
open private BoxTrial.VBox1222.whole_ok BoxTrial.VBox1222.node_checks BoxTrial.VBox1222.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1222
/-- archive line 1222: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1222 : BoxMarginAt BoxTrial.VBox1222.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox1222.whole_ok BoxTrial.VBox1222.node_checks (by decide +kernel)
theorem marginK_1222 : BoxMarginAt BoxTrial.VBox1222.target (floorOfK 4000 1222 BoxTrial.VBox1222.target) :=
  boxMarginAt_mono marginAt_1222 (by decide +kernel)
open private BoxTrial.VBox1223.whole_ok BoxTrial.VBox1223.node_checks BoxTrial.VBox1223.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1223
/-- archive line 1223: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1223 : BoxMarginAt BoxTrial.VBox1223.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1223.whole_ok BoxTrial.VBox1223.node_checks (by decide +kernel)
theorem marginK_1223 : BoxMarginAt BoxTrial.VBox1223.target (floorOfK 4000 1223 BoxTrial.VBox1223.target) :=
  boxMarginAt_mono marginAt_1223 (by decide +kernel)
open private BoxTrial.VBox1225.whole_ok BoxTrial.VBox1225.node_checks BoxTrial.VBox1225.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1225
/-- archive line 1225: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1225 : BoxMarginAt BoxTrial.VBox1225.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1225.whole_ok BoxTrial.VBox1225.node_checks (by decide +kernel)
theorem marginK_1225 : BoxMarginAt BoxTrial.VBox1225.target (floorOfK 4000 1225 BoxTrial.VBox1225.target) :=
  boxMarginAt_mono marginAt_1225 (by decide +kernel)
open private BoxTrial.VBox1227.whole_ok BoxTrial.VBox1227.node_checks BoxTrial.VBox1227.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1227
/-- archive line 1227: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1227 : BoxMarginAt BoxTrial.VBox1227.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1227.whole_ok BoxTrial.VBox1227.node_checks (by decide +kernel)
theorem marginK_1227 : BoxMarginAt BoxTrial.VBox1227.target (floorOfK 4000 1227 BoxTrial.VBox1227.target) :=
  boxMarginAt_mono marginAt_1227 (by decide +kernel)
open private BoxTrial.VBox1228.whole_ok BoxTrial.VBox1228.node_checks BoxTrial.VBox1228.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1228
/-- archive line 1228: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1228 : BoxMarginAt BoxTrial.VBox1228.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1228.whole_ok BoxTrial.VBox1228.node_checks (by decide +kernel)
theorem marginK_1228 : BoxMarginAt BoxTrial.VBox1228.target (floorOfK 4000 1228 BoxTrial.VBox1228.target) :=
  boxMarginAt_mono marginAt_1228 (by decide +kernel)
open private BoxTrial.VBox1232.whole_ok BoxTrial.VBox1232.node_checks BoxTrial.VBox1232.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1232
/-- archive line 1232: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1232 : BoxMarginAt BoxTrial.VBox1232.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1232.whole_ok BoxTrial.VBox1232.node_checks (by decide +kernel)
theorem marginK_1232 : BoxMarginAt BoxTrial.VBox1232.target (floorOfK 4000 1232 BoxTrial.VBox1232.target) :=
  boxMarginAt_mono marginAt_1232 (by decide +kernel)
open private BoxTrial.VBox1238.whole_ok BoxTrial.VBox1238.node_checks BoxTrial.VBox1238.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1238
/-- archive line 1238: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1238 : BoxMarginAt BoxTrial.VBox1238.target (4/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1238.whole_ok BoxTrial.VBox1238.node_checks (by decide +kernel)
theorem marginK_1238 : BoxMarginAt BoxTrial.VBox1238.target (floorOfK 4000 1238 BoxTrial.VBox1238.target) :=
  boxMarginAt_mono marginAt_1238 (by decide +kernel)
open private BoxTrial.VBox1239.whole_ok BoxTrial.VBox1239.node_checks BoxTrial.VBox1239.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1239
/-- archive line 1239: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1239 : BoxMarginAt BoxTrial.VBox1239.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1239.whole_ok BoxTrial.VBox1239.node_checks (by decide +kernel)
theorem marginK_1239 : BoxMarginAt BoxTrial.VBox1239.target (floorOfK 4000 1239 BoxTrial.VBox1239.target) :=
  boxMarginAt_mono marginAt_1239 (by decide +kernel)
open private BoxTrial.VBox1246.whole_ok BoxTrial.VBox1246.node_checks BoxTrial.VBox1246.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1246
/-- archive line 1246: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1246 : BoxMarginAt BoxTrial.VBox1246.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1246.whole_ok BoxTrial.VBox1246.node_checks (by decide +kernel)
theorem marginK_1246 : BoxMarginAt BoxTrial.VBox1246.target (floorOfK 4000 1246 BoxTrial.VBox1246.target) :=
  boxMarginAt_mono marginAt_1246 (by decide +kernel)
open private BoxTrial.VBox1252.whole_ok BoxTrial.VBox1252.node_checks BoxTrial.VBox1252.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1252
/-- archive line 1252: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1252 : BoxMarginAt BoxTrial.VBox1252.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1252.whole_ok BoxTrial.VBox1252.node_checks (by decide +kernel)
theorem marginK_1252 : BoxMarginAt BoxTrial.VBox1252.target (floorOfK 4000 1252 BoxTrial.VBox1252.target) :=
  boxMarginAt_mono marginAt_1252 (by decide +kernel)
open private BoxTrial.VBox1253.whole_ok BoxTrial.VBox1253.node_checks BoxTrial.VBox1253.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1253
/-- archive line 1253: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1253 : BoxMarginAt BoxTrial.VBox1253.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1253.whole_ok BoxTrial.VBox1253.node_checks (by decide +kernel)
theorem marginK_1253 : BoxMarginAt BoxTrial.VBox1253.target (floorOfK 4000 1253 BoxTrial.VBox1253.target) :=
  boxMarginAt_mono marginAt_1253 (by decide +kernel)
open private BoxTrial.VBox1262.whole_ok BoxTrial.VBox1262.node_checks BoxTrial.VBox1262.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1262
/-- archive line 1262: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1262 : BoxMarginAt BoxTrial.VBox1262.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox1262.whole_ok BoxTrial.VBox1262.node_checks (by decide +kernel)
theorem marginK_1262 : BoxMarginAt BoxTrial.VBox1262.target (floorOfK 4000 1262 BoxTrial.VBox1262.target) :=
  boxMarginAt_mono marginAt_1262 (by decide +kernel)
end BoxTrial.VAt_c008
