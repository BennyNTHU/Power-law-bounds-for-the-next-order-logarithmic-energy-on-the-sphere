import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8992
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8993
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8995
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8999
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9006
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9007
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9009
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9013
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9021
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9022
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9024
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9025
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9029
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9037
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9051
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9053
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9054
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9056
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9058
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9059
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9063
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9064
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9066
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9067
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9070
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9071
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9073
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9074
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9079
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9080
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9082
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9083
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9086
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9087
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9089
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9091
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9092
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9096
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9097
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9100
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9101
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9105
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9107
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9108
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9112
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9115
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9123
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9124
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9126
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9127
namespace BoxTrial.VAt_c065
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox8992.whole_ok BoxTrial.VBox8992.node_checks BoxTrial.VBox8992.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8992
/-- archive line 8992: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8992 : BoxMarginAt BoxTrial.VBox8992.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8992.whole_ok BoxTrial.VBox8992.node_checks (by decide +kernel)
theorem marginK_8992 : BoxMarginAt BoxTrial.VBox8992.target (floorOfK 4000 8992 BoxTrial.VBox8992.target) :=
  boxMarginAt_mono marginAt_8992 (by decide +kernel)
open private BoxTrial.VBox8993.whole_ok BoxTrial.VBox8993.node_checks BoxTrial.VBox8993.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8993
/-- archive line 8993: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8993 : BoxMarginAt BoxTrial.VBox8993.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8993.whole_ok BoxTrial.VBox8993.node_checks (by decide +kernel)
theorem marginK_8993 : BoxMarginAt BoxTrial.VBox8993.target (floorOfK 4000 8993 BoxTrial.VBox8993.target) :=
  boxMarginAt_mono marginAt_8993 (by decide +kernel)
open private BoxTrial.VBox8995.whole_ok BoxTrial.VBox8995.node_checks BoxTrial.VBox8995.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8995
/-- archive line 8995: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8995 : BoxMarginAt BoxTrial.VBox8995.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8995.whole_ok BoxTrial.VBox8995.node_checks (by decide +kernel)
theorem marginK_8995 : BoxMarginAt BoxTrial.VBox8995.target (floorOfK 4000 8995 BoxTrial.VBox8995.target) :=
  boxMarginAt_mono marginAt_8995 (by decide +kernel)
open private BoxTrial.VBox8999.whole_ok BoxTrial.VBox8999.node_checks BoxTrial.VBox8999.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8999
/-- archive line 8999: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8999 : BoxMarginAt BoxTrial.VBox8999.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8999.whole_ok BoxTrial.VBox8999.node_checks (by decide +kernel)
theorem marginK_8999 : BoxMarginAt BoxTrial.VBox8999.target (floorOfK 4000 8999 BoxTrial.VBox8999.target) :=
  boxMarginAt_mono marginAt_8999 (by decide +kernel)
open private BoxTrial.VBox9006.whole_ok BoxTrial.VBox9006.node_checks BoxTrial.VBox9006.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9006
/-- archive line 9006: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9006 : BoxMarginAt BoxTrial.VBox9006.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9006.whole_ok BoxTrial.VBox9006.node_checks (by decide +kernel)
theorem marginK_9006 : BoxMarginAt BoxTrial.VBox9006.target (floorOfK 4000 9006 BoxTrial.VBox9006.target) :=
  boxMarginAt_mono marginAt_9006 (by decide +kernel)
open private BoxTrial.VBox9007.whole_ok BoxTrial.VBox9007.node_checks BoxTrial.VBox9007.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9007
/-- archive line 9007: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9007 : BoxMarginAt BoxTrial.VBox9007.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9007.whole_ok BoxTrial.VBox9007.node_checks (by decide +kernel)
theorem marginK_9007 : BoxMarginAt BoxTrial.VBox9007.target (floorOfK 4000 9007 BoxTrial.VBox9007.target) :=
  boxMarginAt_mono marginAt_9007 (by decide +kernel)
open private BoxTrial.VBox9009.whole_ok BoxTrial.VBox9009.node_checks BoxTrial.VBox9009.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9009
/-- archive line 9009: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9009 : BoxMarginAt BoxTrial.VBox9009.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9009.whole_ok BoxTrial.VBox9009.node_checks (by decide +kernel)
theorem marginK_9009 : BoxMarginAt BoxTrial.VBox9009.target (floorOfK 4000 9009 BoxTrial.VBox9009.target) :=
  boxMarginAt_mono marginAt_9009 (by decide +kernel)
open private BoxTrial.VBox9013.whole_ok BoxTrial.VBox9013.node_checks BoxTrial.VBox9013.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9013
/-- archive line 9013: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9013 : BoxMarginAt BoxTrial.VBox9013.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9013.whole_ok BoxTrial.VBox9013.node_checks (by decide +kernel)
theorem marginK_9013 : BoxMarginAt BoxTrial.VBox9013.target (floorOfK 4000 9013 BoxTrial.VBox9013.target) :=
  boxMarginAt_mono marginAt_9013 (by decide +kernel)
open private BoxTrial.VBox9021.whole_ok BoxTrial.VBox9021.node_checks BoxTrial.VBox9021.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9021
/-- archive line 9021: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9021 : BoxMarginAt BoxTrial.VBox9021.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9021.whole_ok BoxTrial.VBox9021.node_checks (by decide +kernel)
theorem marginK_9021 : BoxMarginAt BoxTrial.VBox9021.target (floorOfK 4000 9021 BoxTrial.VBox9021.target) :=
  boxMarginAt_mono marginAt_9021 (by decide +kernel)
open private BoxTrial.VBox9022.whole_ok BoxTrial.VBox9022.node_checks BoxTrial.VBox9022.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9022
/-- archive line 9022: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9022 : BoxMarginAt BoxTrial.VBox9022.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9022.whole_ok BoxTrial.VBox9022.node_checks (by decide +kernel)
theorem marginK_9022 : BoxMarginAt BoxTrial.VBox9022.target (floorOfK 4000 9022 BoxTrial.VBox9022.target) :=
  boxMarginAt_mono marginAt_9022 (by decide +kernel)
open private BoxTrial.VBox9024.whole_ok BoxTrial.VBox9024.node_checks BoxTrial.VBox9024.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9024
/-- archive line 9024: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9024 : BoxMarginAt BoxTrial.VBox9024.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox9024.whole_ok BoxTrial.VBox9024.node_checks (by decide +kernel)
theorem marginK_9024 : BoxMarginAt BoxTrial.VBox9024.target (floorOfK 4000 9024 BoxTrial.VBox9024.target) :=
  boxMarginAt_mono marginAt_9024 (by decide +kernel)
open private BoxTrial.VBox9025.whole_ok BoxTrial.VBox9025.node_checks BoxTrial.VBox9025.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9025
/-- archive line 9025: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9025 : BoxMarginAt BoxTrial.VBox9025.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9025.whole_ok BoxTrial.VBox9025.node_checks (by decide +kernel)
theorem marginK_9025 : BoxMarginAt BoxTrial.VBox9025.target (floorOfK 4000 9025 BoxTrial.VBox9025.target) :=
  boxMarginAt_mono marginAt_9025 (by decide +kernel)
open private BoxTrial.VBox9029.whole_ok BoxTrial.VBox9029.node_checks BoxTrial.VBox9029.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9029
/-- archive line 9029: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9029 : BoxMarginAt BoxTrial.VBox9029.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9029.whole_ok BoxTrial.VBox9029.node_checks (by decide +kernel)
theorem marginK_9029 : BoxMarginAt BoxTrial.VBox9029.target (floorOfK 4000 9029 BoxTrial.VBox9029.target) :=
  boxMarginAt_mono marginAt_9029 (by decide +kernel)
open private BoxTrial.VBox9037.whole_ok BoxTrial.VBox9037.node_checks BoxTrial.VBox9037.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9037
/-- archive line 9037: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9037 : BoxMarginAt BoxTrial.VBox9037.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9037.whole_ok BoxTrial.VBox9037.node_checks (by decide +kernel)
theorem marginK_9037 : BoxMarginAt BoxTrial.VBox9037.target (floorOfK 4000 9037 BoxTrial.VBox9037.target) :=
  boxMarginAt_mono marginAt_9037 (by decide +kernel)
open private BoxTrial.VBox9051.whole_ok BoxTrial.VBox9051.node_checks BoxTrial.VBox9051.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9051
/-- archive line 9051: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9051 : BoxMarginAt BoxTrial.VBox9051.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9051.whole_ok BoxTrial.VBox9051.node_checks (by decide +kernel)
theorem marginK_9051 : BoxMarginAt BoxTrial.VBox9051.target (floorOfK 4000 9051 BoxTrial.VBox9051.target) :=
  boxMarginAt_mono marginAt_9051 (by decide +kernel)
open private BoxTrial.VBox9053.whole_ok BoxTrial.VBox9053.node_checks BoxTrial.VBox9053.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9053
/-- archive line 9053: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9053 : BoxMarginAt BoxTrial.VBox9053.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9053.whole_ok BoxTrial.VBox9053.node_checks (by decide +kernel)
theorem marginK_9053 : BoxMarginAt BoxTrial.VBox9053.target (floorOfK 4000 9053 BoxTrial.VBox9053.target) :=
  boxMarginAt_mono marginAt_9053 (by decide +kernel)
open private BoxTrial.VBox9054.whole_ok BoxTrial.VBox9054.node_checks BoxTrial.VBox9054.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9054
/-- archive line 9054: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9054 : BoxMarginAt BoxTrial.VBox9054.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9054.whole_ok BoxTrial.VBox9054.node_checks (by decide +kernel)
theorem marginK_9054 : BoxMarginAt BoxTrial.VBox9054.target (floorOfK 4000 9054 BoxTrial.VBox9054.target) :=
  boxMarginAt_mono marginAt_9054 (by decide +kernel)
open private BoxTrial.VBox9056.whole_ok BoxTrial.VBox9056.node_checks BoxTrial.VBox9056.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9056
/-- archive line 9056: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9056 : BoxMarginAt BoxTrial.VBox9056.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9056.whole_ok BoxTrial.VBox9056.node_checks (by decide +kernel)
theorem marginK_9056 : BoxMarginAt BoxTrial.VBox9056.target (floorOfK 4000 9056 BoxTrial.VBox9056.target) :=
  boxMarginAt_mono marginAt_9056 (by decide +kernel)
open private BoxTrial.VBox9058.whole_ok BoxTrial.VBox9058.node_checks BoxTrial.VBox9058.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9058
/-- archive line 9058: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9058 : BoxMarginAt BoxTrial.VBox9058.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9058.whole_ok BoxTrial.VBox9058.node_checks (by decide +kernel)
theorem marginK_9058 : BoxMarginAt BoxTrial.VBox9058.target (floorOfK 4000 9058 BoxTrial.VBox9058.target) :=
  boxMarginAt_mono marginAt_9058 (by decide +kernel)
open private BoxTrial.VBox9059.whole_ok BoxTrial.VBox9059.node_checks BoxTrial.VBox9059.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9059
/-- archive line 9059: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9059 : BoxMarginAt BoxTrial.VBox9059.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9059.whole_ok BoxTrial.VBox9059.node_checks (by decide +kernel)
theorem marginK_9059 : BoxMarginAt BoxTrial.VBox9059.target (floorOfK 4000 9059 BoxTrial.VBox9059.target) :=
  boxMarginAt_mono marginAt_9059 (by decide +kernel)
open private BoxTrial.VBox9063.whole_ok BoxTrial.VBox9063.node_checks BoxTrial.VBox9063.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9063
/-- archive line 9063: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9063 : BoxMarginAt BoxTrial.VBox9063.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9063.whole_ok BoxTrial.VBox9063.node_checks (by decide +kernel)
theorem marginK_9063 : BoxMarginAt BoxTrial.VBox9063.target (floorOfK 4000 9063 BoxTrial.VBox9063.target) :=
  boxMarginAt_mono marginAt_9063 (by decide +kernel)
open private BoxTrial.VBox9064.whole_ok BoxTrial.VBox9064.node_checks BoxTrial.VBox9064.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9064
/-- archive line 9064: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9064 : BoxMarginAt BoxTrial.VBox9064.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9064.whole_ok BoxTrial.VBox9064.node_checks (by decide +kernel)
theorem marginK_9064 : BoxMarginAt BoxTrial.VBox9064.target (floorOfK 4000 9064 BoxTrial.VBox9064.target) :=
  boxMarginAt_mono marginAt_9064 (by decide +kernel)
open private BoxTrial.VBox9066.whole_ok BoxTrial.VBox9066.node_checks BoxTrial.VBox9066.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9066
/-- archive line 9066: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9066 : BoxMarginAt BoxTrial.VBox9066.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9066.whole_ok BoxTrial.VBox9066.node_checks (by decide +kernel)
theorem marginK_9066 : BoxMarginAt BoxTrial.VBox9066.target (floorOfK 4000 9066 BoxTrial.VBox9066.target) :=
  boxMarginAt_mono marginAt_9066 (by decide +kernel)
open private BoxTrial.VBox9067.whole_ok BoxTrial.VBox9067.node_checks BoxTrial.VBox9067.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9067
/-- archive line 9067: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9067 : BoxMarginAt BoxTrial.VBox9067.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9067.whole_ok BoxTrial.VBox9067.node_checks (by decide +kernel)
theorem marginK_9067 : BoxMarginAt BoxTrial.VBox9067.target (floorOfK 4000 9067 BoxTrial.VBox9067.target) :=
  boxMarginAt_mono marginAt_9067 (by decide +kernel)
open private BoxTrial.VBox9070.whole_ok BoxTrial.VBox9070.node_checks BoxTrial.VBox9070.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9070
/-- archive line 9070: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9070 : BoxMarginAt BoxTrial.VBox9070.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox9070.whole_ok BoxTrial.VBox9070.node_checks (by decide +kernel)
theorem marginK_9070 : BoxMarginAt BoxTrial.VBox9070.target (floorOfK 4000 9070 BoxTrial.VBox9070.target) :=
  boxMarginAt_mono marginAt_9070 (by decide +kernel)
open private BoxTrial.VBox9071.whole_ok BoxTrial.VBox9071.node_checks BoxTrial.VBox9071.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9071
/-- archive line 9071: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9071 : BoxMarginAt BoxTrial.VBox9071.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox9071.whole_ok BoxTrial.VBox9071.node_checks (by decide +kernel)
theorem marginK_9071 : BoxMarginAt BoxTrial.VBox9071.target (floorOfK 4000 9071 BoxTrial.VBox9071.target) :=
  boxMarginAt_mono marginAt_9071 (by decide +kernel)
open private BoxTrial.VBox9073.whole_ok BoxTrial.VBox9073.node_checks BoxTrial.VBox9073.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9073
/-- archive line 9073: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9073 : BoxMarginAt BoxTrial.VBox9073.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9073.whole_ok BoxTrial.VBox9073.node_checks (by decide +kernel)
theorem marginK_9073 : BoxMarginAt BoxTrial.VBox9073.target (floorOfK 4000 9073 BoxTrial.VBox9073.target) :=
  boxMarginAt_mono marginAt_9073 (by decide +kernel)
open private BoxTrial.VBox9074.whole_ok BoxTrial.VBox9074.node_checks BoxTrial.VBox9074.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9074
/-- archive line 9074: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9074 : BoxMarginAt BoxTrial.VBox9074.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9074.whole_ok BoxTrial.VBox9074.node_checks (by decide +kernel)
theorem marginK_9074 : BoxMarginAt BoxTrial.VBox9074.target (floorOfK 4000 9074 BoxTrial.VBox9074.target) :=
  boxMarginAt_mono marginAt_9074 (by decide +kernel)
open private BoxTrial.VBox9079.whole_ok BoxTrial.VBox9079.node_checks BoxTrial.VBox9079.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9079
/-- archive line 9079: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9079 : BoxMarginAt BoxTrial.VBox9079.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9079.whole_ok BoxTrial.VBox9079.node_checks (by decide +kernel)
theorem marginK_9079 : BoxMarginAt BoxTrial.VBox9079.target (floorOfK 4000 9079 BoxTrial.VBox9079.target) :=
  boxMarginAt_mono marginAt_9079 (by decide +kernel)
open private BoxTrial.VBox9080.whole_ok BoxTrial.VBox9080.node_checks BoxTrial.VBox9080.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9080
/-- archive line 9080: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9080 : BoxMarginAt BoxTrial.VBox9080.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9080.whole_ok BoxTrial.VBox9080.node_checks (by decide +kernel)
theorem marginK_9080 : BoxMarginAt BoxTrial.VBox9080.target (floorOfK 4000 9080 BoxTrial.VBox9080.target) :=
  boxMarginAt_mono marginAt_9080 (by decide +kernel)
open private BoxTrial.VBox9082.whole_ok BoxTrial.VBox9082.node_checks BoxTrial.VBox9082.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9082
/-- archive line 9082: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9082 : BoxMarginAt BoxTrial.VBox9082.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9082.whole_ok BoxTrial.VBox9082.node_checks (by decide +kernel)
theorem marginK_9082 : BoxMarginAt BoxTrial.VBox9082.target (floorOfK 4000 9082 BoxTrial.VBox9082.target) :=
  boxMarginAt_mono marginAt_9082 (by decide +kernel)
open private BoxTrial.VBox9083.whole_ok BoxTrial.VBox9083.node_checks BoxTrial.VBox9083.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9083
/-- archive line 9083: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9083 : BoxMarginAt BoxTrial.VBox9083.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9083.whole_ok BoxTrial.VBox9083.node_checks (by decide +kernel)
theorem marginK_9083 : BoxMarginAt BoxTrial.VBox9083.target (floorOfK 4000 9083 BoxTrial.VBox9083.target) :=
  boxMarginAt_mono marginAt_9083 (by decide +kernel)
open private BoxTrial.VBox9086.whole_ok BoxTrial.VBox9086.node_checks BoxTrial.VBox9086.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9086
/-- archive line 9086: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9086 : BoxMarginAt BoxTrial.VBox9086.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9086.whole_ok BoxTrial.VBox9086.node_checks (by decide +kernel)
theorem marginK_9086 : BoxMarginAt BoxTrial.VBox9086.target (floorOfK 4000 9086 BoxTrial.VBox9086.target) :=
  boxMarginAt_mono marginAt_9086 (by decide +kernel)
open private BoxTrial.VBox9087.whole_ok BoxTrial.VBox9087.node_checks BoxTrial.VBox9087.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9087
/-- archive line 9087: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9087 : BoxMarginAt BoxTrial.VBox9087.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9087.whole_ok BoxTrial.VBox9087.node_checks (by decide +kernel)
theorem marginK_9087 : BoxMarginAt BoxTrial.VBox9087.target (floorOfK 4000 9087 BoxTrial.VBox9087.target) :=
  boxMarginAt_mono marginAt_9087 (by decide +kernel)
open private BoxTrial.VBox9089.whole_ok BoxTrial.VBox9089.node_checks BoxTrial.VBox9089.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9089
/-- archive line 9089: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9089 : BoxMarginAt BoxTrial.VBox9089.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9089.whole_ok BoxTrial.VBox9089.node_checks (by decide +kernel)
theorem marginK_9089 : BoxMarginAt BoxTrial.VBox9089.target (floorOfK 4000 9089 BoxTrial.VBox9089.target) :=
  boxMarginAt_mono marginAt_9089 (by decide +kernel)
open private BoxTrial.VBox9091.whole_ok BoxTrial.VBox9091.node_checks BoxTrial.VBox9091.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9091
/-- archive line 9091: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9091 : BoxMarginAt BoxTrial.VBox9091.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9091.whole_ok BoxTrial.VBox9091.node_checks (by decide +kernel)
theorem marginK_9091 : BoxMarginAt BoxTrial.VBox9091.target (floorOfK 4000 9091 BoxTrial.VBox9091.target) :=
  boxMarginAt_mono marginAt_9091 (by decide +kernel)
open private BoxTrial.VBox9092.whole_ok BoxTrial.VBox9092.node_checks BoxTrial.VBox9092.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9092
/-- archive line 9092: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9092 : BoxMarginAt BoxTrial.VBox9092.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9092.whole_ok BoxTrial.VBox9092.node_checks (by decide +kernel)
theorem marginK_9092 : BoxMarginAt BoxTrial.VBox9092.target (floorOfK 4000 9092 BoxTrial.VBox9092.target) :=
  boxMarginAt_mono marginAt_9092 (by decide +kernel)
open private BoxTrial.VBox9096.whole_ok BoxTrial.VBox9096.node_checks BoxTrial.VBox9096.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9096
/-- archive line 9096: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9096 : BoxMarginAt BoxTrial.VBox9096.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9096.whole_ok BoxTrial.VBox9096.node_checks (by decide +kernel)
theorem marginK_9096 : BoxMarginAt BoxTrial.VBox9096.target (floorOfK 4000 9096 BoxTrial.VBox9096.target) :=
  boxMarginAt_mono marginAt_9096 (by decide +kernel)
open private BoxTrial.VBox9097.whole_ok BoxTrial.VBox9097.node_checks BoxTrial.VBox9097.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9097
/-- archive line 9097: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9097 : BoxMarginAt BoxTrial.VBox9097.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9097.whole_ok BoxTrial.VBox9097.node_checks (by decide +kernel)
theorem marginK_9097 : BoxMarginAt BoxTrial.VBox9097.target (floorOfK 4000 9097 BoxTrial.VBox9097.target) :=
  boxMarginAt_mono marginAt_9097 (by decide +kernel)
open private BoxTrial.VBox9100.whole_ok BoxTrial.VBox9100.node_checks BoxTrial.VBox9100.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9100
/-- archive line 9100: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9100 : BoxMarginAt BoxTrial.VBox9100.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox9100.whole_ok BoxTrial.VBox9100.node_checks (by decide +kernel)
theorem marginK_9100 : BoxMarginAt BoxTrial.VBox9100.target (floorOfK 4000 9100 BoxTrial.VBox9100.target) :=
  boxMarginAt_mono marginAt_9100 (by decide +kernel)
open private BoxTrial.VBox9101.whole_ok BoxTrial.VBox9101.node_checks BoxTrial.VBox9101.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9101
/-- archive line 9101: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9101 : BoxMarginAt BoxTrial.VBox9101.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9101.whole_ok BoxTrial.VBox9101.node_checks (by decide +kernel)
theorem marginK_9101 : BoxMarginAt BoxTrial.VBox9101.target (floorOfK 4000 9101 BoxTrial.VBox9101.target) :=
  boxMarginAt_mono marginAt_9101 (by decide +kernel)
open private BoxTrial.VBox9105.whole_ok BoxTrial.VBox9105.node_checks BoxTrial.VBox9105.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9105
/-- archive line 9105: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9105 : BoxMarginAt BoxTrial.VBox9105.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9105.whole_ok BoxTrial.VBox9105.node_checks (by decide +kernel)
theorem marginK_9105 : BoxMarginAt BoxTrial.VBox9105.target (floorOfK 4000 9105 BoxTrial.VBox9105.target) :=
  boxMarginAt_mono marginAt_9105 (by decide +kernel)
open private BoxTrial.VBox9107.whole_ok BoxTrial.VBox9107.node_checks BoxTrial.VBox9107.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9107
/-- archive line 9107: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9107 : BoxMarginAt BoxTrial.VBox9107.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9107.whole_ok BoxTrial.VBox9107.node_checks (by decide +kernel)
theorem marginK_9107 : BoxMarginAt BoxTrial.VBox9107.target (floorOfK 4000 9107 BoxTrial.VBox9107.target) :=
  boxMarginAt_mono marginAt_9107 (by decide +kernel)
open private BoxTrial.VBox9108.whole_ok BoxTrial.VBox9108.node_checks BoxTrial.VBox9108.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9108
/-- archive line 9108: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9108 : BoxMarginAt BoxTrial.VBox9108.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9108.whole_ok BoxTrial.VBox9108.node_checks (by decide +kernel)
theorem marginK_9108 : BoxMarginAt BoxTrial.VBox9108.target (floorOfK 4000 9108 BoxTrial.VBox9108.target) :=
  boxMarginAt_mono marginAt_9108 (by decide +kernel)
open private BoxTrial.VBox9112.whole_ok BoxTrial.VBox9112.node_checks BoxTrial.VBox9112.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9112
/-- archive line 9112: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9112 : BoxMarginAt BoxTrial.VBox9112.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9112.whole_ok BoxTrial.VBox9112.node_checks (by decide +kernel)
theorem marginK_9112 : BoxMarginAt BoxTrial.VBox9112.target (floorOfK 4000 9112 BoxTrial.VBox9112.target) :=
  boxMarginAt_mono marginAt_9112 (by decide +kernel)
open private BoxTrial.VBox9115.whole_ok BoxTrial.VBox9115.node_checks BoxTrial.VBox9115.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9115
/-- archive line 9115: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9115 : BoxMarginAt BoxTrial.VBox9115.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox9115.whole_ok BoxTrial.VBox9115.node_checks (by decide +kernel)
theorem marginK_9115 : BoxMarginAt BoxTrial.VBox9115.target (floorOfK 4000 9115 BoxTrial.VBox9115.target) :=
  boxMarginAt_mono marginAt_9115 (by decide +kernel)
open private BoxTrial.VBox9123.whole_ok BoxTrial.VBox9123.node_checks BoxTrial.VBox9123.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9123
/-- archive line 9123: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9123 : BoxMarginAt BoxTrial.VBox9123.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9123.whole_ok BoxTrial.VBox9123.node_checks (by decide +kernel)
theorem marginK_9123 : BoxMarginAt BoxTrial.VBox9123.target (floorOfK 4000 9123 BoxTrial.VBox9123.target) :=
  boxMarginAt_mono marginAt_9123 (by decide +kernel)
open private BoxTrial.VBox9124.whole_ok BoxTrial.VBox9124.node_checks BoxTrial.VBox9124.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9124
/-- archive line 9124: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9124 : BoxMarginAt BoxTrial.VBox9124.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9124.whole_ok BoxTrial.VBox9124.node_checks (by decide +kernel)
theorem marginK_9124 : BoxMarginAt BoxTrial.VBox9124.target (floorOfK 4000 9124 BoxTrial.VBox9124.target) :=
  boxMarginAt_mono marginAt_9124 (by decide +kernel)
open private BoxTrial.VBox9126.whole_ok BoxTrial.VBox9126.node_checks BoxTrial.VBox9126.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9126
/-- archive line 9126: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9126 : BoxMarginAt BoxTrial.VBox9126.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9126.whole_ok BoxTrial.VBox9126.node_checks (by decide +kernel)
theorem marginK_9126 : BoxMarginAt BoxTrial.VBox9126.target (floorOfK 4000 9126 BoxTrial.VBox9126.target) :=
  boxMarginAt_mono marginAt_9126 (by decide +kernel)
open private BoxTrial.VBox9127.whole_ok BoxTrial.VBox9127.node_checks BoxTrial.VBox9127.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9127
/-- archive line 9127: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9127 : BoxMarginAt BoxTrial.VBox9127.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9127.whole_ok BoxTrial.VBox9127.node_checks (by decide +kernel)
theorem marginK_9127 : BoxMarginAt BoxTrial.VBox9127.target (floorOfK 4000 9127 BoxTrial.VBox9127.target) :=
  boxMarginAt_mono marginAt_9127 (by decide +kernel)
end BoxTrial.VAt_c065
