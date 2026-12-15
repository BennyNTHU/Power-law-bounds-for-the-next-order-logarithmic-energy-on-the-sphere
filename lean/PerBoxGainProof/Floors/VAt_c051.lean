import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7011
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7012
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7014
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7015
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7018
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7019
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7022
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7023
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7025
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7026
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7032
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7033
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7035
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7036
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7039
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7040
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7042
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7044
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7045
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7049
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7051
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7052
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7055
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7056
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7058
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7059
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7063
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7064
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7066
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7067
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7070
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7071
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7073
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7074
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7079
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7080
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7082
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7084
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7085
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7088
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7090
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7091
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7094
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7095
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7097
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7098
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7103
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7104
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7106
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7107
namespace BoxTrial.VAt_c051
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox7011.whole_ok BoxTrial.VBox7011.node_checks BoxTrial.VBox7011.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7011
/-- archive line 7011: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7011 : BoxMarginAt BoxTrial.VBox7011.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7011.whole_ok BoxTrial.VBox7011.node_checks (by decide +kernel)
theorem marginK_7011 : BoxMarginAt BoxTrial.VBox7011.target (floorOfK 4000 7011 BoxTrial.VBox7011.target) :=
  boxMarginAt_mono marginAt_7011 (by decide +kernel)
open private BoxTrial.VBox7012.whole_ok BoxTrial.VBox7012.node_checks BoxTrial.VBox7012.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7012
/-- archive line 7012: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7012 : BoxMarginAt BoxTrial.VBox7012.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7012.whole_ok BoxTrial.VBox7012.node_checks (by decide +kernel)
theorem marginK_7012 : BoxMarginAt BoxTrial.VBox7012.target (floorOfK 4000 7012 BoxTrial.VBox7012.target) :=
  boxMarginAt_mono marginAt_7012 (by decide +kernel)
open private BoxTrial.VBox7014.whole_ok BoxTrial.VBox7014.node_checks BoxTrial.VBox7014.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7014
/-- archive line 7014: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7014 : BoxMarginAt BoxTrial.VBox7014.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7014.whole_ok BoxTrial.VBox7014.node_checks (by decide +kernel)
theorem marginK_7014 : BoxMarginAt BoxTrial.VBox7014.target (floorOfK 4000 7014 BoxTrial.VBox7014.target) :=
  boxMarginAt_mono marginAt_7014 (by decide +kernel)
open private BoxTrial.VBox7015.whole_ok BoxTrial.VBox7015.node_checks BoxTrial.VBox7015.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7015
/-- archive line 7015: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7015 : BoxMarginAt BoxTrial.VBox7015.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7015.whole_ok BoxTrial.VBox7015.node_checks (by decide +kernel)
theorem marginK_7015 : BoxMarginAt BoxTrial.VBox7015.target (floorOfK 4000 7015 BoxTrial.VBox7015.target) :=
  boxMarginAt_mono marginAt_7015 (by decide +kernel)
open private BoxTrial.VBox7018.whole_ok BoxTrial.VBox7018.node_checks BoxTrial.VBox7018.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7018
/-- archive line 7018: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7018 : BoxMarginAt BoxTrial.VBox7018.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7018.whole_ok BoxTrial.VBox7018.node_checks (by decide +kernel)
theorem marginK_7018 : BoxMarginAt BoxTrial.VBox7018.target (floorOfK 4000 7018 BoxTrial.VBox7018.target) :=
  boxMarginAt_mono marginAt_7018 (by decide +kernel)
open private BoxTrial.VBox7019.whole_ok BoxTrial.VBox7019.node_checks BoxTrial.VBox7019.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7019
/-- archive line 7019: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7019 : BoxMarginAt BoxTrial.VBox7019.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7019.whole_ok BoxTrial.VBox7019.node_checks (by decide +kernel)
theorem marginK_7019 : BoxMarginAt BoxTrial.VBox7019.target (floorOfK 4000 7019 BoxTrial.VBox7019.target) :=
  boxMarginAt_mono marginAt_7019 (by decide +kernel)
open private BoxTrial.VBox7022.whole_ok BoxTrial.VBox7022.node_checks BoxTrial.VBox7022.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7022
/-- archive line 7022: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7022 : BoxMarginAt BoxTrial.VBox7022.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7022.whole_ok BoxTrial.VBox7022.node_checks (by decide +kernel)
theorem marginK_7022 : BoxMarginAt BoxTrial.VBox7022.target (floorOfK 4000 7022 BoxTrial.VBox7022.target) :=
  boxMarginAt_mono marginAt_7022 (by decide +kernel)
open private BoxTrial.VBox7023.whole_ok BoxTrial.VBox7023.node_checks BoxTrial.VBox7023.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7023
/-- archive line 7023: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7023 : BoxMarginAt BoxTrial.VBox7023.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7023.whole_ok BoxTrial.VBox7023.node_checks (by decide +kernel)
theorem marginK_7023 : BoxMarginAt BoxTrial.VBox7023.target (floorOfK 4000 7023 BoxTrial.VBox7023.target) :=
  boxMarginAt_mono marginAt_7023 (by decide +kernel)
open private BoxTrial.VBox7025.whole_ok BoxTrial.VBox7025.node_checks BoxTrial.VBox7025.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7025
/-- archive line 7025: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7025 : BoxMarginAt BoxTrial.VBox7025.target (47/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7025.whole_ok BoxTrial.VBox7025.node_checks (by decide +kernel)
theorem marginK_7025 : BoxMarginAt BoxTrial.VBox7025.target (floorOfK 4000 7025 BoxTrial.VBox7025.target) :=
  boxMarginAt_mono marginAt_7025 (by decide +kernel)
open private BoxTrial.VBox7026.whole_ok BoxTrial.VBox7026.node_checks BoxTrial.VBox7026.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7026
/-- archive line 7026: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7026 : BoxMarginAt BoxTrial.VBox7026.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7026.whole_ok BoxTrial.VBox7026.node_checks (by decide +kernel)
theorem marginK_7026 : BoxMarginAt BoxTrial.VBox7026.target (floorOfK 4000 7026 BoxTrial.VBox7026.target) :=
  boxMarginAt_mono marginAt_7026 (by decide +kernel)
open private BoxTrial.VBox7032.whole_ok BoxTrial.VBox7032.node_checks BoxTrial.VBox7032.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7032
/-- archive line 7032: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7032 : BoxMarginAt BoxTrial.VBox7032.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7032.whole_ok BoxTrial.VBox7032.node_checks (by decide +kernel)
theorem marginK_7032 : BoxMarginAt BoxTrial.VBox7032.target (floorOfK 4000 7032 BoxTrial.VBox7032.target) :=
  boxMarginAt_mono marginAt_7032 (by decide +kernel)
open private BoxTrial.VBox7033.whole_ok BoxTrial.VBox7033.node_checks BoxTrial.VBox7033.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7033
/-- archive line 7033: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7033 : BoxMarginAt BoxTrial.VBox7033.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox7033.whole_ok BoxTrial.VBox7033.node_checks (by decide +kernel)
theorem marginK_7033 : BoxMarginAt BoxTrial.VBox7033.target (floorOfK 4000 7033 BoxTrial.VBox7033.target) :=
  boxMarginAt_mono marginAt_7033 (by decide +kernel)
open private BoxTrial.VBox7035.whole_ok BoxTrial.VBox7035.node_checks BoxTrial.VBox7035.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7035
/-- archive line 7035: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7035 : BoxMarginAt BoxTrial.VBox7035.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7035.whole_ok BoxTrial.VBox7035.node_checks (by decide +kernel)
theorem marginK_7035 : BoxMarginAt BoxTrial.VBox7035.target (floorOfK 4000 7035 BoxTrial.VBox7035.target) :=
  boxMarginAt_mono marginAt_7035 (by decide +kernel)
open private BoxTrial.VBox7036.whole_ok BoxTrial.VBox7036.node_checks BoxTrial.VBox7036.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7036
/-- archive line 7036: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7036 : BoxMarginAt BoxTrial.VBox7036.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7036.whole_ok BoxTrial.VBox7036.node_checks (by decide +kernel)
theorem marginK_7036 : BoxMarginAt BoxTrial.VBox7036.target (floorOfK 4000 7036 BoxTrial.VBox7036.target) :=
  boxMarginAt_mono marginAt_7036 (by decide +kernel)
open private BoxTrial.VBox7039.whole_ok BoxTrial.VBox7039.node_checks BoxTrial.VBox7039.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7039
/-- archive line 7039: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7039 : BoxMarginAt BoxTrial.VBox7039.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7039.whole_ok BoxTrial.VBox7039.node_checks (by decide +kernel)
theorem marginK_7039 : BoxMarginAt BoxTrial.VBox7039.target (floorOfK 4000 7039 BoxTrial.VBox7039.target) :=
  boxMarginAt_mono marginAt_7039 (by decide +kernel)
open private BoxTrial.VBox7040.whole_ok BoxTrial.VBox7040.node_checks BoxTrial.VBox7040.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7040
/-- archive line 7040: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7040 : BoxMarginAt BoxTrial.VBox7040.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7040.whole_ok BoxTrial.VBox7040.node_checks (by decide +kernel)
theorem marginK_7040 : BoxMarginAt BoxTrial.VBox7040.target (floorOfK 4000 7040 BoxTrial.VBox7040.target) :=
  boxMarginAt_mono marginAt_7040 (by decide +kernel)
open private BoxTrial.VBox7042.whole_ok BoxTrial.VBox7042.node_checks BoxTrial.VBox7042.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7042
/-- archive line 7042: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7042 : BoxMarginAt BoxTrial.VBox7042.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7042.whole_ok BoxTrial.VBox7042.node_checks (by decide +kernel)
theorem marginK_7042 : BoxMarginAt BoxTrial.VBox7042.target (floorOfK 4000 7042 BoxTrial.VBox7042.target) :=
  boxMarginAt_mono marginAt_7042 (by decide +kernel)
open private BoxTrial.VBox7044.whole_ok BoxTrial.VBox7044.node_checks BoxTrial.VBox7044.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7044
/-- archive line 7044: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7044 : BoxMarginAt BoxTrial.VBox7044.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7044.whole_ok BoxTrial.VBox7044.node_checks (by decide +kernel)
theorem marginK_7044 : BoxMarginAt BoxTrial.VBox7044.target (floorOfK 4000 7044 BoxTrial.VBox7044.target) :=
  boxMarginAt_mono marginAt_7044 (by decide +kernel)
open private BoxTrial.VBox7045.whole_ok BoxTrial.VBox7045.node_checks BoxTrial.VBox7045.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7045
/-- archive line 7045: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7045 : BoxMarginAt BoxTrial.VBox7045.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7045.whole_ok BoxTrial.VBox7045.node_checks (by decide +kernel)
theorem marginK_7045 : BoxMarginAt BoxTrial.VBox7045.target (floorOfK 4000 7045 BoxTrial.VBox7045.target) :=
  boxMarginAt_mono marginAt_7045 (by decide +kernel)
open private BoxTrial.VBox7049.whole_ok BoxTrial.VBox7049.node_checks BoxTrial.VBox7049.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7049
/-- archive line 7049: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7049 : BoxMarginAt BoxTrial.VBox7049.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7049.whole_ok BoxTrial.VBox7049.node_checks (by decide +kernel)
theorem marginK_7049 : BoxMarginAt BoxTrial.VBox7049.target (floorOfK 4000 7049 BoxTrial.VBox7049.target) :=
  boxMarginAt_mono marginAt_7049 (by decide +kernel)
open private BoxTrial.VBox7051.whole_ok BoxTrial.VBox7051.node_checks BoxTrial.VBox7051.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7051
/-- archive line 7051: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7051 : BoxMarginAt BoxTrial.VBox7051.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7051.whole_ok BoxTrial.VBox7051.node_checks (by decide +kernel)
theorem marginK_7051 : BoxMarginAt BoxTrial.VBox7051.target (floorOfK 4000 7051 BoxTrial.VBox7051.target) :=
  boxMarginAt_mono marginAt_7051 (by decide +kernel)
open private BoxTrial.VBox7052.whole_ok BoxTrial.VBox7052.node_checks BoxTrial.VBox7052.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7052
/-- archive line 7052: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7052 : BoxMarginAt BoxTrial.VBox7052.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7052.whole_ok BoxTrial.VBox7052.node_checks (by decide +kernel)
theorem marginK_7052 : BoxMarginAt BoxTrial.VBox7052.target (floorOfK 4000 7052 BoxTrial.VBox7052.target) :=
  boxMarginAt_mono marginAt_7052 (by decide +kernel)
open private BoxTrial.VBox7055.whole_ok BoxTrial.VBox7055.node_checks BoxTrial.VBox7055.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7055
/-- archive line 7055: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7055 : BoxMarginAt BoxTrial.VBox7055.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7055.whole_ok BoxTrial.VBox7055.node_checks (by decide +kernel)
theorem marginK_7055 : BoxMarginAt BoxTrial.VBox7055.target (floorOfK 4000 7055 BoxTrial.VBox7055.target) :=
  boxMarginAt_mono marginAt_7055 (by decide +kernel)
open private BoxTrial.VBox7056.whole_ok BoxTrial.VBox7056.node_checks BoxTrial.VBox7056.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7056
/-- archive line 7056: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7056 : BoxMarginAt BoxTrial.VBox7056.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7056.whole_ok BoxTrial.VBox7056.node_checks (by decide +kernel)
theorem marginK_7056 : BoxMarginAt BoxTrial.VBox7056.target (floorOfK 4000 7056 BoxTrial.VBox7056.target) :=
  boxMarginAt_mono marginAt_7056 (by decide +kernel)
open private BoxTrial.VBox7058.whole_ok BoxTrial.VBox7058.node_checks BoxTrial.VBox7058.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7058
/-- archive line 7058: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7058 : BoxMarginAt BoxTrial.VBox7058.target (47/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7058.whole_ok BoxTrial.VBox7058.node_checks (by decide +kernel)
theorem marginK_7058 : BoxMarginAt BoxTrial.VBox7058.target (floorOfK 4000 7058 BoxTrial.VBox7058.target) :=
  boxMarginAt_mono marginAt_7058 (by decide +kernel)
open private BoxTrial.VBox7059.whole_ok BoxTrial.VBox7059.node_checks BoxTrial.VBox7059.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7059
/-- archive line 7059: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7059 : BoxMarginAt BoxTrial.VBox7059.target (3/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox7059.whole_ok BoxTrial.VBox7059.node_checks (by decide +kernel)
theorem marginK_7059 : BoxMarginAt BoxTrial.VBox7059.target (floorOfK 4000 7059 BoxTrial.VBox7059.target) :=
  boxMarginAt_mono marginAt_7059 (by decide +kernel)
open private BoxTrial.VBox7063.whole_ok BoxTrial.VBox7063.node_checks BoxTrial.VBox7063.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7063
/-- archive line 7063: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7063 : BoxMarginAt BoxTrial.VBox7063.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7063.whole_ok BoxTrial.VBox7063.node_checks (by decide +kernel)
theorem marginK_7063 : BoxMarginAt BoxTrial.VBox7063.target (floorOfK 4000 7063 BoxTrial.VBox7063.target) :=
  boxMarginAt_mono marginAt_7063 (by decide +kernel)
open private BoxTrial.VBox7064.whole_ok BoxTrial.VBox7064.node_checks BoxTrial.VBox7064.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7064
/-- archive line 7064: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7064 : BoxMarginAt BoxTrial.VBox7064.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7064.whole_ok BoxTrial.VBox7064.node_checks (by decide +kernel)
theorem marginK_7064 : BoxMarginAt BoxTrial.VBox7064.target (floorOfK 4000 7064 BoxTrial.VBox7064.target) :=
  boxMarginAt_mono marginAt_7064 (by decide +kernel)
open private BoxTrial.VBox7066.whole_ok BoxTrial.VBox7066.node_checks BoxTrial.VBox7066.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7066
/-- archive line 7066: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7066 : BoxMarginAt BoxTrial.VBox7066.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7066.whole_ok BoxTrial.VBox7066.node_checks (by decide +kernel)
theorem marginK_7066 : BoxMarginAt BoxTrial.VBox7066.target (floorOfK 4000 7066 BoxTrial.VBox7066.target) :=
  boxMarginAt_mono marginAt_7066 (by decide +kernel)
open private BoxTrial.VBox7067.whole_ok BoxTrial.VBox7067.node_checks BoxTrial.VBox7067.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7067
/-- archive line 7067: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7067 : BoxMarginAt BoxTrial.VBox7067.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7067.whole_ok BoxTrial.VBox7067.node_checks (by decide +kernel)
theorem marginK_7067 : BoxMarginAt BoxTrial.VBox7067.target (floorOfK 4000 7067 BoxTrial.VBox7067.target) :=
  boxMarginAt_mono marginAt_7067 (by decide +kernel)
open private BoxTrial.VBox7070.whole_ok BoxTrial.VBox7070.node_checks BoxTrial.VBox7070.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7070
/-- archive line 7070: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7070 : BoxMarginAt BoxTrial.VBox7070.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7070.whole_ok BoxTrial.VBox7070.node_checks (by decide +kernel)
theorem marginK_7070 : BoxMarginAt BoxTrial.VBox7070.target (floorOfK 4000 7070 BoxTrial.VBox7070.target) :=
  boxMarginAt_mono marginAt_7070 (by decide +kernel)
open private BoxTrial.VBox7071.whole_ok BoxTrial.VBox7071.node_checks BoxTrial.VBox7071.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7071
/-- archive line 7071: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7071 : BoxMarginAt BoxTrial.VBox7071.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7071.whole_ok BoxTrial.VBox7071.node_checks (by decide +kernel)
theorem marginK_7071 : BoxMarginAt BoxTrial.VBox7071.target (floorOfK 4000 7071 BoxTrial.VBox7071.target) :=
  boxMarginAt_mono marginAt_7071 (by decide +kernel)
open private BoxTrial.VBox7073.whole_ok BoxTrial.VBox7073.node_checks BoxTrial.VBox7073.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7073
/-- archive line 7073: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7073 : BoxMarginAt BoxTrial.VBox7073.target (99/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7073.whole_ok BoxTrial.VBox7073.node_checks (by decide +kernel)
theorem marginK_7073 : BoxMarginAt BoxTrial.VBox7073.target (floorOfK 4000 7073 BoxTrial.VBox7073.target) :=
  boxMarginAt_mono marginAt_7073 (by decide +kernel)
open private BoxTrial.VBox7074.whole_ok BoxTrial.VBox7074.node_checks BoxTrial.VBox7074.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7074
/-- archive line 7074: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7074 : BoxMarginAt BoxTrial.VBox7074.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7074.whole_ok BoxTrial.VBox7074.node_checks (by decide +kernel)
theorem marginK_7074 : BoxMarginAt BoxTrial.VBox7074.target (floorOfK 4000 7074 BoxTrial.VBox7074.target) :=
  boxMarginAt_mono marginAt_7074 (by decide +kernel)
open private BoxTrial.VBox7079.whole_ok BoxTrial.VBox7079.node_checks BoxTrial.VBox7079.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7079
/-- archive line 7079: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7079 : BoxMarginAt BoxTrial.VBox7079.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7079.whole_ok BoxTrial.VBox7079.node_checks (by decide +kernel)
theorem marginK_7079 : BoxMarginAt BoxTrial.VBox7079.target (floorOfK 4000 7079 BoxTrial.VBox7079.target) :=
  boxMarginAt_mono marginAt_7079 (by decide +kernel)
open private BoxTrial.VBox7080.whole_ok BoxTrial.VBox7080.node_checks BoxTrial.VBox7080.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7080
/-- archive line 7080: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7080 : BoxMarginAt BoxTrial.VBox7080.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7080.whole_ok BoxTrial.VBox7080.node_checks (by decide +kernel)
theorem marginK_7080 : BoxMarginAt BoxTrial.VBox7080.target (floorOfK 4000 7080 BoxTrial.VBox7080.target) :=
  boxMarginAt_mono marginAt_7080 (by decide +kernel)
open private BoxTrial.VBox7082.whole_ok BoxTrial.VBox7082.node_checks BoxTrial.VBox7082.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7082
/-- archive line 7082: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7082 : BoxMarginAt BoxTrial.VBox7082.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox7082.whole_ok BoxTrial.VBox7082.node_checks (by decide +kernel)
theorem marginK_7082 : BoxMarginAt BoxTrial.VBox7082.target (floorOfK 4000 7082 BoxTrial.VBox7082.target) :=
  boxMarginAt_mono marginAt_7082 (by decide +kernel)
open private BoxTrial.VBox7084.whole_ok BoxTrial.VBox7084.node_checks BoxTrial.VBox7084.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7084
/-- archive line 7084: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7084 : BoxMarginAt BoxTrial.VBox7084.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7084.whole_ok BoxTrial.VBox7084.node_checks (by decide +kernel)
theorem marginK_7084 : BoxMarginAt BoxTrial.VBox7084.target (floorOfK 4000 7084 BoxTrial.VBox7084.target) :=
  boxMarginAt_mono marginAt_7084 (by decide +kernel)
open private BoxTrial.VBox7085.whole_ok BoxTrial.VBox7085.node_checks BoxTrial.VBox7085.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7085
/-- archive line 7085: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7085 : BoxMarginAt BoxTrial.VBox7085.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7085.whole_ok BoxTrial.VBox7085.node_checks (by decide +kernel)
theorem marginK_7085 : BoxMarginAt BoxTrial.VBox7085.target (floorOfK 4000 7085 BoxTrial.VBox7085.target) :=
  boxMarginAt_mono marginAt_7085 (by decide +kernel)
open private BoxTrial.VBox7088.whole_ok BoxTrial.VBox7088.node_checks BoxTrial.VBox7088.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7088
/-- archive line 7088: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7088 : BoxMarginAt BoxTrial.VBox7088.target (77/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7088.whole_ok BoxTrial.VBox7088.node_checks (by decide +kernel)
theorem marginK_7088 : BoxMarginAt BoxTrial.VBox7088.target (floorOfK 4000 7088 BoxTrial.VBox7088.target) :=
  boxMarginAt_mono marginAt_7088 (by decide +kernel)
open private BoxTrial.VBox7090.whole_ok BoxTrial.VBox7090.node_checks BoxTrial.VBox7090.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7090
/-- archive line 7090: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7090 : BoxMarginAt BoxTrial.VBox7090.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7090.whole_ok BoxTrial.VBox7090.node_checks (by decide +kernel)
theorem marginK_7090 : BoxMarginAt BoxTrial.VBox7090.target (floorOfK 4000 7090 BoxTrial.VBox7090.target) :=
  boxMarginAt_mono marginAt_7090 (by decide +kernel)
open private BoxTrial.VBox7091.whole_ok BoxTrial.VBox7091.node_checks BoxTrial.VBox7091.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7091
/-- archive line 7091: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7091 : BoxMarginAt BoxTrial.VBox7091.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7091.whole_ok BoxTrial.VBox7091.node_checks (by decide +kernel)
theorem marginK_7091 : BoxMarginAt BoxTrial.VBox7091.target (floorOfK 4000 7091 BoxTrial.VBox7091.target) :=
  boxMarginAt_mono marginAt_7091 (by decide +kernel)
open private BoxTrial.VBox7094.whole_ok BoxTrial.VBox7094.node_checks BoxTrial.VBox7094.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7094
/-- archive line 7094: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7094 : BoxMarginAt BoxTrial.VBox7094.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7094.whole_ok BoxTrial.VBox7094.node_checks (by decide +kernel)
theorem marginK_7094 : BoxMarginAt BoxTrial.VBox7094.target (floorOfK 4000 7094 BoxTrial.VBox7094.target) :=
  boxMarginAt_mono marginAt_7094 (by decide +kernel)
open private BoxTrial.VBox7095.whole_ok BoxTrial.VBox7095.node_checks BoxTrial.VBox7095.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7095
/-- archive line 7095: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7095 : BoxMarginAt BoxTrial.VBox7095.target (3/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7095.whole_ok BoxTrial.VBox7095.node_checks (by decide +kernel)
theorem marginK_7095 : BoxMarginAt BoxTrial.VBox7095.target (floorOfK 4000 7095 BoxTrial.VBox7095.target) :=
  boxMarginAt_mono marginAt_7095 (by decide +kernel)
open private BoxTrial.VBox7097.whole_ok BoxTrial.VBox7097.node_checks BoxTrial.VBox7097.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7097
/-- archive line 7097: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7097 : BoxMarginAt BoxTrial.VBox7097.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7097.whole_ok BoxTrial.VBox7097.node_checks (by decide +kernel)
theorem marginK_7097 : BoxMarginAt BoxTrial.VBox7097.target (floorOfK 4000 7097 BoxTrial.VBox7097.target) :=
  boxMarginAt_mono marginAt_7097 (by decide +kernel)
open private BoxTrial.VBox7098.whole_ok BoxTrial.VBox7098.node_checks BoxTrial.VBox7098.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7098
/-- archive line 7098: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7098 : BoxMarginAt BoxTrial.VBox7098.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7098.whole_ok BoxTrial.VBox7098.node_checks (by decide +kernel)
theorem marginK_7098 : BoxMarginAt BoxTrial.VBox7098.target (floorOfK 4000 7098 BoxTrial.VBox7098.target) :=
  boxMarginAt_mono marginAt_7098 (by decide +kernel)
open private BoxTrial.VBox7103.whole_ok BoxTrial.VBox7103.node_checks BoxTrial.VBox7103.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7103
/-- archive line 7103: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7103 : BoxMarginAt BoxTrial.VBox7103.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7103.whole_ok BoxTrial.VBox7103.node_checks (by decide +kernel)
theorem marginK_7103 : BoxMarginAt BoxTrial.VBox7103.target (floorOfK 4000 7103 BoxTrial.VBox7103.target) :=
  boxMarginAt_mono marginAt_7103 (by decide +kernel)
open private BoxTrial.VBox7104.whole_ok BoxTrial.VBox7104.node_checks BoxTrial.VBox7104.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7104
/-- archive line 7104: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7104 : BoxMarginAt BoxTrial.VBox7104.target (3/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7104.whole_ok BoxTrial.VBox7104.node_checks (by decide +kernel)
theorem marginK_7104 : BoxMarginAt BoxTrial.VBox7104.target (floorOfK 4000 7104 BoxTrial.VBox7104.target) :=
  boxMarginAt_mono marginAt_7104 (by decide +kernel)
open private BoxTrial.VBox7106.whole_ok BoxTrial.VBox7106.node_checks BoxTrial.VBox7106.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7106
/-- archive line 7106: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7106 : BoxMarginAt BoxTrial.VBox7106.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7106.whole_ok BoxTrial.VBox7106.node_checks (by decide +kernel)
theorem marginK_7106 : BoxMarginAt BoxTrial.VBox7106.target (floorOfK 4000 7106 BoxTrial.VBox7106.target) :=
  boxMarginAt_mono marginAt_7106 (by decide +kernel)
open private BoxTrial.VBox7107.whole_ok BoxTrial.VBox7107.node_checks BoxTrial.VBox7107.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7107
/-- archive line 7107: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7107 : BoxMarginAt BoxTrial.VBox7107.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7107.whole_ok BoxTrial.VBox7107.node_checks (by decide +kernel)
theorem marginK_7107 : BoxMarginAt BoxTrial.VBox7107.target (floorOfK 4000 7107 BoxTrial.VBox7107.target) :=
  boxMarginAt_mono marginAt_7107 (by decide +kernel)
end BoxTrial.VAt_c051
