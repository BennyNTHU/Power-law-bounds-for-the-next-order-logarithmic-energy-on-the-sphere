import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4123
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4124
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4131
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4132
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4134
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4135
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4139
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4140
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4144
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4145
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4147
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4148
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4151
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4152
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4154
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4155
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4158
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4160
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4161
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4165
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4166
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4168
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4169
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4172
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4173
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4175
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4176
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4195
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4199
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4200
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4202
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4204
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4205
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4220
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4228
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4230
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4231
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4233
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4235
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4260
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4261
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4263
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4264
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4267
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4268
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4270
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4271
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4275
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4277
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4278
namespace BoxTrial.VAt_c029
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox4123.whole_ok BoxTrial.VBox4123.node_checks BoxTrial.VBox4123.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4123
/-- archive line 4123: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4123 : BoxMarginAt BoxTrial.VBox4123.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4123.whole_ok BoxTrial.VBox4123.node_checks (by decide +kernel)
theorem marginK_4123 : BoxMarginAt BoxTrial.VBox4123.target (floorOfK 4000 4123 BoxTrial.VBox4123.target) :=
  boxMarginAt_mono marginAt_4123 (by decide +kernel)
open private BoxTrial.VBox4124.whole_ok BoxTrial.VBox4124.node_checks BoxTrial.VBox4124.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4124
/-- archive line 4124: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4124 : BoxMarginAt BoxTrial.VBox4124.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4124.whole_ok BoxTrial.VBox4124.node_checks (by decide +kernel)
theorem marginK_4124 : BoxMarginAt BoxTrial.VBox4124.target (floorOfK 4000 4124 BoxTrial.VBox4124.target) :=
  boxMarginAt_mono marginAt_4124 (by decide +kernel)
open private BoxTrial.VBox4131.whole_ok BoxTrial.VBox4131.node_checks BoxTrial.VBox4131.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4131
/-- archive line 4131: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4131 : BoxMarginAt BoxTrial.VBox4131.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4131.whole_ok BoxTrial.VBox4131.node_checks (by decide +kernel)
theorem marginK_4131 : BoxMarginAt BoxTrial.VBox4131.target (floorOfK 4000 4131 BoxTrial.VBox4131.target) :=
  boxMarginAt_mono marginAt_4131 (by decide +kernel)
open private BoxTrial.VBox4132.whole_ok BoxTrial.VBox4132.node_checks BoxTrial.VBox4132.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4132
/-- archive line 4132: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4132 : BoxMarginAt BoxTrial.VBox4132.target (57/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4132.whole_ok BoxTrial.VBox4132.node_checks (by decide +kernel)
theorem marginK_4132 : BoxMarginAt BoxTrial.VBox4132.target (floorOfK 4000 4132 BoxTrial.VBox4132.target) :=
  boxMarginAt_mono marginAt_4132 (by decide +kernel)
open private BoxTrial.VBox4134.whole_ok BoxTrial.VBox4134.node_checks BoxTrial.VBox4134.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4134
/-- archive line 4134: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4134 : BoxMarginAt BoxTrial.VBox4134.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4134.whole_ok BoxTrial.VBox4134.node_checks (by decide +kernel)
theorem marginK_4134 : BoxMarginAt BoxTrial.VBox4134.target (floorOfK 4000 4134 BoxTrial.VBox4134.target) :=
  boxMarginAt_mono marginAt_4134 (by decide +kernel)
open private BoxTrial.VBox4135.whole_ok BoxTrial.VBox4135.node_checks BoxTrial.VBox4135.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4135
/-- archive line 4135: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4135 : BoxMarginAt BoxTrial.VBox4135.target (1/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4135.whole_ok BoxTrial.VBox4135.node_checks (by decide +kernel)
theorem marginK_4135 : BoxMarginAt BoxTrial.VBox4135.target (floorOfK 4000 4135 BoxTrial.VBox4135.target) :=
  boxMarginAt_mono marginAt_4135 (by decide +kernel)
open private BoxTrial.VBox4139.whole_ok BoxTrial.VBox4139.node_checks BoxTrial.VBox4139.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4139
/-- archive line 4139: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4139 : BoxMarginAt BoxTrial.VBox4139.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4139.whole_ok BoxTrial.VBox4139.node_checks (by decide +kernel)
theorem marginK_4139 : BoxMarginAt BoxTrial.VBox4139.target (floorOfK 4000 4139 BoxTrial.VBox4139.target) :=
  boxMarginAt_mono marginAt_4139 (by decide +kernel)
open private BoxTrial.VBox4140.whole_ok BoxTrial.VBox4140.node_checks BoxTrial.VBox4140.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4140
/-- archive line 4140: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4140 : BoxMarginAt BoxTrial.VBox4140.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4140.whole_ok BoxTrial.VBox4140.node_checks (by decide +kernel)
theorem marginK_4140 : BoxMarginAt BoxTrial.VBox4140.target (floorOfK 4000 4140 BoxTrial.VBox4140.target) :=
  boxMarginAt_mono marginAt_4140 (by decide +kernel)
open private BoxTrial.VBox4144.whole_ok BoxTrial.VBox4144.node_checks BoxTrial.VBox4144.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4144
/-- archive line 4144: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4144 : BoxMarginAt BoxTrial.VBox4144.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4144.whole_ok BoxTrial.VBox4144.node_checks (by decide +kernel)
theorem marginK_4144 : BoxMarginAt BoxTrial.VBox4144.target (floorOfK 4000 4144 BoxTrial.VBox4144.target) :=
  boxMarginAt_mono marginAt_4144 (by decide +kernel)
open private BoxTrial.VBox4145.whole_ok BoxTrial.VBox4145.node_checks BoxTrial.VBox4145.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4145
/-- archive line 4145: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4145 : BoxMarginAt BoxTrial.VBox4145.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4145.whole_ok BoxTrial.VBox4145.node_checks (by decide +kernel)
theorem marginK_4145 : BoxMarginAt BoxTrial.VBox4145.target (floorOfK 4000 4145 BoxTrial.VBox4145.target) :=
  boxMarginAt_mono marginAt_4145 (by decide +kernel)
open private BoxTrial.VBox4147.whole_ok BoxTrial.VBox4147.node_checks BoxTrial.VBox4147.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4147
/-- archive line 4147: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4147 : BoxMarginAt BoxTrial.VBox4147.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4147.whole_ok BoxTrial.VBox4147.node_checks (by decide +kernel)
theorem marginK_4147 : BoxMarginAt BoxTrial.VBox4147.target (floorOfK 4000 4147 BoxTrial.VBox4147.target) :=
  boxMarginAt_mono marginAt_4147 (by decide +kernel)
open private BoxTrial.VBox4148.whole_ok BoxTrial.VBox4148.node_checks BoxTrial.VBox4148.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4148
/-- archive line 4148: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4148 : BoxMarginAt BoxTrial.VBox4148.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4148.whole_ok BoxTrial.VBox4148.node_checks (by decide +kernel)
theorem marginK_4148 : BoxMarginAt BoxTrial.VBox4148.target (floorOfK 4000 4148 BoxTrial.VBox4148.target) :=
  boxMarginAt_mono marginAt_4148 (by decide +kernel)
open private BoxTrial.VBox4151.whole_ok BoxTrial.VBox4151.node_checks BoxTrial.VBox4151.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4151
/-- archive line 4151: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4151 : BoxMarginAt BoxTrial.VBox4151.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4151.whole_ok BoxTrial.VBox4151.node_checks (by decide +kernel)
theorem marginK_4151 : BoxMarginAt BoxTrial.VBox4151.target (floorOfK 4000 4151 BoxTrial.VBox4151.target) :=
  boxMarginAt_mono marginAt_4151 (by decide +kernel)
open private BoxTrial.VBox4152.whole_ok BoxTrial.VBox4152.node_checks BoxTrial.VBox4152.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4152
/-- archive line 4152: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4152 : BoxMarginAt BoxTrial.VBox4152.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4152.whole_ok BoxTrial.VBox4152.node_checks (by decide +kernel)
theorem marginK_4152 : BoxMarginAt BoxTrial.VBox4152.target (floorOfK 4000 4152 BoxTrial.VBox4152.target) :=
  boxMarginAt_mono marginAt_4152 (by decide +kernel)
open private BoxTrial.VBox4154.whole_ok BoxTrial.VBox4154.node_checks BoxTrial.VBox4154.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4154
/-- archive line 4154: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4154 : BoxMarginAt BoxTrial.VBox4154.target (33/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4154.whole_ok BoxTrial.VBox4154.node_checks (by decide +kernel)
theorem marginK_4154 : BoxMarginAt BoxTrial.VBox4154.target (floorOfK 4000 4154 BoxTrial.VBox4154.target) :=
  boxMarginAt_mono marginAt_4154 (by decide +kernel)
open private BoxTrial.VBox4155.whole_ok BoxTrial.VBox4155.node_checks BoxTrial.VBox4155.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4155
/-- archive line 4155: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4155 : BoxMarginAt BoxTrial.VBox4155.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4155.whole_ok BoxTrial.VBox4155.node_checks (by decide +kernel)
theorem marginK_4155 : BoxMarginAt BoxTrial.VBox4155.target (floorOfK 4000 4155 BoxTrial.VBox4155.target) :=
  boxMarginAt_mono marginAt_4155 (by decide +kernel)
open private BoxTrial.VBox4158.whole_ok BoxTrial.VBox4158.node_checks BoxTrial.VBox4158.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4158
/-- archive line 4158: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4158 : BoxMarginAt BoxTrial.VBox4158.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4158.whole_ok BoxTrial.VBox4158.node_checks (by decide +kernel)
theorem marginK_4158 : BoxMarginAt BoxTrial.VBox4158.target (floorOfK 4000 4158 BoxTrial.VBox4158.target) :=
  boxMarginAt_mono marginAt_4158 (by decide +kernel)
open private BoxTrial.VBox4160.whole_ok BoxTrial.VBox4160.node_checks BoxTrial.VBox4160.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4160
/-- archive line 4160: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4160 : BoxMarginAt BoxTrial.VBox4160.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4160.whole_ok BoxTrial.VBox4160.node_checks (by decide +kernel)
theorem marginK_4160 : BoxMarginAt BoxTrial.VBox4160.target (floorOfK 4000 4160 BoxTrial.VBox4160.target) :=
  boxMarginAt_mono marginAt_4160 (by decide +kernel)
open private BoxTrial.VBox4161.whole_ok BoxTrial.VBox4161.node_checks BoxTrial.VBox4161.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4161
/-- archive line 4161: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4161 : BoxMarginAt BoxTrial.VBox4161.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4161.whole_ok BoxTrial.VBox4161.node_checks (by decide +kernel)
theorem marginK_4161 : BoxMarginAt BoxTrial.VBox4161.target (floorOfK 4000 4161 BoxTrial.VBox4161.target) :=
  boxMarginAt_mono marginAt_4161 (by decide +kernel)
open private BoxTrial.VBox4165.whole_ok BoxTrial.VBox4165.node_checks BoxTrial.VBox4165.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4165
/-- archive line 4165: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4165 : BoxMarginAt BoxTrial.VBox4165.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4165.whole_ok BoxTrial.VBox4165.node_checks (by decide +kernel)
theorem marginK_4165 : BoxMarginAt BoxTrial.VBox4165.target (floorOfK 4000 4165 BoxTrial.VBox4165.target) :=
  boxMarginAt_mono marginAt_4165 (by decide +kernel)
open private BoxTrial.VBox4166.whole_ok BoxTrial.VBox4166.node_checks BoxTrial.VBox4166.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4166
/-- archive line 4166: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4166 : BoxMarginAt BoxTrial.VBox4166.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4166.whole_ok BoxTrial.VBox4166.node_checks (by decide +kernel)
theorem marginK_4166 : BoxMarginAt BoxTrial.VBox4166.target (floorOfK 4000 4166 BoxTrial.VBox4166.target) :=
  boxMarginAt_mono marginAt_4166 (by decide +kernel)
open private BoxTrial.VBox4168.whole_ok BoxTrial.VBox4168.node_checks BoxTrial.VBox4168.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4168
/-- archive line 4168: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4168 : BoxMarginAt BoxTrial.VBox4168.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4168.whole_ok BoxTrial.VBox4168.node_checks (by decide +kernel)
theorem marginK_4168 : BoxMarginAt BoxTrial.VBox4168.target (floorOfK 4000 4168 BoxTrial.VBox4168.target) :=
  boxMarginAt_mono marginAt_4168 (by decide +kernel)
open private BoxTrial.VBox4169.whole_ok BoxTrial.VBox4169.node_checks BoxTrial.VBox4169.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4169
/-- archive line 4169: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4169 : BoxMarginAt BoxTrial.VBox4169.target (43/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4169.whole_ok BoxTrial.VBox4169.node_checks (by decide +kernel)
theorem marginK_4169 : BoxMarginAt BoxTrial.VBox4169.target (floorOfK 4000 4169 BoxTrial.VBox4169.target) :=
  boxMarginAt_mono marginAt_4169 (by decide +kernel)
open private BoxTrial.VBox4172.whole_ok BoxTrial.VBox4172.node_checks BoxTrial.VBox4172.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4172
/-- archive line 4172: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4172 : BoxMarginAt BoxTrial.VBox4172.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4172.whole_ok BoxTrial.VBox4172.node_checks (by decide +kernel)
theorem marginK_4172 : BoxMarginAt BoxTrial.VBox4172.target (floorOfK 4000 4172 BoxTrial.VBox4172.target) :=
  boxMarginAt_mono marginAt_4172 (by decide +kernel)
open private BoxTrial.VBox4173.whole_ok BoxTrial.VBox4173.node_checks BoxTrial.VBox4173.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4173
/-- archive line 4173: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4173 : BoxMarginAt BoxTrial.VBox4173.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4173.whole_ok BoxTrial.VBox4173.node_checks (by decide +kernel)
theorem marginK_4173 : BoxMarginAt BoxTrial.VBox4173.target (floorOfK 4000 4173 BoxTrial.VBox4173.target) :=
  boxMarginAt_mono marginAt_4173 (by decide +kernel)
open private BoxTrial.VBox4175.whole_ok BoxTrial.VBox4175.node_checks BoxTrial.VBox4175.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4175
/-- archive line 4175: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4175 : BoxMarginAt BoxTrial.VBox4175.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4175.whole_ok BoxTrial.VBox4175.node_checks (by decide +kernel)
theorem marginK_4175 : BoxMarginAt BoxTrial.VBox4175.target (floorOfK 4000 4175 BoxTrial.VBox4175.target) :=
  boxMarginAt_mono marginAt_4175 (by decide +kernel)
open private BoxTrial.VBox4176.whole_ok BoxTrial.VBox4176.node_checks BoxTrial.VBox4176.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4176
/-- archive line 4176: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4176 : BoxMarginAt BoxTrial.VBox4176.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4176.whole_ok BoxTrial.VBox4176.node_checks (by decide +kernel)
theorem marginK_4176 : BoxMarginAt BoxTrial.VBox4176.target (floorOfK 4000 4176 BoxTrial.VBox4176.target) :=
  boxMarginAt_mono marginAt_4176 (by decide +kernel)
open private BoxTrial.VBox4195.whole_ok BoxTrial.VBox4195.node_checks BoxTrial.VBox4195.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4195
/-- archive line 4195: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4195 : BoxMarginAt BoxTrial.VBox4195.target (39/10000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4195.whole_ok BoxTrial.VBox4195.node_checks (by decide +kernel)
theorem marginK_4195 : BoxMarginAt BoxTrial.VBox4195.target (floorOfK 4000 4195 BoxTrial.VBox4195.target) :=
  boxMarginAt_mono marginAt_4195 (by decide +kernel)
open private BoxTrial.VBox4199.whole_ok BoxTrial.VBox4199.node_checks BoxTrial.VBox4199.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4199
/-- archive line 4199: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4199 : BoxMarginAt BoxTrial.VBox4199.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4199.whole_ok BoxTrial.VBox4199.node_checks (by decide +kernel)
theorem marginK_4199 : BoxMarginAt BoxTrial.VBox4199.target (floorOfK 4000 4199 BoxTrial.VBox4199.target) :=
  boxMarginAt_mono marginAt_4199 (by decide +kernel)
open private BoxTrial.VBox4200.whole_ok BoxTrial.VBox4200.node_checks BoxTrial.VBox4200.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4200
/-- archive line 4200: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4200 : BoxMarginAt BoxTrial.VBox4200.target (1/15625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4200.whole_ok BoxTrial.VBox4200.node_checks (by decide +kernel)
theorem marginK_4200 : BoxMarginAt BoxTrial.VBox4200.target (floorOfK 4000 4200 BoxTrial.VBox4200.target) :=
  boxMarginAt_mono marginAt_4200 (by decide +kernel)
open private BoxTrial.VBox4202.whole_ok BoxTrial.VBox4202.node_checks BoxTrial.VBox4202.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4202
/-- archive line 4202: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4202 : BoxMarginAt BoxTrial.VBox4202.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4202.whole_ok BoxTrial.VBox4202.node_checks (by decide +kernel)
theorem marginK_4202 : BoxMarginAt BoxTrial.VBox4202.target (floorOfK 4000 4202 BoxTrial.VBox4202.target) :=
  boxMarginAt_mono marginAt_4202 (by decide +kernel)
open private BoxTrial.VBox4204.whole_ok BoxTrial.VBox4204.node_checks BoxTrial.VBox4204.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4204
/-- archive line 4204: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4204 : BoxMarginAt BoxTrial.VBox4204.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4204.whole_ok BoxTrial.VBox4204.node_checks (by decide +kernel)
theorem marginK_4204 : BoxMarginAt BoxTrial.VBox4204.target (floorOfK 4000 4204 BoxTrial.VBox4204.target) :=
  boxMarginAt_mono marginAt_4204 (by decide +kernel)
open private BoxTrial.VBox4205.whole_ok BoxTrial.VBox4205.node_checks BoxTrial.VBox4205.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4205
/-- archive line 4205: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4205 : BoxMarginAt BoxTrial.VBox4205.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4205.whole_ok BoxTrial.VBox4205.node_checks (by decide +kernel)
theorem marginK_4205 : BoxMarginAt BoxTrial.VBox4205.target (floorOfK 4000 4205 BoxTrial.VBox4205.target) :=
  boxMarginAt_mono marginAt_4205 (by decide +kernel)
open private BoxTrial.VBox4220.whole_ok BoxTrial.VBox4220.node_checks BoxTrial.VBox4220.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4220
/-- archive line 4220: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4220 : BoxMarginAt BoxTrial.VBox4220.target (33/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4220.whole_ok BoxTrial.VBox4220.node_checks (by decide +kernel)
theorem marginK_4220 : BoxMarginAt BoxTrial.VBox4220.target (floorOfK 4000 4220 BoxTrial.VBox4220.target) :=
  boxMarginAt_mono marginAt_4220 (by decide +kernel)
open private BoxTrial.VBox4228.whole_ok BoxTrial.VBox4228.node_checks BoxTrial.VBox4228.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4228
/-- archive line 4228: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4228 : BoxMarginAt BoxTrial.VBox4228.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4228.whole_ok BoxTrial.VBox4228.node_checks (by decide +kernel)
theorem marginK_4228 : BoxMarginAt BoxTrial.VBox4228.target (floorOfK 4000 4228 BoxTrial.VBox4228.target) :=
  boxMarginAt_mono marginAt_4228 (by decide +kernel)
open private BoxTrial.VBox4230.whole_ok BoxTrial.VBox4230.node_checks BoxTrial.VBox4230.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4230
/-- archive line 4230: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4230 : BoxMarginAt BoxTrial.VBox4230.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4230.whole_ok BoxTrial.VBox4230.node_checks (by decide +kernel)
theorem marginK_4230 : BoxMarginAt BoxTrial.VBox4230.target (floorOfK 4000 4230 BoxTrial.VBox4230.target) :=
  boxMarginAt_mono marginAt_4230 (by decide +kernel)
open private BoxTrial.VBox4231.whole_ok BoxTrial.VBox4231.node_checks BoxTrial.VBox4231.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4231
/-- archive line 4231: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4231 : BoxMarginAt BoxTrial.VBox4231.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4231.whole_ok BoxTrial.VBox4231.node_checks (by decide +kernel)
theorem marginK_4231 : BoxMarginAt BoxTrial.VBox4231.target (floorOfK 4000 4231 BoxTrial.VBox4231.target) :=
  boxMarginAt_mono marginAt_4231 (by decide +kernel)
open private BoxTrial.VBox4233.whole_ok BoxTrial.VBox4233.node_checks BoxTrial.VBox4233.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4233
/-- archive line 4233: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4233 : BoxMarginAt BoxTrial.VBox4233.target (83/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4233.whole_ok BoxTrial.VBox4233.node_checks (by decide +kernel)
theorem marginK_4233 : BoxMarginAt BoxTrial.VBox4233.target (floorOfK 4000 4233 BoxTrial.VBox4233.target) :=
  boxMarginAt_mono marginAt_4233 (by decide +kernel)
open private BoxTrial.VBox4235.whole_ok BoxTrial.VBox4235.node_checks BoxTrial.VBox4235.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4235
/-- archive line 4235: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4235 : BoxMarginAt BoxTrial.VBox4235.target (81/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4235.whole_ok BoxTrial.VBox4235.node_checks (by decide +kernel)
theorem marginK_4235 : BoxMarginAt BoxTrial.VBox4235.target (floorOfK 4000 4235 BoxTrial.VBox4235.target) :=
  boxMarginAt_mono marginAt_4235 (by decide +kernel)
open private BoxTrial.VBox4260.whole_ok BoxTrial.VBox4260.node_checks BoxTrial.VBox4260.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4260
/-- archive line 4260: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4260 : BoxMarginAt BoxTrial.VBox4260.target (63/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4260.whole_ok BoxTrial.VBox4260.node_checks (by decide +kernel)
theorem marginK_4260 : BoxMarginAt BoxTrial.VBox4260.target (floorOfK 4000 4260 BoxTrial.VBox4260.target) :=
  boxMarginAt_mono marginAt_4260 (by decide +kernel)
open private BoxTrial.VBox4261.whole_ok BoxTrial.VBox4261.node_checks BoxTrial.VBox4261.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4261
/-- archive line 4261: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4261 : BoxMarginAt BoxTrial.VBox4261.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4261.whole_ok BoxTrial.VBox4261.node_checks (by decide +kernel)
theorem marginK_4261 : BoxMarginAt BoxTrial.VBox4261.target (floorOfK 4000 4261 BoxTrial.VBox4261.target) :=
  boxMarginAt_mono marginAt_4261 (by decide +kernel)
open private BoxTrial.VBox4263.whole_ok BoxTrial.VBox4263.node_checks BoxTrial.VBox4263.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4263
/-- archive line 4263: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4263 : BoxMarginAt BoxTrial.VBox4263.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4263.whole_ok BoxTrial.VBox4263.node_checks (by decide +kernel)
theorem marginK_4263 : BoxMarginAt BoxTrial.VBox4263.target (floorOfK 4000 4263 BoxTrial.VBox4263.target) :=
  boxMarginAt_mono marginAt_4263 (by decide +kernel)
open private BoxTrial.VBox4264.whole_ok BoxTrial.VBox4264.node_checks BoxTrial.VBox4264.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4264
/-- archive line 4264: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4264 : BoxMarginAt BoxTrial.VBox4264.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4264.whole_ok BoxTrial.VBox4264.node_checks (by decide +kernel)
theorem marginK_4264 : BoxMarginAt BoxTrial.VBox4264.target (floorOfK 4000 4264 BoxTrial.VBox4264.target) :=
  boxMarginAt_mono marginAt_4264 (by decide +kernel)
open private BoxTrial.VBox4267.whole_ok BoxTrial.VBox4267.node_checks BoxTrial.VBox4267.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4267
/-- archive line 4267: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4267 : BoxMarginAt BoxTrial.VBox4267.target (73/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4267.whole_ok BoxTrial.VBox4267.node_checks (by decide +kernel)
theorem marginK_4267 : BoxMarginAt BoxTrial.VBox4267.target (floorOfK 4000 4267 BoxTrial.VBox4267.target) :=
  boxMarginAt_mono marginAt_4267 (by decide +kernel)
open private BoxTrial.VBox4268.whole_ok BoxTrial.VBox4268.node_checks BoxTrial.VBox4268.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4268
/-- archive line 4268: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4268 : BoxMarginAt BoxTrial.VBox4268.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4268.whole_ok BoxTrial.VBox4268.node_checks (by decide +kernel)
theorem marginK_4268 : BoxMarginAt BoxTrial.VBox4268.target (floorOfK 4000 4268 BoxTrial.VBox4268.target) :=
  boxMarginAt_mono marginAt_4268 (by decide +kernel)
open private BoxTrial.VBox4270.whole_ok BoxTrial.VBox4270.node_checks BoxTrial.VBox4270.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4270
/-- archive line 4270: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4270 : BoxMarginAt BoxTrial.VBox4270.target (63/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4270.whole_ok BoxTrial.VBox4270.node_checks (by decide +kernel)
theorem marginK_4270 : BoxMarginAt BoxTrial.VBox4270.target (floorOfK 4000 4270 BoxTrial.VBox4270.target) :=
  boxMarginAt_mono marginAt_4270 (by decide +kernel)
open private BoxTrial.VBox4271.whole_ok BoxTrial.VBox4271.node_checks BoxTrial.VBox4271.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4271
/-- archive line 4271: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4271 : BoxMarginAt BoxTrial.VBox4271.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4271.whole_ok BoxTrial.VBox4271.node_checks (by decide +kernel)
theorem marginK_4271 : BoxMarginAt BoxTrial.VBox4271.target (floorOfK 4000 4271 BoxTrial.VBox4271.target) :=
  boxMarginAt_mono marginAt_4271 (by decide +kernel)
open private BoxTrial.VBox4275.whole_ok BoxTrial.VBox4275.node_checks BoxTrial.VBox4275.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4275
/-- archive line 4275: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4275 : BoxMarginAt BoxTrial.VBox4275.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4275.whole_ok BoxTrial.VBox4275.node_checks (by decide +kernel)
theorem marginK_4275 : BoxMarginAt BoxTrial.VBox4275.target (floorOfK 4000 4275 BoxTrial.VBox4275.target) :=
  boxMarginAt_mono marginAt_4275 (by decide +kernel)
open private BoxTrial.VBox4277.whole_ok BoxTrial.VBox4277.node_checks BoxTrial.VBox4277.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4277
/-- archive line 4277: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4277 : BoxMarginAt BoxTrial.VBox4277.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox4277.whole_ok BoxTrial.VBox4277.node_checks (by decide +kernel)
theorem marginK_4277 : BoxMarginAt BoxTrial.VBox4277.target (floorOfK 4000 4277 BoxTrial.VBox4277.target) :=
  boxMarginAt_mono marginAt_4277 (by decide +kernel)
open private BoxTrial.VBox4278.whole_ok BoxTrial.VBox4278.node_checks BoxTrial.VBox4278.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4278
/-- archive line 4278: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4278 : BoxMarginAt BoxTrial.VBox4278.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4278.whole_ok BoxTrial.VBox4278.node_checks (by decide +kernel)
theorem marginK_4278 : BoxMarginAt BoxTrial.VBox4278.target (floorOfK 4000 4278 BoxTrial.VBox4278.target) :=
  boxMarginAt_mono marginAt_4278 (by decide +kernel)
end BoxTrial.VAt_c029
