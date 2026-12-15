import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3078
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3079
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3081
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3082
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3085
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3086
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3088
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3089
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3117
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3122
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3128
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3141
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3142
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3145
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3146
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3148
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3149
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3154
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3157
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3159
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3162
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3166
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3167
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3170
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3171
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3173
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3174
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3179
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3181
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3183
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3184
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3187
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3189
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3190
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3192
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3194
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3195
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3201
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3202
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3204
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3205
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3209
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3210
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3212
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3213
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3216
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3217
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3219
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3220
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3224
namespace BoxTrial.VAt_c021
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox3078.whole_ok BoxTrial.VBox3078.node_checks BoxTrial.VBox3078.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3078
/-- archive line 3078: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3078 : BoxMarginAt BoxTrial.VBox3078.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox3078.whole_ok BoxTrial.VBox3078.node_checks (by decide +kernel)
theorem marginK_3078 : BoxMarginAt BoxTrial.VBox3078.target (floorOfK 4000 3078 BoxTrial.VBox3078.target) :=
  boxMarginAt_mono marginAt_3078 (by decide +kernel)
open private BoxTrial.VBox3079.whole_ok BoxTrial.VBox3079.node_checks BoxTrial.VBox3079.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3079
/-- archive line 3079: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3079 : BoxMarginAt BoxTrial.VBox3079.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3079.whole_ok BoxTrial.VBox3079.node_checks (by decide +kernel)
theorem marginK_3079 : BoxMarginAt BoxTrial.VBox3079.target (floorOfK 4000 3079 BoxTrial.VBox3079.target) :=
  boxMarginAt_mono marginAt_3079 (by decide +kernel)
open private BoxTrial.VBox3081.whole_ok BoxTrial.VBox3081.node_checks BoxTrial.VBox3081.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3081
/-- archive line 3081: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3081 : BoxMarginAt BoxTrial.VBox3081.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox3081.whole_ok BoxTrial.VBox3081.node_checks (by decide +kernel)
theorem marginK_3081 : BoxMarginAt BoxTrial.VBox3081.target (floorOfK 4000 3081 BoxTrial.VBox3081.target) :=
  boxMarginAt_mono marginAt_3081 (by decide +kernel)
open private BoxTrial.VBox3082.whole_ok BoxTrial.VBox3082.node_checks BoxTrial.VBox3082.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3082
/-- archive line 3082: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3082 : BoxMarginAt BoxTrial.VBox3082.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox3082.whole_ok BoxTrial.VBox3082.node_checks (by decide +kernel)
theorem marginK_3082 : BoxMarginAt BoxTrial.VBox3082.target (floorOfK 4000 3082 BoxTrial.VBox3082.target) :=
  boxMarginAt_mono marginAt_3082 (by decide +kernel)
open private BoxTrial.VBox3085.whole_ok BoxTrial.VBox3085.node_checks BoxTrial.VBox3085.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3085
/-- archive line 3085: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3085 : BoxMarginAt BoxTrial.VBox3085.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3085.whole_ok BoxTrial.VBox3085.node_checks (by decide +kernel)
theorem marginK_3085 : BoxMarginAt BoxTrial.VBox3085.target (floorOfK 4000 3085 BoxTrial.VBox3085.target) :=
  boxMarginAt_mono marginAt_3085 (by decide +kernel)
open private BoxTrial.VBox3086.whole_ok BoxTrial.VBox3086.node_checks BoxTrial.VBox3086.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3086
/-- archive line 3086: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3086 : BoxMarginAt BoxTrial.VBox3086.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3086.whole_ok BoxTrial.VBox3086.node_checks (by decide +kernel)
theorem marginK_3086 : BoxMarginAt BoxTrial.VBox3086.target (floorOfK 4000 3086 BoxTrial.VBox3086.target) :=
  boxMarginAt_mono marginAt_3086 (by decide +kernel)
open private BoxTrial.VBox3088.whole_ok BoxTrial.VBox3088.node_checks BoxTrial.VBox3088.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3088
/-- archive line 3088: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3088 : BoxMarginAt BoxTrial.VBox3088.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox3088.whole_ok BoxTrial.VBox3088.node_checks (by decide +kernel)
theorem marginK_3088 : BoxMarginAt BoxTrial.VBox3088.target (floorOfK 4000 3088 BoxTrial.VBox3088.target) :=
  boxMarginAt_mono marginAt_3088 (by decide +kernel)
open private BoxTrial.VBox3089.whole_ok BoxTrial.VBox3089.node_checks BoxTrial.VBox3089.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3089
/-- archive line 3089: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3089 : BoxMarginAt BoxTrial.VBox3089.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3089.whole_ok BoxTrial.VBox3089.node_checks (by decide +kernel)
theorem marginK_3089 : BoxMarginAt BoxTrial.VBox3089.target (floorOfK 4000 3089 BoxTrial.VBox3089.target) :=
  boxMarginAt_mono marginAt_3089 (by decide +kernel)
open private BoxTrial.VBox3117.whole_ok BoxTrial.VBox3117.node_checks BoxTrial.VBox3117.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3117
/-- archive line 3117: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3117 : BoxMarginAt BoxTrial.VBox3117.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3117.whole_ok BoxTrial.VBox3117.node_checks (by decide +kernel)
theorem marginK_3117 : BoxMarginAt BoxTrial.VBox3117.target (floorOfK 4000 3117 BoxTrial.VBox3117.target) :=
  boxMarginAt_mono marginAt_3117 (by decide +kernel)
open private BoxTrial.VBox3122.whole_ok BoxTrial.VBox3122.node_checks BoxTrial.VBox3122.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3122
/-- archive line 3122: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3122 : BoxMarginAt BoxTrial.VBox3122.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3122.whole_ok BoxTrial.VBox3122.node_checks (by decide +kernel)
theorem marginK_3122 : BoxMarginAt BoxTrial.VBox3122.target (floorOfK 4000 3122 BoxTrial.VBox3122.target) :=
  boxMarginAt_mono marginAt_3122 (by decide +kernel)
open private BoxTrial.VBox3128.whole_ok BoxTrial.VBox3128.node_checks BoxTrial.VBox3128.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3128
/-- archive line 3128: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3128 : BoxMarginAt BoxTrial.VBox3128.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3128.whole_ok BoxTrial.VBox3128.node_checks (by decide +kernel)
theorem marginK_3128 : BoxMarginAt BoxTrial.VBox3128.target (floorOfK 4000 3128 BoxTrial.VBox3128.target) :=
  boxMarginAt_mono marginAt_3128 (by decide +kernel)
open private BoxTrial.VBox3141.whole_ok BoxTrial.VBox3141.node_checks BoxTrial.VBox3141.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3141
/-- archive line 3141: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3141 : BoxMarginAt BoxTrial.VBox3141.target (21/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3141.whole_ok BoxTrial.VBox3141.node_checks (by decide +kernel)
theorem marginK_3141 : BoxMarginAt BoxTrial.VBox3141.target (floorOfK 4000 3141 BoxTrial.VBox3141.target) :=
  boxMarginAt_mono marginAt_3141 (by decide +kernel)
open private BoxTrial.VBox3142.whole_ok BoxTrial.VBox3142.node_checks BoxTrial.VBox3142.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3142
/-- archive line 3142: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3142 : BoxMarginAt BoxTrial.VBox3142.target (37/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3142.whole_ok BoxTrial.VBox3142.node_checks (by decide +kernel)
theorem marginK_3142 : BoxMarginAt BoxTrial.VBox3142.target (floorOfK 4000 3142 BoxTrial.VBox3142.target) :=
  boxMarginAt_mono marginAt_3142 (by decide +kernel)
open private BoxTrial.VBox3145.whole_ok BoxTrial.VBox3145.node_checks BoxTrial.VBox3145.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3145
/-- archive line 3145: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3145 : BoxMarginAt BoxTrial.VBox3145.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3145.whole_ok BoxTrial.VBox3145.node_checks (by decide +kernel)
theorem marginK_3145 : BoxMarginAt BoxTrial.VBox3145.target (floorOfK 4000 3145 BoxTrial.VBox3145.target) :=
  boxMarginAt_mono marginAt_3145 (by decide +kernel)
open private BoxTrial.VBox3146.whole_ok BoxTrial.VBox3146.node_checks BoxTrial.VBox3146.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3146
/-- archive line 3146: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3146 : BoxMarginAt BoxTrial.VBox3146.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3146.whole_ok BoxTrial.VBox3146.node_checks (by decide +kernel)
theorem marginK_3146 : BoxMarginAt BoxTrial.VBox3146.target (floorOfK 4000 3146 BoxTrial.VBox3146.target) :=
  boxMarginAt_mono marginAt_3146 (by decide +kernel)
open private BoxTrial.VBox3148.whole_ok BoxTrial.VBox3148.node_checks BoxTrial.VBox3148.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3148
/-- archive line 3148: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3148 : BoxMarginAt BoxTrial.VBox3148.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3148.whole_ok BoxTrial.VBox3148.node_checks (by decide +kernel)
theorem marginK_3148 : BoxMarginAt BoxTrial.VBox3148.target (floorOfK 4000 3148 BoxTrial.VBox3148.target) :=
  boxMarginAt_mono marginAt_3148 (by decide +kernel)
open private BoxTrial.VBox3149.whole_ok BoxTrial.VBox3149.node_checks BoxTrial.VBox3149.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3149
/-- archive line 3149: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3149 : BoxMarginAt BoxTrial.VBox3149.target (93/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3149.whole_ok BoxTrial.VBox3149.node_checks (by decide +kernel)
theorem marginK_3149 : BoxMarginAt BoxTrial.VBox3149.target (floorOfK 4000 3149 BoxTrial.VBox3149.target) :=
  boxMarginAt_mono marginAt_3149 (by decide +kernel)
open private BoxTrial.VBox3154.whole_ok BoxTrial.VBox3154.node_checks BoxTrial.VBox3154.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3154
/-- archive line 3154: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3154 : BoxMarginAt BoxTrial.VBox3154.target (11/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3154.whole_ok BoxTrial.VBox3154.node_checks (by decide +kernel)
theorem marginK_3154 : BoxMarginAt BoxTrial.VBox3154.target (floorOfK 4000 3154 BoxTrial.VBox3154.target) :=
  boxMarginAt_mono marginAt_3154 (by decide +kernel)
open private BoxTrial.VBox3157.whole_ok BoxTrial.VBox3157.node_checks BoxTrial.VBox3157.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3157
/-- archive line 3157: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3157 : BoxMarginAt BoxTrial.VBox3157.target (43/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3157.whole_ok BoxTrial.VBox3157.node_checks (by decide +kernel)
theorem marginK_3157 : BoxMarginAt BoxTrial.VBox3157.target (floorOfK 4000 3157 BoxTrial.VBox3157.target) :=
  boxMarginAt_mono marginAt_3157 (by decide +kernel)
open private BoxTrial.VBox3159.whole_ok BoxTrial.VBox3159.node_checks BoxTrial.VBox3159.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3159
/-- archive line 3159: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3159 : BoxMarginAt BoxTrial.VBox3159.target (77/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3159.whole_ok BoxTrial.VBox3159.node_checks (by decide +kernel)
theorem marginK_3159 : BoxMarginAt BoxTrial.VBox3159.target (floorOfK 4000 3159 BoxTrial.VBox3159.target) :=
  boxMarginAt_mono marginAt_3159 (by decide +kernel)
open private BoxTrial.VBox3162.whole_ok BoxTrial.VBox3162.node_checks BoxTrial.VBox3162.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3162
/-- archive line 3162: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3162 : BoxMarginAt BoxTrial.VBox3162.target (19/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3162.whole_ok BoxTrial.VBox3162.node_checks (by decide +kernel)
theorem marginK_3162 : BoxMarginAt BoxTrial.VBox3162.target (floorOfK 4000 3162 BoxTrial.VBox3162.target) :=
  boxMarginAt_mono marginAt_3162 (by decide +kernel)
open private BoxTrial.VBox3166.whole_ok BoxTrial.VBox3166.node_checks BoxTrial.VBox3166.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3166
/-- archive line 3166: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3166 : BoxMarginAt BoxTrial.VBox3166.target (13/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3166.whole_ok BoxTrial.VBox3166.node_checks (by decide +kernel)
theorem marginK_3166 : BoxMarginAt BoxTrial.VBox3166.target (floorOfK 4000 3166 BoxTrial.VBox3166.target) :=
  boxMarginAt_mono marginAt_3166 (by decide +kernel)
open private BoxTrial.VBox3167.whole_ok BoxTrial.VBox3167.node_checks BoxTrial.VBox3167.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3167
/-- archive line 3167: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3167 : BoxMarginAt BoxTrial.VBox3167.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3167.whole_ok BoxTrial.VBox3167.node_checks (by decide +kernel)
theorem marginK_3167 : BoxMarginAt BoxTrial.VBox3167.target (floorOfK 4000 3167 BoxTrial.VBox3167.target) :=
  boxMarginAt_mono marginAt_3167 (by decide +kernel)
open private BoxTrial.VBox3170.whole_ok BoxTrial.VBox3170.node_checks BoxTrial.VBox3170.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3170
/-- archive line 3170: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3170 : BoxMarginAt BoxTrial.VBox3170.target (6/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox3170.whole_ok BoxTrial.VBox3170.node_checks (by decide +kernel)
theorem marginK_3170 : BoxMarginAt BoxTrial.VBox3170.target (floorOfK 4000 3170 BoxTrial.VBox3170.target) :=
  boxMarginAt_mono marginAt_3170 (by decide +kernel)
open private BoxTrial.VBox3171.whole_ok BoxTrial.VBox3171.node_checks BoxTrial.VBox3171.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3171
/-- archive line 3171: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3171 : BoxMarginAt BoxTrial.VBox3171.target (41/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3171.whole_ok BoxTrial.VBox3171.node_checks (by decide +kernel)
theorem marginK_3171 : BoxMarginAt BoxTrial.VBox3171.target (floorOfK 4000 3171 BoxTrial.VBox3171.target) :=
  boxMarginAt_mono marginAt_3171 (by decide +kernel)
open private BoxTrial.VBox3173.whole_ok BoxTrial.VBox3173.node_checks BoxTrial.VBox3173.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3173
/-- archive line 3173: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3173 : BoxMarginAt BoxTrial.VBox3173.target (17/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3173.whole_ok BoxTrial.VBox3173.node_checks (by decide +kernel)
theorem marginK_3173 : BoxMarginAt BoxTrial.VBox3173.target (floorOfK 4000 3173 BoxTrial.VBox3173.target) :=
  boxMarginAt_mono marginAt_3173 (by decide +kernel)
open private BoxTrial.VBox3174.whole_ok BoxTrial.VBox3174.node_checks BoxTrial.VBox3174.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3174
/-- archive line 3174: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3174 : BoxMarginAt BoxTrial.VBox3174.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3174.whole_ok BoxTrial.VBox3174.node_checks (by decide +kernel)
theorem marginK_3174 : BoxMarginAt BoxTrial.VBox3174.target (floorOfK 4000 3174 BoxTrial.VBox3174.target) :=
  boxMarginAt_mono marginAt_3174 (by decide +kernel)
open private BoxTrial.VBox3179.whole_ok BoxTrial.VBox3179.node_checks BoxTrial.VBox3179.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3179
/-- archive line 3179: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3179 : BoxMarginAt BoxTrial.VBox3179.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3179.whole_ok BoxTrial.VBox3179.node_checks (by decide +kernel)
theorem marginK_3179 : BoxMarginAt BoxTrial.VBox3179.target (floorOfK 4000 3179 BoxTrial.VBox3179.target) :=
  boxMarginAt_mono marginAt_3179 (by decide +kernel)
open private BoxTrial.VBox3181.whole_ok BoxTrial.VBox3181.node_checks BoxTrial.VBox3181.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3181
/-- archive line 3181: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3181 : BoxMarginAt BoxTrial.VBox3181.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3181.whole_ok BoxTrial.VBox3181.node_checks (by decide +kernel)
theorem marginK_3181 : BoxMarginAt BoxTrial.VBox3181.target (floorOfK 4000 3181 BoxTrial.VBox3181.target) :=
  boxMarginAt_mono marginAt_3181 (by decide +kernel)
open private BoxTrial.VBox3183.whole_ok BoxTrial.VBox3183.node_checks BoxTrial.VBox3183.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3183
/-- archive line 3183: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3183 : BoxMarginAt BoxTrial.VBox3183.target (29/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3183.whole_ok BoxTrial.VBox3183.node_checks (by decide +kernel)
theorem marginK_3183 : BoxMarginAt BoxTrial.VBox3183.target (floorOfK 4000 3183 BoxTrial.VBox3183.target) :=
  boxMarginAt_mono marginAt_3183 (by decide +kernel)
open private BoxTrial.VBox3184.whole_ok BoxTrial.VBox3184.node_checks BoxTrial.VBox3184.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3184
/-- archive line 3184: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3184 : BoxMarginAt BoxTrial.VBox3184.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3184.whole_ok BoxTrial.VBox3184.node_checks (by decide +kernel)
theorem marginK_3184 : BoxMarginAt BoxTrial.VBox3184.target (floorOfK 4000 3184 BoxTrial.VBox3184.target) :=
  boxMarginAt_mono marginAt_3184 (by decide +kernel)
open private BoxTrial.VBox3187.whole_ok BoxTrial.VBox3187.node_checks BoxTrial.VBox3187.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3187
/-- archive line 3187: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3187 : BoxMarginAt BoxTrial.VBox3187.target (67/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3187.whole_ok BoxTrial.VBox3187.node_checks (by decide +kernel)
theorem marginK_3187 : BoxMarginAt BoxTrial.VBox3187.target (floorOfK 4000 3187 BoxTrial.VBox3187.target) :=
  boxMarginAt_mono marginAt_3187 (by decide +kernel)
open private BoxTrial.VBox3189.whole_ok BoxTrial.VBox3189.node_checks BoxTrial.VBox3189.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3189
/-- archive line 3189: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3189 : BoxMarginAt BoxTrial.VBox3189.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3189.whole_ok BoxTrial.VBox3189.node_checks (by decide +kernel)
theorem marginK_3189 : BoxMarginAt BoxTrial.VBox3189.target (floorOfK 4000 3189 BoxTrial.VBox3189.target) :=
  boxMarginAt_mono marginAt_3189 (by decide +kernel)
open private BoxTrial.VBox3190.whole_ok BoxTrial.VBox3190.node_checks BoxTrial.VBox3190.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3190
/-- archive line 3190: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3190 : BoxMarginAt BoxTrial.VBox3190.target (67/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3190.whole_ok BoxTrial.VBox3190.node_checks (by decide +kernel)
theorem marginK_3190 : BoxMarginAt BoxTrial.VBox3190.target (floorOfK 4000 3190 BoxTrial.VBox3190.target) :=
  boxMarginAt_mono marginAt_3190 (by decide +kernel)
open private BoxTrial.VBox3192.whole_ok BoxTrial.VBox3192.node_checks BoxTrial.VBox3192.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3192
/-- archive line 3192: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3192 : BoxMarginAt BoxTrial.VBox3192.target (29/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3192.whole_ok BoxTrial.VBox3192.node_checks (by decide +kernel)
theorem marginK_3192 : BoxMarginAt BoxTrial.VBox3192.target (floorOfK 4000 3192 BoxTrial.VBox3192.target) :=
  boxMarginAt_mono marginAt_3192 (by decide +kernel)
open private BoxTrial.VBox3194.whole_ok BoxTrial.VBox3194.node_checks BoxTrial.VBox3194.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3194
/-- archive line 3194: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3194 : BoxMarginAt BoxTrial.VBox3194.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3194.whole_ok BoxTrial.VBox3194.node_checks (by decide +kernel)
theorem marginK_3194 : BoxMarginAt BoxTrial.VBox3194.target (floorOfK 4000 3194 BoxTrial.VBox3194.target) :=
  boxMarginAt_mono marginAt_3194 (by decide +kernel)
open private BoxTrial.VBox3195.whole_ok BoxTrial.VBox3195.node_checks BoxTrial.VBox3195.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3195
/-- archive line 3195: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3195 : BoxMarginAt BoxTrial.VBox3195.target (29/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3195.whole_ok BoxTrial.VBox3195.node_checks (by decide +kernel)
theorem marginK_3195 : BoxMarginAt BoxTrial.VBox3195.target (floorOfK 4000 3195 BoxTrial.VBox3195.target) :=
  boxMarginAt_mono marginAt_3195 (by decide +kernel)
open private BoxTrial.VBox3201.whole_ok BoxTrial.VBox3201.node_checks BoxTrial.VBox3201.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3201
/-- archive line 3201: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3201 : BoxMarginAt BoxTrial.VBox3201.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3201.whole_ok BoxTrial.VBox3201.node_checks (by decide +kernel)
theorem marginK_3201 : BoxMarginAt BoxTrial.VBox3201.target (floorOfK 4000 3201 BoxTrial.VBox3201.target) :=
  boxMarginAt_mono marginAt_3201 (by decide +kernel)
open private BoxTrial.VBox3202.whole_ok BoxTrial.VBox3202.node_checks BoxTrial.VBox3202.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3202
/-- archive line 3202: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3202 : BoxMarginAt BoxTrial.VBox3202.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3202.whole_ok BoxTrial.VBox3202.node_checks (by decide +kernel)
theorem marginK_3202 : BoxMarginAt BoxTrial.VBox3202.target (floorOfK 4000 3202 BoxTrial.VBox3202.target) :=
  boxMarginAt_mono marginAt_3202 (by decide +kernel)
open private BoxTrial.VBox3204.whole_ok BoxTrial.VBox3204.node_checks BoxTrial.VBox3204.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3204
/-- archive line 3204: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3204 : BoxMarginAt BoxTrial.VBox3204.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3204.whole_ok BoxTrial.VBox3204.node_checks (by decide +kernel)
theorem marginK_3204 : BoxMarginAt BoxTrial.VBox3204.target (floorOfK 4000 3204 BoxTrial.VBox3204.target) :=
  boxMarginAt_mono marginAt_3204 (by decide +kernel)
open private BoxTrial.VBox3205.whole_ok BoxTrial.VBox3205.node_checks BoxTrial.VBox3205.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3205
/-- archive line 3205: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3205 : BoxMarginAt BoxTrial.VBox3205.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3205.whole_ok BoxTrial.VBox3205.node_checks (by decide +kernel)
theorem marginK_3205 : BoxMarginAt BoxTrial.VBox3205.target (floorOfK 4000 3205 BoxTrial.VBox3205.target) :=
  boxMarginAt_mono marginAt_3205 (by decide +kernel)
open private BoxTrial.VBox3209.whole_ok BoxTrial.VBox3209.node_checks BoxTrial.VBox3209.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3209
/-- archive line 3209: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3209 : BoxMarginAt BoxTrial.VBox3209.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3209.whole_ok BoxTrial.VBox3209.node_checks (by decide +kernel)
theorem marginK_3209 : BoxMarginAt BoxTrial.VBox3209.target (floorOfK 4000 3209 BoxTrial.VBox3209.target) :=
  boxMarginAt_mono marginAt_3209 (by decide +kernel)
open private BoxTrial.VBox3210.whole_ok BoxTrial.VBox3210.node_checks BoxTrial.VBox3210.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3210
/-- archive line 3210: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3210 : BoxMarginAt BoxTrial.VBox3210.target (19/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3210.whole_ok BoxTrial.VBox3210.node_checks (by decide +kernel)
theorem marginK_3210 : BoxMarginAt BoxTrial.VBox3210.target (floorOfK 4000 3210 BoxTrial.VBox3210.target) :=
  boxMarginAt_mono marginAt_3210 (by decide +kernel)
open private BoxTrial.VBox3212.whole_ok BoxTrial.VBox3212.node_checks BoxTrial.VBox3212.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3212
/-- archive line 3212: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3212 : BoxMarginAt BoxTrial.VBox3212.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3212.whole_ok BoxTrial.VBox3212.node_checks (by decide +kernel)
theorem marginK_3212 : BoxMarginAt BoxTrial.VBox3212.target (floorOfK 4000 3212 BoxTrial.VBox3212.target) :=
  boxMarginAt_mono marginAt_3212 (by decide +kernel)
open private BoxTrial.VBox3213.whole_ok BoxTrial.VBox3213.node_checks BoxTrial.VBox3213.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3213
/-- archive line 3213: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3213 : BoxMarginAt BoxTrial.VBox3213.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3213.whole_ok BoxTrial.VBox3213.node_checks (by decide +kernel)
theorem marginK_3213 : BoxMarginAt BoxTrial.VBox3213.target (floorOfK 4000 3213 BoxTrial.VBox3213.target) :=
  boxMarginAt_mono marginAt_3213 (by decide +kernel)
open private BoxTrial.VBox3216.whole_ok BoxTrial.VBox3216.node_checks BoxTrial.VBox3216.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3216
/-- archive line 3216: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3216 : BoxMarginAt BoxTrial.VBox3216.target (99/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3216.whole_ok BoxTrial.VBox3216.node_checks (by decide +kernel)
theorem marginK_3216 : BoxMarginAt BoxTrial.VBox3216.target (floorOfK 4000 3216 BoxTrial.VBox3216.target) :=
  boxMarginAt_mono marginAt_3216 (by decide +kernel)
open private BoxTrial.VBox3217.whole_ok BoxTrial.VBox3217.node_checks BoxTrial.VBox3217.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3217
/-- archive line 3217: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3217 : BoxMarginAt BoxTrial.VBox3217.target (17/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3217.whole_ok BoxTrial.VBox3217.node_checks (by decide +kernel)
theorem marginK_3217 : BoxMarginAt BoxTrial.VBox3217.target (floorOfK 4000 3217 BoxTrial.VBox3217.target) :=
  boxMarginAt_mono marginAt_3217 (by decide +kernel)
open private BoxTrial.VBox3219.whole_ok BoxTrial.VBox3219.node_checks BoxTrial.VBox3219.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3219
/-- archive line 3219: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3219 : BoxMarginAt BoxTrial.VBox3219.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3219.whole_ok BoxTrial.VBox3219.node_checks (by decide +kernel)
theorem marginK_3219 : BoxMarginAt BoxTrial.VBox3219.target (floorOfK 4000 3219 BoxTrial.VBox3219.target) :=
  boxMarginAt_mono marginAt_3219 (by decide +kernel)
open private BoxTrial.VBox3220.whole_ok BoxTrial.VBox3220.node_checks BoxTrial.VBox3220.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3220
/-- archive line 3220: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3220 : BoxMarginAt BoxTrial.VBox3220.target (47/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3220.whole_ok BoxTrial.VBox3220.node_checks (by decide +kernel)
theorem marginK_3220 : BoxMarginAt BoxTrial.VBox3220.target (floorOfK 4000 3220 BoxTrial.VBox3220.target) :=
  boxMarginAt_mono marginAt_3220 (by decide +kernel)
open private BoxTrial.VBox3224.whole_ok BoxTrial.VBox3224.node_checks BoxTrial.VBox3224.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3224
/-- archive line 3224: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3224 : BoxMarginAt BoxTrial.VBox3224.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3224.whole_ok BoxTrial.VBox3224.node_checks (by decide +kernel)
theorem marginK_3224 : BoxMarginAt BoxTrial.VBox3224.target (floorOfK 4000 3224 BoxTrial.VBox3224.target) :=
  boxMarginAt_mono marginAt_3224 (by decide +kernel)
end BoxTrial.VAt_c021
