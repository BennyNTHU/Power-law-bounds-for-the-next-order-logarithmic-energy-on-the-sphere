import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17152
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17153
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17155
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17157
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17158
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17161
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17162
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17164
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17165
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17170
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17171
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17174
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17175
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17177
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17182
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17183
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17185
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17191
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17199
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17202
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17203
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17205
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17210
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17211
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17213
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17218
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17231
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17232
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17234
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17235
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17238
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17239
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17241
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17242
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17246
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17251
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17258
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17263
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17272
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17273
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17275
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17279
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17296
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17297
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17299
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17300
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17303
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17306
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17312
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17317
namespace BoxTrial.VAt_c105
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox17152.whole_ok BoxTrial.VBox17152.node_checks BoxTrial.VBox17152.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17152
/-- archive line 17152: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17152 : BoxMarginAt BoxTrial.VBox17152.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17152.whole_ok BoxTrial.VBox17152.node_checks (by decide +kernel)
theorem marginK_17152 : BoxMarginAt BoxTrial.VBox17152.target (floorOfK 4000 17152 BoxTrial.VBox17152.target) :=
  boxMarginAt_mono marginAt_17152 (by decide +kernel)
open private BoxTrial.VBox17153.whole_ok BoxTrial.VBox17153.node_checks BoxTrial.VBox17153.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17153
/-- archive line 17153: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17153 : BoxMarginAt BoxTrial.VBox17153.target (89/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17153.whole_ok BoxTrial.VBox17153.node_checks (by decide +kernel)
theorem marginK_17153 : BoxMarginAt BoxTrial.VBox17153.target (floorOfK 4000 17153 BoxTrial.VBox17153.target) :=
  boxMarginAt_mono marginAt_17153 (by decide +kernel)
open private BoxTrial.VBox17155.whole_ok BoxTrial.VBox17155.node_checks BoxTrial.VBox17155.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17155
/-- archive line 17155: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17155 : BoxMarginAt BoxTrial.VBox17155.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17155.whole_ok BoxTrial.VBox17155.node_checks (by decide +kernel)
theorem marginK_17155 : BoxMarginAt BoxTrial.VBox17155.target (floorOfK 4000 17155 BoxTrial.VBox17155.target) :=
  boxMarginAt_mono marginAt_17155 (by decide +kernel)
open private BoxTrial.VBox17157.whole_ok BoxTrial.VBox17157.node_checks BoxTrial.VBox17157.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17157
/-- archive line 17157: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17157 : BoxMarginAt BoxTrial.VBox17157.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17157.whole_ok BoxTrial.VBox17157.node_checks (by decide +kernel)
theorem marginK_17157 : BoxMarginAt BoxTrial.VBox17157.target (floorOfK 4000 17157 BoxTrial.VBox17157.target) :=
  boxMarginAt_mono marginAt_17157 (by decide +kernel)
open private BoxTrial.VBox17158.whole_ok BoxTrial.VBox17158.node_checks BoxTrial.VBox17158.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17158
/-- archive line 17158: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17158 : BoxMarginAt BoxTrial.VBox17158.target (93/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17158.whole_ok BoxTrial.VBox17158.node_checks (by decide +kernel)
theorem marginK_17158 : BoxMarginAt BoxTrial.VBox17158.target (floorOfK 4000 17158 BoxTrial.VBox17158.target) :=
  boxMarginAt_mono marginAt_17158 (by decide +kernel)
open private BoxTrial.VBox17161.whole_ok BoxTrial.VBox17161.node_checks BoxTrial.VBox17161.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17161
/-- archive line 17161: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17161 : BoxMarginAt BoxTrial.VBox17161.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17161.whole_ok BoxTrial.VBox17161.node_checks (by decide +kernel)
theorem marginK_17161 : BoxMarginAt BoxTrial.VBox17161.target (floorOfK 4000 17161 BoxTrial.VBox17161.target) :=
  boxMarginAt_mono marginAt_17161 (by decide +kernel)
open private BoxTrial.VBox17162.whole_ok BoxTrial.VBox17162.node_checks BoxTrial.VBox17162.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17162
/-- archive line 17162: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17162 : BoxMarginAt BoxTrial.VBox17162.target (3/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox17162.whole_ok BoxTrial.VBox17162.node_checks (by decide +kernel)
theorem marginK_17162 : BoxMarginAt BoxTrial.VBox17162.target (floorOfK 4000 17162 BoxTrial.VBox17162.target) :=
  boxMarginAt_mono marginAt_17162 (by decide +kernel)
open private BoxTrial.VBox17164.whole_ok BoxTrial.VBox17164.node_checks BoxTrial.VBox17164.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17164
/-- archive line 17164: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17164 : BoxMarginAt BoxTrial.VBox17164.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17164.whole_ok BoxTrial.VBox17164.node_checks (by decide +kernel)
theorem marginK_17164 : BoxMarginAt BoxTrial.VBox17164.target (floorOfK 4000 17164 BoxTrial.VBox17164.target) :=
  boxMarginAt_mono marginAt_17164 (by decide +kernel)
open private BoxTrial.VBox17165.whole_ok BoxTrial.VBox17165.node_checks BoxTrial.VBox17165.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17165
/-- archive line 17165: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17165 : BoxMarginAt BoxTrial.VBox17165.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17165.whole_ok BoxTrial.VBox17165.node_checks (by decide +kernel)
theorem marginK_17165 : BoxMarginAt BoxTrial.VBox17165.target (floorOfK 4000 17165 BoxTrial.VBox17165.target) :=
  boxMarginAt_mono marginAt_17165 (by decide +kernel)
open private BoxTrial.VBox17170.whole_ok BoxTrial.VBox17170.node_checks BoxTrial.VBox17170.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17170
/-- archive line 17170: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17170 : BoxMarginAt BoxTrial.VBox17170.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox17170.whole_ok BoxTrial.VBox17170.node_checks (by decide +kernel)
theorem marginK_17170 : BoxMarginAt BoxTrial.VBox17170.target (floorOfK 4000 17170 BoxTrial.VBox17170.target) :=
  boxMarginAt_mono marginAt_17170 (by decide +kernel)
open private BoxTrial.VBox17171.whole_ok BoxTrial.VBox17171.node_checks BoxTrial.VBox17171.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17171
/-- archive line 17171: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17171 : BoxMarginAt BoxTrial.VBox17171.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17171.whole_ok BoxTrial.VBox17171.node_checks (by decide +kernel)
theorem marginK_17171 : BoxMarginAt BoxTrial.VBox17171.target (floorOfK 4000 17171 BoxTrial.VBox17171.target) :=
  boxMarginAt_mono marginAt_17171 (by decide +kernel)
open private BoxTrial.VBox17174.whole_ok BoxTrial.VBox17174.node_checks BoxTrial.VBox17174.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17174
/-- archive line 17174: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17174 : BoxMarginAt BoxTrial.VBox17174.target (77/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17174.whole_ok BoxTrial.VBox17174.node_checks (by decide +kernel)
theorem marginK_17174 : BoxMarginAt BoxTrial.VBox17174.target (floorOfK 4000 17174 BoxTrial.VBox17174.target) :=
  boxMarginAt_mono marginAt_17174 (by decide +kernel)
open private BoxTrial.VBox17175.whole_ok BoxTrial.VBox17175.node_checks BoxTrial.VBox17175.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17175
/-- archive line 17175: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17175 : BoxMarginAt BoxTrial.VBox17175.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17175.whole_ok BoxTrial.VBox17175.node_checks (by decide +kernel)
theorem marginK_17175 : BoxMarginAt BoxTrial.VBox17175.target (floorOfK 4000 17175 BoxTrial.VBox17175.target) :=
  boxMarginAt_mono marginAt_17175 (by decide +kernel)
open private BoxTrial.VBox17177.whole_ok BoxTrial.VBox17177.node_checks BoxTrial.VBox17177.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17177
/-- archive line 17177: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17177 : BoxMarginAt BoxTrial.VBox17177.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17177.whole_ok BoxTrial.VBox17177.node_checks (by decide +kernel)
theorem marginK_17177 : BoxMarginAt BoxTrial.VBox17177.target (floorOfK 4000 17177 BoxTrial.VBox17177.target) :=
  boxMarginAt_mono marginAt_17177 (by decide +kernel)
open private BoxTrial.VBox17182.whole_ok BoxTrial.VBox17182.node_checks BoxTrial.VBox17182.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17182
/-- archive line 17182: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17182 : BoxMarginAt BoxTrial.VBox17182.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17182.whole_ok BoxTrial.VBox17182.node_checks (by decide +kernel)
theorem marginK_17182 : BoxMarginAt BoxTrial.VBox17182.target (floorOfK 4000 17182 BoxTrial.VBox17182.target) :=
  boxMarginAt_mono marginAt_17182 (by decide +kernel)
open private BoxTrial.VBox17183.whole_ok BoxTrial.VBox17183.node_checks BoxTrial.VBox17183.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17183
/-- archive line 17183: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17183 : BoxMarginAt BoxTrial.VBox17183.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17183.whole_ok BoxTrial.VBox17183.node_checks (by decide +kernel)
theorem marginK_17183 : BoxMarginAt BoxTrial.VBox17183.target (floorOfK 4000 17183 BoxTrial.VBox17183.target) :=
  boxMarginAt_mono marginAt_17183 (by decide +kernel)
open private BoxTrial.VBox17185.whole_ok BoxTrial.VBox17185.node_checks BoxTrial.VBox17185.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17185
/-- archive line 17185: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17185 : BoxMarginAt BoxTrial.VBox17185.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17185.whole_ok BoxTrial.VBox17185.node_checks (by decide +kernel)
theorem marginK_17185 : BoxMarginAt BoxTrial.VBox17185.target (floorOfK 4000 17185 BoxTrial.VBox17185.target) :=
  boxMarginAt_mono marginAt_17185 (by decide +kernel)
open private BoxTrial.VBox17191.whole_ok BoxTrial.VBox17191.node_checks BoxTrial.VBox17191.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17191
/-- archive line 17191: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17191 : BoxMarginAt BoxTrial.VBox17191.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17191.whole_ok BoxTrial.VBox17191.node_checks (by decide +kernel)
theorem marginK_17191 : BoxMarginAt BoxTrial.VBox17191.target (floorOfK 4000 17191 BoxTrial.VBox17191.target) :=
  boxMarginAt_mono marginAt_17191 (by decide +kernel)
open private BoxTrial.VBox17199.whole_ok BoxTrial.VBox17199.node_checks BoxTrial.VBox17199.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17199
/-- archive line 17199: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17199 : BoxMarginAt BoxTrial.VBox17199.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17199.whole_ok BoxTrial.VBox17199.node_checks (by decide +kernel)
theorem marginK_17199 : BoxMarginAt BoxTrial.VBox17199.target (floorOfK 4000 17199 BoxTrial.VBox17199.target) :=
  boxMarginAt_mono marginAt_17199 (by decide +kernel)
open private BoxTrial.VBox17202.whole_ok BoxTrial.VBox17202.node_checks BoxTrial.VBox17202.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17202
/-- archive line 17202: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17202 : BoxMarginAt BoxTrial.VBox17202.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17202.whole_ok BoxTrial.VBox17202.node_checks (by decide +kernel)
theorem marginK_17202 : BoxMarginAt BoxTrial.VBox17202.target (floorOfK 4000 17202 BoxTrial.VBox17202.target) :=
  boxMarginAt_mono marginAt_17202 (by decide +kernel)
open private BoxTrial.VBox17203.whole_ok BoxTrial.VBox17203.node_checks BoxTrial.VBox17203.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17203
/-- archive line 17203: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17203 : BoxMarginAt BoxTrial.VBox17203.target (93/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17203.whole_ok BoxTrial.VBox17203.node_checks (by decide +kernel)
theorem marginK_17203 : BoxMarginAt BoxTrial.VBox17203.target (floorOfK 4000 17203 BoxTrial.VBox17203.target) :=
  boxMarginAt_mono marginAt_17203 (by decide +kernel)
open private BoxTrial.VBox17205.whole_ok BoxTrial.VBox17205.node_checks BoxTrial.VBox17205.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17205
/-- archive line 17205: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17205 : BoxMarginAt BoxTrial.VBox17205.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17205.whole_ok BoxTrial.VBox17205.node_checks (by decide +kernel)
theorem marginK_17205 : BoxMarginAt BoxTrial.VBox17205.target (floorOfK 4000 17205 BoxTrial.VBox17205.target) :=
  boxMarginAt_mono marginAt_17205 (by decide +kernel)
open private BoxTrial.VBox17210.whole_ok BoxTrial.VBox17210.node_checks BoxTrial.VBox17210.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17210
/-- archive line 17210: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17210 : BoxMarginAt BoxTrial.VBox17210.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17210.whole_ok BoxTrial.VBox17210.node_checks (by decide +kernel)
theorem marginK_17210 : BoxMarginAt BoxTrial.VBox17210.target (floorOfK 4000 17210 BoxTrial.VBox17210.target) :=
  boxMarginAt_mono marginAt_17210 (by decide +kernel)
open private BoxTrial.VBox17211.whole_ok BoxTrial.VBox17211.node_checks BoxTrial.VBox17211.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17211
/-- archive line 17211: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17211 : BoxMarginAt BoxTrial.VBox17211.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17211.whole_ok BoxTrial.VBox17211.node_checks (by decide +kernel)
theorem marginK_17211 : BoxMarginAt BoxTrial.VBox17211.target (floorOfK 4000 17211 BoxTrial.VBox17211.target) :=
  boxMarginAt_mono marginAt_17211 (by decide +kernel)
open private BoxTrial.VBox17213.whole_ok BoxTrial.VBox17213.node_checks BoxTrial.VBox17213.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17213
/-- archive line 17213: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17213 : BoxMarginAt BoxTrial.VBox17213.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17213.whole_ok BoxTrial.VBox17213.node_checks (by decide +kernel)
theorem marginK_17213 : BoxMarginAt BoxTrial.VBox17213.target (floorOfK 4000 17213 BoxTrial.VBox17213.target) :=
  boxMarginAt_mono marginAt_17213 (by decide +kernel)
open private BoxTrial.VBox17218.whole_ok BoxTrial.VBox17218.node_checks BoxTrial.VBox17218.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17218
/-- archive line 17218: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17218 : BoxMarginAt BoxTrial.VBox17218.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17218.whole_ok BoxTrial.VBox17218.node_checks (by decide +kernel)
theorem marginK_17218 : BoxMarginAt BoxTrial.VBox17218.target (floorOfK 4000 17218 BoxTrial.VBox17218.target) :=
  boxMarginAt_mono marginAt_17218 (by decide +kernel)
open private BoxTrial.VBox17231.whole_ok BoxTrial.VBox17231.node_checks BoxTrial.VBox17231.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17231
/-- archive line 17231: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17231 : BoxMarginAt BoxTrial.VBox17231.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox17231.whole_ok BoxTrial.VBox17231.node_checks (by decide +kernel)
theorem marginK_17231 : BoxMarginAt BoxTrial.VBox17231.target (floorOfK 4000 17231 BoxTrial.VBox17231.target) :=
  boxMarginAt_mono marginAt_17231 (by decide +kernel)
open private BoxTrial.VBox17232.whole_ok BoxTrial.VBox17232.node_checks BoxTrial.VBox17232.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17232
/-- archive line 17232: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17232 : BoxMarginAt BoxTrial.VBox17232.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17232.whole_ok BoxTrial.VBox17232.node_checks (by decide +kernel)
theorem marginK_17232 : BoxMarginAt BoxTrial.VBox17232.target (floorOfK 4000 17232 BoxTrial.VBox17232.target) :=
  boxMarginAt_mono marginAt_17232 (by decide +kernel)
open private BoxTrial.VBox17234.whole_ok BoxTrial.VBox17234.node_checks BoxTrial.VBox17234.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17234
/-- archive line 17234: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17234 : BoxMarginAt BoxTrial.VBox17234.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17234.whole_ok BoxTrial.VBox17234.node_checks (by decide +kernel)
theorem marginK_17234 : BoxMarginAt BoxTrial.VBox17234.target (floorOfK 4000 17234 BoxTrial.VBox17234.target) :=
  boxMarginAt_mono marginAt_17234 (by decide +kernel)
open private BoxTrial.VBox17235.whole_ok BoxTrial.VBox17235.node_checks BoxTrial.VBox17235.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17235
/-- archive line 17235: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17235 : BoxMarginAt BoxTrial.VBox17235.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17235.whole_ok BoxTrial.VBox17235.node_checks (by decide +kernel)
theorem marginK_17235 : BoxMarginAt BoxTrial.VBox17235.target (floorOfK 4000 17235 BoxTrial.VBox17235.target) :=
  boxMarginAt_mono marginAt_17235 (by decide +kernel)
open private BoxTrial.VBox17238.whole_ok BoxTrial.VBox17238.node_checks BoxTrial.VBox17238.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17238
/-- archive line 17238: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17238 : BoxMarginAt BoxTrial.VBox17238.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17238.whole_ok BoxTrial.VBox17238.node_checks (by decide +kernel)
theorem marginK_17238 : BoxMarginAt BoxTrial.VBox17238.target (floorOfK 4000 17238 BoxTrial.VBox17238.target) :=
  boxMarginAt_mono marginAt_17238 (by decide +kernel)
open private BoxTrial.VBox17239.whole_ok BoxTrial.VBox17239.node_checks BoxTrial.VBox17239.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17239
/-- archive line 17239: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17239 : BoxMarginAt BoxTrial.VBox17239.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17239.whole_ok BoxTrial.VBox17239.node_checks (by decide +kernel)
theorem marginK_17239 : BoxMarginAt BoxTrial.VBox17239.target (floorOfK 4000 17239 BoxTrial.VBox17239.target) :=
  boxMarginAt_mono marginAt_17239 (by decide +kernel)
open private BoxTrial.VBox17241.whole_ok BoxTrial.VBox17241.node_checks BoxTrial.VBox17241.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17241
/-- archive line 17241: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17241 : BoxMarginAt BoxTrial.VBox17241.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17241.whole_ok BoxTrial.VBox17241.node_checks (by decide +kernel)
theorem marginK_17241 : BoxMarginAt BoxTrial.VBox17241.target (floorOfK 4000 17241 BoxTrial.VBox17241.target) :=
  boxMarginAt_mono marginAt_17241 (by decide +kernel)
open private BoxTrial.VBox17242.whole_ok BoxTrial.VBox17242.node_checks BoxTrial.VBox17242.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17242
/-- archive line 17242: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17242 : BoxMarginAt BoxTrial.VBox17242.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17242.whole_ok BoxTrial.VBox17242.node_checks (by decide +kernel)
theorem marginK_17242 : BoxMarginAt BoxTrial.VBox17242.target (floorOfK 4000 17242 BoxTrial.VBox17242.target) :=
  boxMarginAt_mono marginAt_17242 (by decide +kernel)
open private BoxTrial.VBox17246.whole_ok BoxTrial.VBox17246.node_checks BoxTrial.VBox17246.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17246
/-- archive line 17246: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17246 : BoxMarginAt BoxTrial.VBox17246.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17246.whole_ok BoxTrial.VBox17246.node_checks (by decide +kernel)
theorem marginK_17246 : BoxMarginAt BoxTrial.VBox17246.target (floorOfK 4000 17246 BoxTrial.VBox17246.target) :=
  boxMarginAt_mono marginAt_17246 (by decide +kernel)
open private BoxTrial.VBox17251.whole_ok BoxTrial.VBox17251.node_checks BoxTrial.VBox17251.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17251
/-- archive line 17251: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17251 : BoxMarginAt BoxTrial.VBox17251.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17251.whole_ok BoxTrial.VBox17251.node_checks (by decide +kernel)
theorem marginK_17251 : BoxMarginAt BoxTrial.VBox17251.target (floorOfK 4000 17251 BoxTrial.VBox17251.target) :=
  boxMarginAt_mono marginAt_17251 (by decide +kernel)
open private BoxTrial.VBox17258.whole_ok BoxTrial.VBox17258.node_checks BoxTrial.VBox17258.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17258
/-- archive line 17258: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17258 : BoxMarginAt BoxTrial.VBox17258.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17258.whole_ok BoxTrial.VBox17258.node_checks (by decide +kernel)
theorem marginK_17258 : BoxMarginAt BoxTrial.VBox17258.target (floorOfK 4000 17258 BoxTrial.VBox17258.target) :=
  boxMarginAt_mono marginAt_17258 (by decide +kernel)
open private BoxTrial.VBox17263.whole_ok BoxTrial.VBox17263.node_checks BoxTrial.VBox17263.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17263
/-- archive line 17263: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17263 : BoxMarginAt BoxTrial.VBox17263.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17263.whole_ok BoxTrial.VBox17263.node_checks (by decide +kernel)
theorem marginK_17263 : BoxMarginAt BoxTrial.VBox17263.target (floorOfK 4000 17263 BoxTrial.VBox17263.target) :=
  boxMarginAt_mono marginAt_17263 (by decide +kernel)
open private BoxTrial.VBox17272.whole_ok BoxTrial.VBox17272.node_checks BoxTrial.VBox17272.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17272
/-- archive line 17272: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17272 : BoxMarginAt BoxTrial.VBox17272.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17272.whole_ok BoxTrial.VBox17272.node_checks (by decide +kernel)
theorem marginK_17272 : BoxMarginAt BoxTrial.VBox17272.target (floorOfK 4000 17272 BoxTrial.VBox17272.target) :=
  boxMarginAt_mono marginAt_17272 (by decide +kernel)
open private BoxTrial.VBox17273.whole_ok BoxTrial.VBox17273.node_checks BoxTrial.VBox17273.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17273
/-- archive line 17273: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17273 : BoxMarginAt BoxTrial.VBox17273.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17273.whole_ok BoxTrial.VBox17273.node_checks (by decide +kernel)
theorem marginK_17273 : BoxMarginAt BoxTrial.VBox17273.target (floorOfK 4000 17273 BoxTrial.VBox17273.target) :=
  boxMarginAt_mono marginAt_17273 (by decide +kernel)
open private BoxTrial.VBox17275.whole_ok BoxTrial.VBox17275.node_checks BoxTrial.VBox17275.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17275
/-- archive line 17275: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17275 : BoxMarginAt BoxTrial.VBox17275.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17275.whole_ok BoxTrial.VBox17275.node_checks (by decide +kernel)
theorem marginK_17275 : BoxMarginAt BoxTrial.VBox17275.target (floorOfK 4000 17275 BoxTrial.VBox17275.target) :=
  boxMarginAt_mono marginAt_17275 (by decide +kernel)
open private BoxTrial.VBox17279.whole_ok BoxTrial.VBox17279.node_checks BoxTrial.VBox17279.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17279
/-- archive line 17279: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17279 : BoxMarginAt BoxTrial.VBox17279.target (33/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17279.whole_ok BoxTrial.VBox17279.node_checks (by decide +kernel)
theorem marginK_17279 : BoxMarginAt BoxTrial.VBox17279.target (floorOfK 4000 17279 BoxTrial.VBox17279.target) :=
  boxMarginAt_mono marginAt_17279 (by decide +kernel)
open private BoxTrial.VBox17296.whole_ok BoxTrial.VBox17296.node_checks BoxTrial.VBox17296.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17296
/-- archive line 17296: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17296 : BoxMarginAt BoxTrial.VBox17296.target (49/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17296.whole_ok BoxTrial.VBox17296.node_checks (by decide +kernel)
theorem marginK_17296 : BoxMarginAt BoxTrial.VBox17296.target (floorOfK 4000 17296 BoxTrial.VBox17296.target) :=
  boxMarginAt_mono marginAt_17296 (by decide +kernel)
open private BoxTrial.VBox17297.whole_ok BoxTrial.VBox17297.node_checks BoxTrial.VBox17297.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17297
/-- archive line 17297: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17297 : BoxMarginAt BoxTrial.VBox17297.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17297.whole_ok BoxTrial.VBox17297.node_checks (by decide +kernel)
theorem marginK_17297 : BoxMarginAt BoxTrial.VBox17297.target (floorOfK 4000 17297 BoxTrial.VBox17297.target) :=
  boxMarginAt_mono marginAt_17297 (by decide +kernel)
open private BoxTrial.VBox17299.whole_ok BoxTrial.VBox17299.node_checks BoxTrial.VBox17299.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17299
/-- archive line 17299: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17299 : BoxMarginAt BoxTrial.VBox17299.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17299.whole_ok BoxTrial.VBox17299.node_checks (by decide +kernel)
theorem marginK_17299 : BoxMarginAt BoxTrial.VBox17299.target (floorOfK 4000 17299 BoxTrial.VBox17299.target) :=
  boxMarginAt_mono marginAt_17299 (by decide +kernel)
open private BoxTrial.VBox17300.whole_ok BoxTrial.VBox17300.node_checks BoxTrial.VBox17300.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17300
/-- archive line 17300: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17300 : BoxMarginAt BoxTrial.VBox17300.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17300.whole_ok BoxTrial.VBox17300.node_checks (by decide +kernel)
theorem marginK_17300 : BoxMarginAt BoxTrial.VBox17300.target (floorOfK 4000 17300 BoxTrial.VBox17300.target) :=
  boxMarginAt_mono marginAt_17300 (by decide +kernel)
open private BoxTrial.VBox17303.whole_ok BoxTrial.VBox17303.node_checks BoxTrial.VBox17303.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17303
/-- archive line 17303: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17303 : BoxMarginAt BoxTrial.VBox17303.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17303.whole_ok BoxTrial.VBox17303.node_checks (by decide +kernel)
theorem marginK_17303 : BoxMarginAt BoxTrial.VBox17303.target (floorOfK 4000 17303 BoxTrial.VBox17303.target) :=
  boxMarginAt_mono marginAt_17303 (by decide +kernel)
open private BoxTrial.VBox17306.whole_ok BoxTrial.VBox17306.node_checks BoxTrial.VBox17306.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17306
/-- archive line 17306: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17306 : BoxMarginAt BoxTrial.VBox17306.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17306.whole_ok BoxTrial.VBox17306.node_checks (by decide +kernel)
theorem marginK_17306 : BoxMarginAt BoxTrial.VBox17306.target (floorOfK 4000 17306 BoxTrial.VBox17306.target) :=
  boxMarginAt_mono marginAt_17306 (by decide +kernel)
open private BoxTrial.VBox17312.whole_ok BoxTrial.VBox17312.node_checks BoxTrial.VBox17312.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17312
/-- archive line 17312: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17312 : BoxMarginAt BoxTrial.VBox17312.target (47/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17312.whole_ok BoxTrial.VBox17312.node_checks (by decide +kernel)
theorem marginK_17312 : BoxMarginAt BoxTrial.VBox17312.target (floorOfK 4000 17312 BoxTrial.VBox17312.target) :=
  boxMarginAt_mono marginAt_17312 (by decide +kernel)
open private BoxTrial.VBox17317.whole_ok BoxTrial.VBox17317.node_checks BoxTrial.VBox17317.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17317
/-- archive line 17317: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17317 : BoxMarginAt BoxTrial.VBox17317.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17317.whole_ok BoxTrial.VBox17317.node_checks (by decide +kernel)
theorem marginK_17317 : BoxMarginAt BoxTrial.VBox17317.target (floorOfK 4000 17317 BoxTrial.VBox17317.target) :=
  boxMarginAt_mono marginAt_17317 (by decide +kernel)
end BoxTrial.VAt_c105
