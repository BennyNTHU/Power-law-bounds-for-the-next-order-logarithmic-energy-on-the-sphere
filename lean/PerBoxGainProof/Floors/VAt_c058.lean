import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7999
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8002
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8004
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8007
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8009
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8042
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8086
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8087
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8090
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8093
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8094
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8096
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8097
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8134
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8173
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8174
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8177
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8180
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8181
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8183
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8184
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8188
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8189
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8191
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8192
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8196
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8197
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8199
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8200
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8203
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8204
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8206
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8207
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8213
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8216
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8219
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8220
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8222
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8223
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8227
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8228
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8230
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8232
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8233
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8237
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8238
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8240
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8241
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8244
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8245
namespace BoxTrial.VAt_c058
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox7999.whole_ok BoxTrial.VBox7999.node_checks BoxTrial.VBox7999.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7999
/-- archive line 7999: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7999 : BoxMarginAt BoxTrial.VBox7999.target (3/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7999.whole_ok BoxTrial.VBox7999.node_checks (by decide +kernel)
theorem marginK_7999 : BoxMarginAt BoxTrial.VBox7999.target (floorOfK 4000 7999 BoxTrial.VBox7999.target) :=
  boxMarginAt_mono marginAt_7999 (by decide +kernel)
open private BoxTrial.VBox8002.whole_ok BoxTrial.VBox8002.node_checks BoxTrial.VBox8002.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8002
/-- archive line 8002: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8002 : BoxMarginAt BoxTrial.VBox8002.target (47/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8002.whole_ok BoxTrial.VBox8002.node_checks (by decide +kernel)
theorem marginK_8002 : BoxMarginAt BoxTrial.VBox8002.target (floorOfK 4000 8002 BoxTrial.VBox8002.target) :=
  boxMarginAt_mono marginAt_8002 (by decide +kernel)
open private BoxTrial.VBox8004.whole_ok BoxTrial.VBox8004.node_checks BoxTrial.VBox8004.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8004
/-- archive line 8004: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8004 : BoxMarginAt BoxTrial.VBox8004.target (81/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8004.whole_ok BoxTrial.VBox8004.node_checks (by decide +kernel)
theorem marginK_8004 : BoxMarginAt BoxTrial.VBox8004.target (floorOfK 4000 8004 BoxTrial.VBox8004.target) :=
  boxMarginAt_mono marginAt_8004 (by decide +kernel)
open private BoxTrial.VBox8007.whole_ok BoxTrial.VBox8007.node_checks BoxTrial.VBox8007.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8007
/-- archive line 8007: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8007 : BoxMarginAt BoxTrial.VBox8007.target (13/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8007.whole_ok BoxTrial.VBox8007.node_checks (by decide +kernel)
theorem marginK_8007 : BoxMarginAt BoxTrial.VBox8007.target (floorOfK 4000 8007 BoxTrial.VBox8007.target) :=
  boxMarginAt_mono marginAt_8007 (by decide +kernel)
open private BoxTrial.VBox8009.whole_ok BoxTrial.VBox8009.node_checks BoxTrial.VBox8009.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8009
/-- archive line 8009: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8009 : BoxMarginAt BoxTrial.VBox8009.target (29/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8009.whole_ok BoxTrial.VBox8009.node_checks (by decide +kernel)
theorem marginK_8009 : BoxMarginAt BoxTrial.VBox8009.target (floorOfK 4000 8009 BoxTrial.VBox8009.target) :=
  boxMarginAt_mono marginAt_8009 (by decide +kernel)
open private BoxTrial.VBox8042.whole_ok BoxTrial.VBox8042.node_checks BoxTrial.VBox8042.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8042
/-- archive line 8042: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8042 : BoxMarginAt BoxTrial.VBox8042.target (11/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8042.whole_ok BoxTrial.VBox8042.node_checks (by decide +kernel)
theorem marginK_8042 : BoxMarginAt BoxTrial.VBox8042.target (floorOfK 4000 8042 BoxTrial.VBox8042.target) :=
  boxMarginAt_mono marginAt_8042 (by decide +kernel)
open private BoxTrial.VBox8086.whole_ok BoxTrial.VBox8086.node_checks BoxTrial.VBox8086.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8086
/-- archive line 8086: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8086 : BoxMarginAt BoxTrial.VBox8086.target (51/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8086.whole_ok BoxTrial.VBox8086.node_checks (by decide +kernel)
theorem marginK_8086 : BoxMarginAt BoxTrial.VBox8086.target (floorOfK 4000 8086 BoxTrial.VBox8086.target) :=
  boxMarginAt_mono marginAt_8086 (by decide +kernel)
open private BoxTrial.VBox8087.whole_ok BoxTrial.VBox8087.node_checks BoxTrial.VBox8087.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8087
/-- archive line 8087: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8087 : BoxMarginAt BoxTrial.VBox8087.target (27/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8087.whole_ok BoxTrial.VBox8087.node_checks (by decide +kernel)
theorem marginK_8087 : BoxMarginAt BoxTrial.VBox8087.target (floorOfK 4000 8087 BoxTrial.VBox8087.target) :=
  boxMarginAt_mono marginAt_8087 (by decide +kernel)
open private BoxTrial.VBox8090.whole_ok BoxTrial.VBox8090.node_checks BoxTrial.VBox8090.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8090
/-- archive line 8090: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8090 : BoxMarginAt BoxTrial.VBox8090.target (9/5000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8090.whole_ok BoxTrial.VBox8090.node_checks (by decide +kernel)
theorem marginK_8090 : BoxMarginAt BoxTrial.VBox8090.target (floorOfK 4000 8090 BoxTrial.VBox8090.target) :=
  boxMarginAt_mono marginAt_8090 (by decide +kernel)
open private BoxTrial.VBox8093.whole_ok BoxTrial.VBox8093.node_checks BoxTrial.VBox8093.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8093
/-- archive line 8093: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8093 : BoxMarginAt BoxTrial.VBox8093.target (1/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox8093.whole_ok BoxTrial.VBox8093.node_checks (by decide +kernel)
theorem marginK_8093 : BoxMarginAt BoxTrial.VBox8093.target (floorOfK 4000 8093 BoxTrial.VBox8093.target) :=
  boxMarginAt_mono marginAt_8093 (by decide +kernel)
open private BoxTrial.VBox8094.whole_ok BoxTrial.VBox8094.node_checks BoxTrial.VBox8094.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8094
/-- archive line 8094: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8094 : BoxMarginAt BoxTrial.VBox8094.target (11/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8094.whole_ok BoxTrial.VBox8094.node_checks (by decide +kernel)
theorem marginK_8094 : BoxMarginAt BoxTrial.VBox8094.target (floorOfK 4000 8094 BoxTrial.VBox8094.target) :=
  boxMarginAt_mono marginAt_8094 (by decide +kernel)
open private BoxTrial.VBox8096.whole_ok BoxTrial.VBox8096.node_checks BoxTrial.VBox8096.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8096
/-- archive line 8096: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8096 : BoxMarginAt BoxTrial.VBox8096.target (29/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8096.whole_ok BoxTrial.VBox8096.node_checks (by decide +kernel)
theorem marginK_8096 : BoxMarginAt BoxTrial.VBox8096.target (floorOfK 4000 8096 BoxTrial.VBox8096.target) :=
  boxMarginAt_mono marginAt_8096 (by decide +kernel)
open private BoxTrial.VBox8097.whole_ok BoxTrial.VBox8097.node_checks BoxTrial.VBox8097.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8097
/-- archive line 8097: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8097 : BoxMarginAt BoxTrial.VBox8097.target (37/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8097.whole_ok BoxTrial.VBox8097.node_checks (by decide +kernel)
theorem marginK_8097 : BoxMarginAt BoxTrial.VBox8097.target (floorOfK 4000 8097 BoxTrial.VBox8097.target) :=
  boxMarginAt_mono marginAt_8097 (by decide +kernel)
open private BoxTrial.VBox8134.whole_ok BoxTrial.VBox8134.node_checks BoxTrial.VBox8134.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8134
/-- archive line 8134: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8134 : BoxMarginAt BoxTrial.VBox8134.target (7/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8134.whole_ok BoxTrial.VBox8134.node_checks (by decide +kernel)
theorem marginK_8134 : BoxMarginAt BoxTrial.VBox8134.target (floorOfK 4000 8134 BoxTrial.VBox8134.target) :=
  boxMarginAt_mono marginAt_8134 (by decide +kernel)
open private BoxTrial.VBox8173.whole_ok BoxTrial.VBox8173.node_checks BoxTrial.VBox8173.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8173
/-- archive line 8173: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8173 : BoxMarginAt BoxTrial.VBox8173.target (19/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8173.whole_ok BoxTrial.VBox8173.node_checks (by decide +kernel)
theorem marginK_8173 : BoxMarginAt BoxTrial.VBox8173.target (floorOfK 4000 8173 BoxTrial.VBox8173.target) :=
  boxMarginAt_mono marginAt_8173 (by decide +kernel)
open private BoxTrial.VBox8174.whole_ok BoxTrial.VBox8174.node_checks BoxTrial.VBox8174.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8174
/-- archive line 8174: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8174 : BoxMarginAt BoxTrial.VBox8174.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox8174.whole_ok BoxTrial.VBox8174.node_checks (by decide +kernel)
theorem marginK_8174 : BoxMarginAt BoxTrial.VBox8174.target (floorOfK 4000 8174 BoxTrial.VBox8174.target) :=
  boxMarginAt_mono marginAt_8174 (by decide +kernel)
open private BoxTrial.VBox8177.whole_ok BoxTrial.VBox8177.node_checks BoxTrial.VBox8177.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8177
/-- archive line 8177: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8177 : BoxMarginAt BoxTrial.VBox8177.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8177.whole_ok BoxTrial.VBox8177.node_checks (by decide +kernel)
theorem marginK_8177 : BoxMarginAt BoxTrial.VBox8177.target (floorOfK 4000 8177 BoxTrial.VBox8177.target) :=
  boxMarginAt_mono marginAt_8177 (by decide +kernel)
open private BoxTrial.VBox8180.whole_ok BoxTrial.VBox8180.node_checks BoxTrial.VBox8180.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8180
/-- archive line 8180: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8180 : BoxMarginAt BoxTrial.VBox8180.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox8180.whole_ok BoxTrial.VBox8180.node_checks (by decide +kernel)
theorem marginK_8180 : BoxMarginAt BoxTrial.VBox8180.target (floorOfK 4000 8180 BoxTrial.VBox8180.target) :=
  boxMarginAt_mono marginAt_8180 (by decide +kernel)
open private BoxTrial.VBox8181.whole_ok BoxTrial.VBox8181.node_checks BoxTrial.VBox8181.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8181
/-- archive line 8181: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8181 : BoxMarginAt BoxTrial.VBox8181.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8181.whole_ok BoxTrial.VBox8181.node_checks (by decide +kernel)
theorem marginK_8181 : BoxMarginAt BoxTrial.VBox8181.target (floorOfK 4000 8181 BoxTrial.VBox8181.target) :=
  boxMarginAt_mono marginAt_8181 (by decide +kernel)
open private BoxTrial.VBox8183.whole_ok BoxTrial.VBox8183.node_checks BoxTrial.VBox8183.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8183
/-- archive line 8183: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8183 : BoxMarginAt BoxTrial.VBox8183.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8183.whole_ok BoxTrial.VBox8183.node_checks (by decide +kernel)
theorem marginK_8183 : BoxMarginAt BoxTrial.VBox8183.target (floorOfK 4000 8183 BoxTrial.VBox8183.target) :=
  boxMarginAt_mono marginAt_8183 (by decide +kernel)
open private BoxTrial.VBox8184.whole_ok BoxTrial.VBox8184.node_checks BoxTrial.VBox8184.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8184
/-- archive line 8184: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8184 : BoxMarginAt BoxTrial.VBox8184.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8184.whole_ok BoxTrial.VBox8184.node_checks (by decide +kernel)
theorem marginK_8184 : BoxMarginAt BoxTrial.VBox8184.target (floorOfK 4000 8184 BoxTrial.VBox8184.target) :=
  boxMarginAt_mono marginAt_8184 (by decide +kernel)
open private BoxTrial.VBox8188.whole_ok BoxTrial.VBox8188.node_checks BoxTrial.VBox8188.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8188
/-- archive line 8188: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8188 : BoxMarginAt BoxTrial.VBox8188.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8188.whole_ok BoxTrial.VBox8188.node_checks (by decide +kernel)
theorem marginK_8188 : BoxMarginAt BoxTrial.VBox8188.target (floorOfK 4000 8188 BoxTrial.VBox8188.target) :=
  boxMarginAt_mono marginAt_8188 (by decide +kernel)
open private BoxTrial.VBox8189.whole_ok BoxTrial.VBox8189.node_checks BoxTrial.VBox8189.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8189
/-- archive line 8189: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8189 : BoxMarginAt BoxTrial.VBox8189.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8189.whole_ok BoxTrial.VBox8189.node_checks (by decide +kernel)
theorem marginK_8189 : BoxMarginAt BoxTrial.VBox8189.target (floorOfK 4000 8189 BoxTrial.VBox8189.target) :=
  boxMarginAt_mono marginAt_8189 (by decide +kernel)
open private BoxTrial.VBox8191.whole_ok BoxTrial.VBox8191.node_checks BoxTrial.VBox8191.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8191
/-- archive line 8191: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8191 : BoxMarginAt BoxTrial.VBox8191.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8191.whole_ok BoxTrial.VBox8191.node_checks (by decide +kernel)
theorem marginK_8191 : BoxMarginAt BoxTrial.VBox8191.target (floorOfK 4000 8191 BoxTrial.VBox8191.target) :=
  boxMarginAt_mono marginAt_8191 (by decide +kernel)
open private BoxTrial.VBox8192.whole_ok BoxTrial.VBox8192.node_checks BoxTrial.VBox8192.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8192
/-- archive line 8192: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8192 : BoxMarginAt BoxTrial.VBox8192.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox8192.whole_ok BoxTrial.VBox8192.node_checks (by decide +kernel)
theorem marginK_8192 : BoxMarginAt BoxTrial.VBox8192.target (floorOfK 4000 8192 BoxTrial.VBox8192.target) :=
  boxMarginAt_mono marginAt_8192 (by decide +kernel)
open private BoxTrial.VBox8196.whole_ok BoxTrial.VBox8196.node_checks BoxTrial.VBox8196.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8196
/-- archive line 8196: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8196 : BoxMarginAt BoxTrial.VBox8196.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8196.whole_ok BoxTrial.VBox8196.node_checks (by decide +kernel)
theorem marginK_8196 : BoxMarginAt BoxTrial.VBox8196.target (floorOfK 4000 8196 BoxTrial.VBox8196.target) :=
  boxMarginAt_mono marginAt_8196 (by decide +kernel)
open private BoxTrial.VBox8197.whole_ok BoxTrial.VBox8197.node_checks BoxTrial.VBox8197.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8197
/-- archive line 8197: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8197 : BoxMarginAt BoxTrial.VBox8197.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8197.whole_ok BoxTrial.VBox8197.node_checks (by decide +kernel)
theorem marginK_8197 : BoxMarginAt BoxTrial.VBox8197.target (floorOfK 4000 8197 BoxTrial.VBox8197.target) :=
  boxMarginAt_mono marginAt_8197 (by decide +kernel)
open private BoxTrial.VBox8199.whole_ok BoxTrial.VBox8199.node_checks BoxTrial.VBox8199.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8199
/-- archive line 8199: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8199 : BoxMarginAt BoxTrial.VBox8199.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox8199.whole_ok BoxTrial.VBox8199.node_checks (by decide +kernel)
theorem marginK_8199 : BoxMarginAt BoxTrial.VBox8199.target (floorOfK 4000 8199 BoxTrial.VBox8199.target) :=
  boxMarginAt_mono marginAt_8199 (by decide +kernel)
open private BoxTrial.VBox8200.whole_ok BoxTrial.VBox8200.node_checks BoxTrial.VBox8200.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8200
/-- archive line 8200: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8200 : BoxMarginAt BoxTrial.VBox8200.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8200.whole_ok BoxTrial.VBox8200.node_checks (by decide +kernel)
theorem marginK_8200 : BoxMarginAt BoxTrial.VBox8200.target (floorOfK 4000 8200 BoxTrial.VBox8200.target) :=
  boxMarginAt_mono marginAt_8200 (by decide +kernel)
open private BoxTrial.VBox8203.whole_ok BoxTrial.VBox8203.node_checks BoxTrial.VBox8203.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8203
/-- archive line 8203: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8203 : BoxMarginAt BoxTrial.VBox8203.target (63/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8203.whole_ok BoxTrial.VBox8203.node_checks (by decide +kernel)
theorem marginK_8203 : BoxMarginAt BoxTrial.VBox8203.target (floorOfK 4000 8203 BoxTrial.VBox8203.target) :=
  boxMarginAt_mono marginAt_8203 (by decide +kernel)
open private BoxTrial.VBox8204.whole_ok BoxTrial.VBox8204.node_checks BoxTrial.VBox8204.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8204
/-- archive line 8204: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8204 : BoxMarginAt BoxTrial.VBox8204.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8204.whole_ok BoxTrial.VBox8204.node_checks (by decide +kernel)
theorem marginK_8204 : BoxMarginAt BoxTrial.VBox8204.target (floorOfK 4000 8204 BoxTrial.VBox8204.target) :=
  boxMarginAt_mono marginAt_8204 (by decide +kernel)
open private BoxTrial.VBox8206.whole_ok BoxTrial.VBox8206.node_checks BoxTrial.VBox8206.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8206
/-- archive line 8206: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8206 : BoxMarginAt BoxTrial.VBox8206.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8206.whole_ok BoxTrial.VBox8206.node_checks (by decide +kernel)
theorem marginK_8206 : BoxMarginAt BoxTrial.VBox8206.target (floorOfK 4000 8206 BoxTrial.VBox8206.target) :=
  boxMarginAt_mono marginAt_8206 (by decide +kernel)
open private BoxTrial.VBox8207.whole_ok BoxTrial.VBox8207.node_checks BoxTrial.VBox8207.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8207
/-- archive line 8207: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8207 : BoxMarginAt BoxTrial.VBox8207.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8207.whole_ok BoxTrial.VBox8207.node_checks (by decide +kernel)
theorem marginK_8207 : BoxMarginAt BoxTrial.VBox8207.target (floorOfK 4000 8207 BoxTrial.VBox8207.target) :=
  boxMarginAt_mono marginAt_8207 (by decide +kernel)
open private BoxTrial.VBox8213.whole_ok BoxTrial.VBox8213.node_checks BoxTrial.VBox8213.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8213
/-- archive line 8213: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8213 : BoxMarginAt BoxTrial.VBox8213.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8213.whole_ok BoxTrial.VBox8213.node_checks (by decide +kernel)
theorem marginK_8213 : BoxMarginAt BoxTrial.VBox8213.target (floorOfK 4000 8213 BoxTrial.VBox8213.target) :=
  boxMarginAt_mono marginAt_8213 (by decide +kernel)
open private BoxTrial.VBox8216.whole_ok BoxTrial.VBox8216.node_checks BoxTrial.VBox8216.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8216
/-- archive line 8216: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8216 : BoxMarginAt BoxTrial.VBox8216.target (79/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8216.whole_ok BoxTrial.VBox8216.node_checks (by decide +kernel)
theorem marginK_8216 : BoxMarginAt BoxTrial.VBox8216.target (floorOfK 4000 8216 BoxTrial.VBox8216.target) :=
  boxMarginAt_mono marginAt_8216 (by decide +kernel)
open private BoxTrial.VBox8219.whole_ok BoxTrial.VBox8219.node_checks BoxTrial.VBox8219.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8219
/-- archive line 8219: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8219 : BoxMarginAt BoxTrial.VBox8219.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8219.whole_ok BoxTrial.VBox8219.node_checks (by decide +kernel)
theorem marginK_8219 : BoxMarginAt BoxTrial.VBox8219.target (floorOfK 4000 8219 BoxTrial.VBox8219.target) :=
  boxMarginAt_mono marginAt_8219 (by decide +kernel)
open private BoxTrial.VBox8220.whole_ok BoxTrial.VBox8220.node_checks BoxTrial.VBox8220.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8220
/-- archive line 8220: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8220 : BoxMarginAt BoxTrial.VBox8220.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8220.whole_ok BoxTrial.VBox8220.node_checks (by decide +kernel)
theorem marginK_8220 : BoxMarginAt BoxTrial.VBox8220.target (floorOfK 4000 8220 BoxTrial.VBox8220.target) :=
  boxMarginAt_mono marginAt_8220 (by decide +kernel)
open private BoxTrial.VBox8222.whole_ok BoxTrial.VBox8222.node_checks BoxTrial.VBox8222.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8222
/-- archive line 8222: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8222 : BoxMarginAt BoxTrial.VBox8222.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8222.whole_ok BoxTrial.VBox8222.node_checks (by decide +kernel)
theorem marginK_8222 : BoxMarginAt BoxTrial.VBox8222.target (floorOfK 4000 8222 BoxTrial.VBox8222.target) :=
  boxMarginAt_mono marginAt_8222 (by decide +kernel)
open private BoxTrial.VBox8223.whole_ok BoxTrial.VBox8223.node_checks BoxTrial.VBox8223.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8223
/-- archive line 8223: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8223 : BoxMarginAt BoxTrial.VBox8223.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8223.whole_ok BoxTrial.VBox8223.node_checks (by decide +kernel)
theorem marginK_8223 : BoxMarginAt BoxTrial.VBox8223.target (floorOfK 4000 8223 BoxTrial.VBox8223.target) :=
  boxMarginAt_mono marginAt_8223 (by decide +kernel)
open private BoxTrial.VBox8227.whole_ok BoxTrial.VBox8227.node_checks BoxTrial.VBox8227.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8227
/-- archive line 8227: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8227 : BoxMarginAt BoxTrial.VBox8227.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox8227.whole_ok BoxTrial.VBox8227.node_checks (by decide +kernel)
theorem marginK_8227 : BoxMarginAt BoxTrial.VBox8227.target (floorOfK 4000 8227 BoxTrial.VBox8227.target) :=
  boxMarginAt_mono marginAt_8227 (by decide +kernel)
open private BoxTrial.VBox8228.whole_ok BoxTrial.VBox8228.node_checks BoxTrial.VBox8228.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8228
/-- archive line 8228: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8228 : BoxMarginAt BoxTrial.VBox8228.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8228.whole_ok BoxTrial.VBox8228.node_checks (by decide +kernel)
theorem marginK_8228 : BoxMarginAt BoxTrial.VBox8228.target (floorOfK 4000 8228 BoxTrial.VBox8228.target) :=
  boxMarginAt_mono marginAt_8228 (by decide +kernel)
open private BoxTrial.VBox8230.whole_ok BoxTrial.VBox8230.node_checks BoxTrial.VBox8230.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8230
/-- archive line 8230: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8230 : BoxMarginAt BoxTrial.VBox8230.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8230.whole_ok BoxTrial.VBox8230.node_checks (by decide +kernel)
theorem marginK_8230 : BoxMarginAt BoxTrial.VBox8230.target (floorOfK 4000 8230 BoxTrial.VBox8230.target) :=
  boxMarginAt_mono marginAt_8230 (by decide +kernel)
open private BoxTrial.VBox8232.whole_ok BoxTrial.VBox8232.node_checks BoxTrial.VBox8232.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8232
/-- archive line 8232: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8232 : BoxMarginAt BoxTrial.VBox8232.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8232.whole_ok BoxTrial.VBox8232.node_checks (by decide +kernel)
theorem marginK_8232 : BoxMarginAt BoxTrial.VBox8232.target (floorOfK 4000 8232 BoxTrial.VBox8232.target) :=
  boxMarginAt_mono marginAt_8232 (by decide +kernel)
open private BoxTrial.VBox8233.whole_ok BoxTrial.VBox8233.node_checks BoxTrial.VBox8233.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8233
/-- archive line 8233: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8233 : BoxMarginAt BoxTrial.VBox8233.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox8233.whole_ok BoxTrial.VBox8233.node_checks (by decide +kernel)
theorem marginK_8233 : BoxMarginAt BoxTrial.VBox8233.target (floorOfK 4000 8233 BoxTrial.VBox8233.target) :=
  boxMarginAt_mono marginAt_8233 (by decide +kernel)
open private BoxTrial.VBox8237.whole_ok BoxTrial.VBox8237.node_checks BoxTrial.VBox8237.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8237
/-- archive line 8237: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8237 : BoxMarginAt BoxTrial.VBox8237.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8237.whole_ok BoxTrial.VBox8237.node_checks (by decide +kernel)
theorem marginK_8237 : BoxMarginAt BoxTrial.VBox8237.target (floorOfK 4000 8237 BoxTrial.VBox8237.target) :=
  boxMarginAt_mono marginAt_8237 (by decide +kernel)
open private BoxTrial.VBox8238.whole_ok BoxTrial.VBox8238.node_checks BoxTrial.VBox8238.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8238
/-- archive line 8238: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8238 : BoxMarginAt BoxTrial.VBox8238.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8238.whole_ok BoxTrial.VBox8238.node_checks (by decide +kernel)
theorem marginK_8238 : BoxMarginAt BoxTrial.VBox8238.target (floorOfK 4000 8238 BoxTrial.VBox8238.target) :=
  boxMarginAt_mono marginAt_8238 (by decide +kernel)
open private BoxTrial.VBox8240.whole_ok BoxTrial.VBox8240.node_checks BoxTrial.VBox8240.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8240
/-- archive line 8240: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8240 : BoxMarginAt BoxTrial.VBox8240.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8240.whole_ok BoxTrial.VBox8240.node_checks (by decide +kernel)
theorem marginK_8240 : BoxMarginAt BoxTrial.VBox8240.target (floorOfK 4000 8240 BoxTrial.VBox8240.target) :=
  boxMarginAt_mono marginAt_8240 (by decide +kernel)
open private BoxTrial.VBox8241.whole_ok BoxTrial.VBox8241.node_checks BoxTrial.VBox8241.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8241
/-- archive line 8241: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8241 : BoxMarginAt BoxTrial.VBox8241.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8241.whole_ok BoxTrial.VBox8241.node_checks (by decide +kernel)
theorem marginK_8241 : BoxMarginAt BoxTrial.VBox8241.target (floorOfK 4000 8241 BoxTrial.VBox8241.target) :=
  boxMarginAt_mono marginAt_8241 (by decide +kernel)
open private BoxTrial.VBox8244.whole_ok BoxTrial.VBox8244.node_checks BoxTrial.VBox8244.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8244
/-- archive line 8244: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8244 : BoxMarginAt BoxTrial.VBox8244.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8244.whole_ok BoxTrial.VBox8244.node_checks (by decide +kernel)
theorem marginK_8244 : BoxMarginAt BoxTrial.VBox8244.target (floorOfK 4000 8244 BoxTrial.VBox8244.target) :=
  boxMarginAt_mono marginAt_8244 (by decide +kernel)
open private BoxTrial.VBox8245.whole_ok BoxTrial.VBox8245.node_checks BoxTrial.VBox8245.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8245
/-- archive line 8245: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8245 : BoxMarginAt BoxTrial.VBox8245.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8245.whole_ok BoxTrial.VBox8245.node_checks (by decide +kernel)
theorem marginK_8245 : BoxMarginAt BoxTrial.VBox8245.target (floorOfK 4000 8245 BoxTrial.VBox8245.target) :=
  boxMarginAt_mono marginAt_8245 (by decide +kernel)
end BoxTrial.VAt_c058
