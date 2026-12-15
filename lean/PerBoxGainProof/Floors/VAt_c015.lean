import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2115
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2117
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2118
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2122
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2123
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2125
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2129
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2131
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2135
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2143
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2144
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2146
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2147
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2150
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2153
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2158
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2159
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2161
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2162
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2165
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2166
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2168
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2169
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2174
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2175
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2189
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2203
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2204
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2206
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2210
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2211
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2213
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2222
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2227
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2239
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2241
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2242
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2246
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2249
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2254
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2256
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2261
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2278
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2279
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2293
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2296
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2297
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2300
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2301
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2303
namespace BoxTrial.VAt_c015
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox2115.whole_ok BoxTrial.VBox2115.node_checks BoxTrial.VBox2115.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2115
/-- archive line 2115: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2115 : BoxMarginAt BoxTrial.VBox2115.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2115.whole_ok BoxTrial.VBox2115.node_checks (by decide +kernel)
theorem marginK_2115 : BoxMarginAt BoxTrial.VBox2115.target (floorOfK 4000 2115 BoxTrial.VBox2115.target) :=
  boxMarginAt_mono marginAt_2115 (by decide +kernel)
open private BoxTrial.VBox2117.whole_ok BoxTrial.VBox2117.node_checks BoxTrial.VBox2117.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2117
/-- archive line 2117: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2117 : BoxMarginAt BoxTrial.VBox2117.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2117.whole_ok BoxTrial.VBox2117.node_checks (by decide +kernel)
theorem marginK_2117 : BoxMarginAt BoxTrial.VBox2117.target (floorOfK 4000 2117 BoxTrial.VBox2117.target) :=
  boxMarginAt_mono marginAt_2117 (by decide +kernel)
open private BoxTrial.VBox2118.whole_ok BoxTrial.VBox2118.node_checks BoxTrial.VBox2118.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2118
/-- archive line 2118: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2118 : BoxMarginAt BoxTrial.VBox2118.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2118.whole_ok BoxTrial.VBox2118.node_checks (by decide +kernel)
theorem marginK_2118 : BoxMarginAt BoxTrial.VBox2118.target (floorOfK 4000 2118 BoxTrial.VBox2118.target) :=
  boxMarginAt_mono marginAt_2118 (by decide +kernel)
open private BoxTrial.VBox2122.whole_ok BoxTrial.VBox2122.node_checks BoxTrial.VBox2122.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2122
/-- archive line 2122: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2122 : BoxMarginAt BoxTrial.VBox2122.target (77/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2122.whole_ok BoxTrial.VBox2122.node_checks (by decide +kernel)
theorem marginK_2122 : BoxMarginAt BoxTrial.VBox2122.target (floorOfK 4000 2122 BoxTrial.VBox2122.target) :=
  boxMarginAt_mono marginAt_2122 (by decide +kernel)
open private BoxTrial.VBox2123.whole_ok BoxTrial.VBox2123.node_checks BoxTrial.VBox2123.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2123
/-- archive line 2123: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2123 : BoxMarginAt BoxTrial.VBox2123.target (43/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2123.whole_ok BoxTrial.VBox2123.node_checks (by decide +kernel)
theorem marginK_2123 : BoxMarginAt BoxTrial.VBox2123.target (floorOfK 4000 2123 BoxTrial.VBox2123.target) :=
  boxMarginAt_mono marginAt_2123 (by decide +kernel)
open private BoxTrial.VBox2125.whole_ok BoxTrial.VBox2125.node_checks BoxTrial.VBox2125.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2125
/-- archive line 2125: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2125 : BoxMarginAt BoxTrial.VBox2125.target (77/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2125.whole_ok BoxTrial.VBox2125.node_checks (by decide +kernel)
theorem marginK_2125 : BoxMarginAt BoxTrial.VBox2125.target (floorOfK 4000 2125 BoxTrial.VBox2125.target) :=
  boxMarginAt_mono marginAt_2125 (by decide +kernel)
open private BoxTrial.VBox2129.whole_ok BoxTrial.VBox2129.node_checks BoxTrial.VBox2129.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2129
/-- archive line 2129: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2129 : BoxMarginAt BoxTrial.VBox2129.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2129.whole_ok BoxTrial.VBox2129.node_checks (by decide +kernel)
theorem marginK_2129 : BoxMarginAt BoxTrial.VBox2129.target (floorOfK 4000 2129 BoxTrial.VBox2129.target) :=
  boxMarginAt_mono marginAt_2129 (by decide +kernel)
open private BoxTrial.VBox2131.whole_ok BoxTrial.VBox2131.node_checks BoxTrial.VBox2131.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2131
/-- archive line 2131: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2131 : BoxMarginAt BoxTrial.VBox2131.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2131.whole_ok BoxTrial.VBox2131.node_checks (by decide +kernel)
theorem marginK_2131 : BoxMarginAt BoxTrial.VBox2131.target (floorOfK 4000 2131 BoxTrial.VBox2131.target) :=
  boxMarginAt_mono marginAt_2131 (by decide +kernel)
open private BoxTrial.VBox2135.whole_ok BoxTrial.VBox2135.node_checks BoxTrial.VBox2135.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2135
/-- archive line 2135: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2135 : BoxMarginAt BoxTrial.VBox2135.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2135.whole_ok BoxTrial.VBox2135.node_checks (by decide +kernel)
theorem marginK_2135 : BoxMarginAt BoxTrial.VBox2135.target (floorOfK 4000 2135 BoxTrial.VBox2135.target) :=
  boxMarginAt_mono marginAt_2135 (by decide +kernel)
open private BoxTrial.VBox2143.whole_ok BoxTrial.VBox2143.node_checks BoxTrial.VBox2143.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2143
/-- archive line 2143: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2143 : BoxMarginAt BoxTrial.VBox2143.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2143.whole_ok BoxTrial.VBox2143.node_checks (by decide +kernel)
theorem marginK_2143 : BoxMarginAt BoxTrial.VBox2143.target (floorOfK 4000 2143 BoxTrial.VBox2143.target) :=
  boxMarginAt_mono marginAt_2143 (by decide +kernel)
open private BoxTrial.VBox2144.whole_ok BoxTrial.VBox2144.node_checks BoxTrial.VBox2144.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2144
/-- archive line 2144: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2144 : BoxMarginAt BoxTrial.VBox2144.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2144.whole_ok BoxTrial.VBox2144.node_checks (by decide +kernel)
theorem marginK_2144 : BoxMarginAt BoxTrial.VBox2144.target (floorOfK 4000 2144 BoxTrial.VBox2144.target) :=
  boxMarginAt_mono marginAt_2144 (by decide +kernel)
open private BoxTrial.VBox2146.whole_ok BoxTrial.VBox2146.node_checks BoxTrial.VBox2146.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2146
/-- archive line 2146: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2146 : BoxMarginAt BoxTrial.VBox2146.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2146.whole_ok BoxTrial.VBox2146.node_checks (by decide +kernel)
theorem marginK_2146 : BoxMarginAt BoxTrial.VBox2146.target (floorOfK 4000 2146 BoxTrial.VBox2146.target) :=
  boxMarginAt_mono marginAt_2146 (by decide +kernel)
open private BoxTrial.VBox2147.whole_ok BoxTrial.VBox2147.node_checks BoxTrial.VBox2147.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2147
/-- archive line 2147: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2147 : BoxMarginAt BoxTrial.VBox2147.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2147.whole_ok BoxTrial.VBox2147.node_checks (by decide +kernel)
theorem marginK_2147 : BoxMarginAt BoxTrial.VBox2147.target (floorOfK 4000 2147 BoxTrial.VBox2147.target) :=
  boxMarginAt_mono marginAt_2147 (by decide +kernel)
open private BoxTrial.VBox2150.whole_ok BoxTrial.VBox2150.node_checks BoxTrial.VBox2150.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2150
/-- archive line 2150: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2150 : BoxMarginAt BoxTrial.VBox2150.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2150.whole_ok BoxTrial.VBox2150.node_checks (by decide +kernel)
theorem marginK_2150 : BoxMarginAt BoxTrial.VBox2150.target (floorOfK 4000 2150 BoxTrial.VBox2150.target) :=
  boxMarginAt_mono marginAt_2150 (by decide +kernel)
open private BoxTrial.VBox2153.whole_ok BoxTrial.VBox2153.node_checks BoxTrial.VBox2153.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2153
/-- archive line 2153: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2153 : BoxMarginAt BoxTrial.VBox2153.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox2153.whole_ok BoxTrial.VBox2153.node_checks (by decide +kernel)
theorem marginK_2153 : BoxMarginAt BoxTrial.VBox2153.target (floorOfK 4000 2153 BoxTrial.VBox2153.target) :=
  boxMarginAt_mono marginAt_2153 (by decide +kernel)
open private BoxTrial.VBox2158.whole_ok BoxTrial.VBox2158.node_checks BoxTrial.VBox2158.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2158
/-- archive line 2158: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2158 : BoxMarginAt BoxTrial.VBox2158.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2158.whole_ok BoxTrial.VBox2158.node_checks (by decide +kernel)
theorem marginK_2158 : BoxMarginAt BoxTrial.VBox2158.target (floorOfK 4000 2158 BoxTrial.VBox2158.target) :=
  boxMarginAt_mono marginAt_2158 (by decide +kernel)
open private BoxTrial.VBox2159.whole_ok BoxTrial.VBox2159.node_checks BoxTrial.VBox2159.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2159
/-- archive line 2159: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2159 : BoxMarginAt BoxTrial.VBox2159.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2159.whole_ok BoxTrial.VBox2159.node_checks (by decide +kernel)
theorem marginK_2159 : BoxMarginAt BoxTrial.VBox2159.target (floorOfK 4000 2159 BoxTrial.VBox2159.target) :=
  boxMarginAt_mono marginAt_2159 (by decide +kernel)
open private BoxTrial.VBox2161.whole_ok BoxTrial.VBox2161.node_checks BoxTrial.VBox2161.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2161
/-- archive line 2161: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2161 : BoxMarginAt BoxTrial.VBox2161.target (7/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2161.whole_ok BoxTrial.VBox2161.node_checks (by decide +kernel)
theorem marginK_2161 : BoxMarginAt BoxTrial.VBox2161.target (floorOfK 4000 2161 BoxTrial.VBox2161.target) :=
  boxMarginAt_mono marginAt_2161 (by decide +kernel)
open private BoxTrial.VBox2162.whole_ok BoxTrial.VBox2162.node_checks BoxTrial.VBox2162.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2162
/-- archive line 2162: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2162 : BoxMarginAt BoxTrial.VBox2162.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2162.whole_ok BoxTrial.VBox2162.node_checks (by decide +kernel)
theorem marginK_2162 : BoxMarginAt BoxTrial.VBox2162.target (floorOfK 4000 2162 BoxTrial.VBox2162.target) :=
  boxMarginAt_mono marginAt_2162 (by decide +kernel)
open private BoxTrial.VBox2165.whole_ok BoxTrial.VBox2165.node_checks BoxTrial.VBox2165.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2165
/-- archive line 2165: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2165 : BoxMarginAt BoxTrial.VBox2165.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2165.whole_ok BoxTrial.VBox2165.node_checks (by decide +kernel)
theorem marginK_2165 : BoxMarginAt BoxTrial.VBox2165.target (floorOfK 4000 2165 BoxTrial.VBox2165.target) :=
  boxMarginAt_mono marginAt_2165 (by decide +kernel)
open private BoxTrial.VBox2166.whole_ok BoxTrial.VBox2166.node_checks BoxTrial.VBox2166.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2166
/-- archive line 2166: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2166 : BoxMarginAt BoxTrial.VBox2166.target (47/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2166.whole_ok BoxTrial.VBox2166.node_checks (by decide +kernel)
theorem marginK_2166 : BoxMarginAt BoxTrial.VBox2166.target (floorOfK 4000 2166 BoxTrial.VBox2166.target) :=
  boxMarginAt_mono marginAt_2166 (by decide +kernel)
open private BoxTrial.VBox2168.whole_ok BoxTrial.VBox2168.node_checks BoxTrial.VBox2168.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2168
/-- archive line 2168: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2168 : BoxMarginAt BoxTrial.VBox2168.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2168.whole_ok BoxTrial.VBox2168.node_checks (by decide +kernel)
theorem marginK_2168 : BoxMarginAt BoxTrial.VBox2168.target (floorOfK 4000 2168 BoxTrial.VBox2168.target) :=
  boxMarginAt_mono marginAt_2168 (by decide +kernel)
open private BoxTrial.VBox2169.whole_ok BoxTrial.VBox2169.node_checks BoxTrial.VBox2169.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2169
/-- archive line 2169: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2169 : BoxMarginAt BoxTrial.VBox2169.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox2169.whole_ok BoxTrial.VBox2169.node_checks (by decide +kernel)
theorem marginK_2169 : BoxMarginAt BoxTrial.VBox2169.target (floorOfK 4000 2169 BoxTrial.VBox2169.target) :=
  boxMarginAt_mono marginAt_2169 (by decide +kernel)
open private BoxTrial.VBox2174.whole_ok BoxTrial.VBox2174.node_checks BoxTrial.VBox2174.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2174
/-- archive line 2174: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2174 : BoxMarginAt BoxTrial.VBox2174.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2174.whole_ok BoxTrial.VBox2174.node_checks (by decide +kernel)
theorem marginK_2174 : BoxMarginAt BoxTrial.VBox2174.target (floorOfK 4000 2174 BoxTrial.VBox2174.target) :=
  boxMarginAt_mono marginAt_2174 (by decide +kernel)
open private BoxTrial.VBox2175.whole_ok BoxTrial.VBox2175.node_checks BoxTrial.VBox2175.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2175
/-- archive line 2175: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2175 : BoxMarginAt BoxTrial.VBox2175.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2175.whole_ok BoxTrial.VBox2175.node_checks (by decide +kernel)
theorem marginK_2175 : BoxMarginAt BoxTrial.VBox2175.target (floorOfK 4000 2175 BoxTrial.VBox2175.target) :=
  boxMarginAt_mono marginAt_2175 (by decide +kernel)
open private BoxTrial.VBox2189.whole_ok BoxTrial.VBox2189.node_checks BoxTrial.VBox2189.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2189
/-- archive line 2189: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2189 : BoxMarginAt BoxTrial.VBox2189.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2189.whole_ok BoxTrial.VBox2189.node_checks (by decide +kernel)
theorem marginK_2189 : BoxMarginAt BoxTrial.VBox2189.target (floorOfK 4000 2189 BoxTrial.VBox2189.target) :=
  boxMarginAt_mono marginAt_2189 (by decide +kernel)
open private BoxTrial.VBox2203.whole_ok BoxTrial.VBox2203.node_checks BoxTrial.VBox2203.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2203
/-- archive line 2203: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2203 : BoxMarginAt BoxTrial.VBox2203.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2203.whole_ok BoxTrial.VBox2203.node_checks (by decide +kernel)
theorem marginK_2203 : BoxMarginAt BoxTrial.VBox2203.target (floorOfK 4000 2203 BoxTrial.VBox2203.target) :=
  boxMarginAt_mono marginAt_2203 (by decide +kernel)
open private BoxTrial.VBox2204.whole_ok BoxTrial.VBox2204.node_checks BoxTrial.VBox2204.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2204
/-- archive line 2204: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2204 : BoxMarginAt BoxTrial.VBox2204.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2204.whole_ok BoxTrial.VBox2204.node_checks (by decide +kernel)
theorem marginK_2204 : BoxMarginAt BoxTrial.VBox2204.target (floorOfK 4000 2204 BoxTrial.VBox2204.target) :=
  boxMarginAt_mono marginAt_2204 (by decide +kernel)
open private BoxTrial.VBox2206.whole_ok BoxTrial.VBox2206.node_checks BoxTrial.VBox2206.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2206
/-- archive line 2206: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2206 : BoxMarginAt BoxTrial.VBox2206.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2206.whole_ok BoxTrial.VBox2206.node_checks (by decide +kernel)
theorem marginK_2206 : BoxMarginAt BoxTrial.VBox2206.target (floorOfK 4000 2206 BoxTrial.VBox2206.target) :=
  boxMarginAt_mono marginAt_2206 (by decide +kernel)
open private BoxTrial.VBox2210.whole_ok BoxTrial.VBox2210.node_checks BoxTrial.VBox2210.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2210
/-- archive line 2210: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2210 : BoxMarginAt BoxTrial.VBox2210.target (19/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2210.whole_ok BoxTrial.VBox2210.node_checks (by decide +kernel)
theorem marginK_2210 : BoxMarginAt BoxTrial.VBox2210.target (floorOfK 4000 2210 BoxTrial.VBox2210.target) :=
  boxMarginAt_mono marginAt_2210 (by decide +kernel)
open private BoxTrial.VBox2211.whole_ok BoxTrial.VBox2211.node_checks BoxTrial.VBox2211.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2211
/-- archive line 2211: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2211 : BoxMarginAt BoxTrial.VBox2211.target (37/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2211.whole_ok BoxTrial.VBox2211.node_checks (by decide +kernel)
theorem marginK_2211 : BoxMarginAt BoxTrial.VBox2211.target (floorOfK 4000 2211 BoxTrial.VBox2211.target) :=
  boxMarginAt_mono marginAt_2211 (by decide +kernel)
open private BoxTrial.VBox2213.whole_ok BoxTrial.VBox2213.node_checks BoxTrial.VBox2213.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2213
/-- archive line 2213: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2213 : BoxMarginAt BoxTrial.VBox2213.target (43/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2213.whole_ok BoxTrial.VBox2213.node_checks (by decide +kernel)
theorem marginK_2213 : BoxMarginAt BoxTrial.VBox2213.target (floorOfK 4000 2213 BoxTrial.VBox2213.target) :=
  boxMarginAt_mono marginAt_2213 (by decide +kernel)
open private BoxTrial.VBox2222.whole_ok BoxTrial.VBox2222.node_checks BoxTrial.VBox2222.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2222
/-- archive line 2222: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2222 : BoxMarginAt BoxTrial.VBox2222.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2222.whole_ok BoxTrial.VBox2222.node_checks (by decide +kernel)
theorem marginK_2222 : BoxMarginAt BoxTrial.VBox2222.target (floorOfK 4000 2222 BoxTrial.VBox2222.target) :=
  boxMarginAt_mono marginAt_2222 (by decide +kernel)
open private BoxTrial.VBox2227.whole_ok BoxTrial.VBox2227.node_checks BoxTrial.VBox2227.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2227
/-- archive line 2227: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2227 : BoxMarginAt BoxTrial.VBox2227.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2227.whole_ok BoxTrial.VBox2227.node_checks (by decide +kernel)
theorem marginK_2227 : BoxMarginAt BoxTrial.VBox2227.target (floorOfK 4000 2227 BoxTrial.VBox2227.target) :=
  boxMarginAt_mono marginAt_2227 (by decide +kernel)
open private BoxTrial.VBox2239.whole_ok BoxTrial.VBox2239.node_checks BoxTrial.VBox2239.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2239
/-- archive line 2239: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2239 : BoxMarginAt BoxTrial.VBox2239.target (3/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox2239.whole_ok BoxTrial.VBox2239.node_checks (by decide +kernel)
theorem marginK_2239 : BoxMarginAt BoxTrial.VBox2239.target (floorOfK 4000 2239 BoxTrial.VBox2239.target) :=
  boxMarginAt_mono marginAt_2239 (by decide +kernel)
open private BoxTrial.VBox2241.whole_ok BoxTrial.VBox2241.node_checks BoxTrial.VBox2241.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2241
/-- archive line 2241: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2241 : BoxMarginAt BoxTrial.VBox2241.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2241.whole_ok BoxTrial.VBox2241.node_checks (by decide +kernel)
theorem marginK_2241 : BoxMarginAt BoxTrial.VBox2241.target (floorOfK 4000 2241 BoxTrial.VBox2241.target) :=
  boxMarginAt_mono marginAt_2241 (by decide +kernel)
open private BoxTrial.VBox2242.whole_ok BoxTrial.VBox2242.node_checks BoxTrial.VBox2242.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2242
/-- archive line 2242: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2242 : BoxMarginAt BoxTrial.VBox2242.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2242.whole_ok BoxTrial.VBox2242.node_checks (by decide +kernel)
theorem marginK_2242 : BoxMarginAt BoxTrial.VBox2242.target (floorOfK 4000 2242 BoxTrial.VBox2242.target) :=
  boxMarginAt_mono marginAt_2242 (by decide +kernel)
open private BoxTrial.VBox2246.whole_ok BoxTrial.VBox2246.node_checks BoxTrial.VBox2246.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2246
/-- archive line 2246: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2246 : BoxMarginAt BoxTrial.VBox2246.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox2246.whole_ok BoxTrial.VBox2246.node_checks (by decide +kernel)
theorem marginK_2246 : BoxMarginAt BoxTrial.VBox2246.target (floorOfK 4000 2246 BoxTrial.VBox2246.target) :=
  boxMarginAt_mono marginAt_2246 (by decide +kernel)
open private BoxTrial.VBox2249.whole_ok BoxTrial.VBox2249.node_checks BoxTrial.VBox2249.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2249
/-- archive line 2249: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2249 : BoxMarginAt BoxTrial.VBox2249.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2249.whole_ok BoxTrial.VBox2249.node_checks (by decide +kernel)
theorem marginK_2249 : BoxMarginAt BoxTrial.VBox2249.target (floorOfK 4000 2249 BoxTrial.VBox2249.target) :=
  boxMarginAt_mono marginAt_2249 (by decide +kernel)
open private BoxTrial.VBox2254.whole_ok BoxTrial.VBox2254.node_checks BoxTrial.VBox2254.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2254
/-- archive line 2254: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2254 : BoxMarginAt BoxTrial.VBox2254.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2254.whole_ok BoxTrial.VBox2254.node_checks (by decide +kernel)
theorem marginK_2254 : BoxMarginAt BoxTrial.VBox2254.target (floorOfK 4000 2254 BoxTrial.VBox2254.target) :=
  boxMarginAt_mono marginAt_2254 (by decide +kernel)
open private BoxTrial.VBox2256.whole_ok BoxTrial.VBox2256.node_checks BoxTrial.VBox2256.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2256
/-- archive line 2256: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2256 : BoxMarginAt BoxTrial.VBox2256.target (11/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2256.whole_ok BoxTrial.VBox2256.node_checks (by decide +kernel)
theorem marginK_2256 : BoxMarginAt BoxTrial.VBox2256.target (floorOfK 4000 2256 BoxTrial.VBox2256.target) :=
  boxMarginAt_mono marginAt_2256 (by decide +kernel)
open private BoxTrial.VBox2261.whole_ok BoxTrial.VBox2261.node_checks BoxTrial.VBox2261.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2261
/-- archive line 2261: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2261 : BoxMarginAt BoxTrial.VBox2261.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2261.whole_ok BoxTrial.VBox2261.node_checks (by decide +kernel)
theorem marginK_2261 : BoxMarginAt BoxTrial.VBox2261.target (floorOfK 4000 2261 BoxTrial.VBox2261.target) :=
  boxMarginAt_mono marginAt_2261 (by decide +kernel)
open private BoxTrial.VBox2278.whole_ok BoxTrial.VBox2278.node_checks BoxTrial.VBox2278.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2278
/-- archive line 2278: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2278 : BoxMarginAt BoxTrial.VBox2278.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2278.whole_ok BoxTrial.VBox2278.node_checks (by decide +kernel)
theorem marginK_2278 : BoxMarginAt BoxTrial.VBox2278.target (floorOfK 4000 2278 BoxTrial.VBox2278.target) :=
  boxMarginAt_mono marginAt_2278 (by decide +kernel)
open private BoxTrial.VBox2279.whole_ok BoxTrial.VBox2279.node_checks BoxTrial.VBox2279.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2279
/-- archive line 2279: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2279 : BoxMarginAt BoxTrial.VBox2279.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2279.whole_ok BoxTrial.VBox2279.node_checks (by decide +kernel)
theorem marginK_2279 : BoxMarginAt BoxTrial.VBox2279.target (floorOfK 4000 2279 BoxTrial.VBox2279.target) :=
  boxMarginAt_mono marginAt_2279 (by decide +kernel)
open private BoxTrial.VBox2293.whole_ok BoxTrial.VBox2293.node_checks BoxTrial.VBox2293.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2293
/-- archive line 2293: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2293 : BoxMarginAt BoxTrial.VBox2293.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox2293.whole_ok BoxTrial.VBox2293.node_checks (by decide +kernel)
theorem marginK_2293 : BoxMarginAt BoxTrial.VBox2293.target (floorOfK 4000 2293 BoxTrial.VBox2293.target) :=
  boxMarginAt_mono marginAt_2293 (by decide +kernel)
open private BoxTrial.VBox2296.whole_ok BoxTrial.VBox2296.node_checks BoxTrial.VBox2296.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2296
/-- archive line 2296: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2296 : BoxMarginAt BoxTrial.VBox2296.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2296.whole_ok BoxTrial.VBox2296.node_checks (by decide +kernel)
theorem marginK_2296 : BoxMarginAt BoxTrial.VBox2296.target (floorOfK 4000 2296 BoxTrial.VBox2296.target) :=
  boxMarginAt_mono marginAt_2296 (by decide +kernel)
open private BoxTrial.VBox2297.whole_ok BoxTrial.VBox2297.node_checks BoxTrial.VBox2297.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2297
/-- archive line 2297: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2297 : BoxMarginAt BoxTrial.VBox2297.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2297.whole_ok BoxTrial.VBox2297.node_checks (by decide +kernel)
theorem marginK_2297 : BoxMarginAt BoxTrial.VBox2297.target (floorOfK 4000 2297 BoxTrial.VBox2297.target) :=
  boxMarginAt_mono marginAt_2297 (by decide +kernel)
open private BoxTrial.VBox2300.whole_ok BoxTrial.VBox2300.node_checks BoxTrial.VBox2300.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2300
/-- archive line 2300: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2300 : BoxMarginAt BoxTrial.VBox2300.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2300.whole_ok BoxTrial.VBox2300.node_checks (by decide +kernel)
theorem marginK_2300 : BoxMarginAt BoxTrial.VBox2300.target (floorOfK 4000 2300 BoxTrial.VBox2300.target) :=
  boxMarginAt_mono marginAt_2300 (by decide +kernel)
open private BoxTrial.VBox2301.whole_ok BoxTrial.VBox2301.node_checks BoxTrial.VBox2301.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2301
/-- archive line 2301: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2301 : BoxMarginAt BoxTrial.VBox2301.target (49/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2301.whole_ok BoxTrial.VBox2301.node_checks (by decide +kernel)
theorem marginK_2301 : BoxMarginAt BoxTrial.VBox2301.target (floorOfK 4000 2301 BoxTrial.VBox2301.target) :=
  boxMarginAt_mono marginAt_2301 (by decide +kernel)
open private BoxTrial.VBox2303.whole_ok BoxTrial.VBox2303.node_checks BoxTrial.VBox2303.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2303
/-- archive line 2303: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2303 : BoxMarginAt BoxTrial.VBox2303.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2303.whole_ok BoxTrial.VBox2303.node_checks (by decide +kernel)
theorem marginK_2303 : BoxMarginAt BoxTrial.VBox2303.target (floorOfK 4000 2303 BoxTrial.VBox2303.target) :=
  boxMarginAt_mono marginAt_2303 (by decide +kernel)
end BoxTrial.VAt_c015
