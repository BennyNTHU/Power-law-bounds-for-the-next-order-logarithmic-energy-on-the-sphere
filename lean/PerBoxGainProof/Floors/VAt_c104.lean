import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17018
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17019
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17021
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17023
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17024
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17028
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17029
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17032
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17033
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17035
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17036
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17040
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17041
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17043
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17044
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17047
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17049
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17052
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17061
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17062
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17064
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17065
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17068
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17069
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17072
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17073
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17075
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17076
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17082
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17083
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17085
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17086
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17090
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17091
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17093
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17094
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17097
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17098
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17100
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17107
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17108
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17110
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17111
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17115
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17120
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17127
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17132
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17140
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17141
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17143
namespace BoxTrial.VAt_c104
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox17018.whole_ok BoxTrial.VBox17018.node_checks BoxTrial.VBox17018.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17018
/-- archive line 17018: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17018 : BoxMarginAt BoxTrial.VBox17018.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox17018.whole_ok BoxTrial.VBox17018.node_checks (by decide +kernel)
theorem marginK_17018 : BoxMarginAt BoxTrial.VBox17018.target (floorOfK 4000 17018 BoxTrial.VBox17018.target) :=
  boxMarginAt_mono marginAt_17018 (by decide +kernel)
open private BoxTrial.VBox17019.whole_ok BoxTrial.VBox17019.node_checks BoxTrial.VBox17019.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17019
/-- archive line 17019: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17019 : BoxMarginAt BoxTrial.VBox17019.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17019.whole_ok BoxTrial.VBox17019.node_checks (by decide +kernel)
theorem marginK_17019 : BoxMarginAt BoxTrial.VBox17019.target (floorOfK 4000 17019 BoxTrial.VBox17019.target) :=
  boxMarginAt_mono marginAt_17019 (by decide +kernel)
open private BoxTrial.VBox17021.whole_ok BoxTrial.VBox17021.node_checks BoxTrial.VBox17021.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17021
/-- archive line 17021: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17021 : BoxMarginAt BoxTrial.VBox17021.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17021.whole_ok BoxTrial.VBox17021.node_checks (by decide +kernel)
theorem marginK_17021 : BoxMarginAt BoxTrial.VBox17021.target (floorOfK 4000 17021 BoxTrial.VBox17021.target) :=
  boxMarginAt_mono marginAt_17021 (by decide +kernel)
open private BoxTrial.VBox17023.whole_ok BoxTrial.VBox17023.node_checks BoxTrial.VBox17023.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17023
/-- archive line 17023: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17023 : BoxMarginAt BoxTrial.VBox17023.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox17023.whole_ok BoxTrial.VBox17023.node_checks (by decide +kernel)
theorem marginK_17023 : BoxMarginAt BoxTrial.VBox17023.target (floorOfK 4000 17023 BoxTrial.VBox17023.target) :=
  boxMarginAt_mono marginAt_17023 (by decide +kernel)
open private BoxTrial.VBox17024.whole_ok BoxTrial.VBox17024.node_checks BoxTrial.VBox17024.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17024
/-- archive line 17024: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17024 : BoxMarginAt BoxTrial.VBox17024.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17024.whole_ok BoxTrial.VBox17024.node_checks (by decide +kernel)
theorem marginK_17024 : BoxMarginAt BoxTrial.VBox17024.target (floorOfK 4000 17024 BoxTrial.VBox17024.target) :=
  boxMarginAt_mono marginAt_17024 (by decide +kernel)
open private BoxTrial.VBox17028.whole_ok BoxTrial.VBox17028.node_checks BoxTrial.VBox17028.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17028
/-- archive line 17028: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17028 : BoxMarginAt BoxTrial.VBox17028.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17028.whole_ok BoxTrial.VBox17028.node_checks (by decide +kernel)
theorem marginK_17028 : BoxMarginAt BoxTrial.VBox17028.target (floorOfK 4000 17028 BoxTrial.VBox17028.target) :=
  boxMarginAt_mono marginAt_17028 (by decide +kernel)
open private BoxTrial.VBox17029.whole_ok BoxTrial.VBox17029.node_checks BoxTrial.VBox17029.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17029
/-- archive line 17029: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17029 : BoxMarginAt BoxTrial.VBox17029.target (3/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17029.whole_ok BoxTrial.VBox17029.node_checks (by decide +kernel)
theorem marginK_17029 : BoxMarginAt BoxTrial.VBox17029.target (floorOfK 4000 17029 BoxTrial.VBox17029.target) :=
  boxMarginAt_mono marginAt_17029 (by decide +kernel)
open private BoxTrial.VBox17032.whole_ok BoxTrial.VBox17032.node_checks BoxTrial.VBox17032.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17032
/-- archive line 17032: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17032 : BoxMarginAt BoxTrial.VBox17032.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox17032.whole_ok BoxTrial.VBox17032.node_checks (by decide +kernel)
theorem marginK_17032 : BoxMarginAt BoxTrial.VBox17032.target (floorOfK 4000 17032 BoxTrial.VBox17032.target) :=
  boxMarginAt_mono marginAt_17032 (by decide +kernel)
open private BoxTrial.VBox17033.whole_ok BoxTrial.VBox17033.node_checks BoxTrial.VBox17033.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17033
/-- archive line 17033: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17033 : BoxMarginAt BoxTrial.VBox17033.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17033.whole_ok BoxTrial.VBox17033.node_checks (by decide +kernel)
theorem marginK_17033 : BoxMarginAt BoxTrial.VBox17033.target (floorOfK 4000 17033 BoxTrial.VBox17033.target) :=
  boxMarginAt_mono marginAt_17033 (by decide +kernel)
open private BoxTrial.VBox17035.whole_ok BoxTrial.VBox17035.node_checks BoxTrial.VBox17035.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17035
/-- archive line 17035: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17035 : BoxMarginAt BoxTrial.VBox17035.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17035.whole_ok BoxTrial.VBox17035.node_checks (by decide +kernel)
theorem marginK_17035 : BoxMarginAt BoxTrial.VBox17035.target (floorOfK 4000 17035 BoxTrial.VBox17035.target) :=
  boxMarginAt_mono marginAt_17035 (by decide +kernel)
open private BoxTrial.VBox17036.whole_ok BoxTrial.VBox17036.node_checks BoxTrial.VBox17036.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17036
/-- archive line 17036: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17036 : BoxMarginAt BoxTrial.VBox17036.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17036.whole_ok BoxTrial.VBox17036.node_checks (by decide +kernel)
theorem marginK_17036 : BoxMarginAt BoxTrial.VBox17036.target (floorOfK 4000 17036 BoxTrial.VBox17036.target) :=
  boxMarginAt_mono marginAt_17036 (by decide +kernel)
open private BoxTrial.VBox17040.whole_ok BoxTrial.VBox17040.node_checks BoxTrial.VBox17040.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17040
/-- archive line 17040: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17040 : BoxMarginAt BoxTrial.VBox17040.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17040.whole_ok BoxTrial.VBox17040.node_checks (by decide +kernel)
theorem marginK_17040 : BoxMarginAt BoxTrial.VBox17040.target (floorOfK 4000 17040 BoxTrial.VBox17040.target) :=
  boxMarginAt_mono marginAt_17040 (by decide +kernel)
open private BoxTrial.VBox17041.whole_ok BoxTrial.VBox17041.node_checks BoxTrial.VBox17041.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17041
/-- archive line 17041: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17041 : BoxMarginAt BoxTrial.VBox17041.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox17041.whole_ok BoxTrial.VBox17041.node_checks (by decide +kernel)
theorem marginK_17041 : BoxMarginAt BoxTrial.VBox17041.target (floorOfK 4000 17041 BoxTrial.VBox17041.target) :=
  boxMarginAt_mono marginAt_17041 (by decide +kernel)
open private BoxTrial.VBox17043.whole_ok BoxTrial.VBox17043.node_checks BoxTrial.VBox17043.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17043
/-- archive line 17043: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17043 : BoxMarginAt BoxTrial.VBox17043.target (77/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17043.whole_ok BoxTrial.VBox17043.node_checks (by decide +kernel)
theorem marginK_17043 : BoxMarginAt BoxTrial.VBox17043.target (floorOfK 4000 17043 BoxTrial.VBox17043.target) :=
  boxMarginAt_mono marginAt_17043 (by decide +kernel)
open private BoxTrial.VBox17044.whole_ok BoxTrial.VBox17044.node_checks BoxTrial.VBox17044.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17044
/-- archive line 17044: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17044 : BoxMarginAt BoxTrial.VBox17044.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17044.whole_ok BoxTrial.VBox17044.node_checks (by decide +kernel)
theorem marginK_17044 : BoxMarginAt BoxTrial.VBox17044.target (floorOfK 4000 17044 BoxTrial.VBox17044.target) :=
  boxMarginAt_mono marginAt_17044 (by decide +kernel)
open private BoxTrial.VBox17047.whole_ok BoxTrial.VBox17047.node_checks BoxTrial.VBox17047.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17047
/-- archive line 17047: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17047 : BoxMarginAt BoxTrial.VBox17047.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17047.whole_ok BoxTrial.VBox17047.node_checks (by decide +kernel)
theorem marginK_17047 : BoxMarginAt BoxTrial.VBox17047.target (floorOfK 4000 17047 BoxTrial.VBox17047.target) :=
  boxMarginAt_mono marginAt_17047 (by decide +kernel)
open private BoxTrial.VBox17049.whole_ok BoxTrial.VBox17049.node_checks BoxTrial.VBox17049.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17049
/-- archive line 17049: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17049 : BoxMarginAt BoxTrial.VBox17049.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox17049.whole_ok BoxTrial.VBox17049.node_checks (by decide +kernel)
theorem marginK_17049 : BoxMarginAt BoxTrial.VBox17049.target (floorOfK 4000 17049 BoxTrial.VBox17049.target) :=
  boxMarginAt_mono marginAt_17049 (by decide +kernel)
open private BoxTrial.VBox17052.whole_ok BoxTrial.VBox17052.node_checks BoxTrial.VBox17052.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17052
/-- archive line 17052: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17052 : BoxMarginAt BoxTrial.VBox17052.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17052.whole_ok BoxTrial.VBox17052.node_checks (by decide +kernel)
theorem marginK_17052 : BoxMarginAt BoxTrial.VBox17052.target (floorOfK 4000 17052 BoxTrial.VBox17052.target) :=
  boxMarginAt_mono marginAt_17052 (by decide +kernel)
open private BoxTrial.VBox17061.whole_ok BoxTrial.VBox17061.node_checks BoxTrial.VBox17061.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17061
/-- archive line 17061: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17061 : BoxMarginAt BoxTrial.VBox17061.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17061.whole_ok BoxTrial.VBox17061.node_checks (by decide +kernel)
theorem marginK_17061 : BoxMarginAt BoxTrial.VBox17061.target (floorOfK 4000 17061 BoxTrial.VBox17061.target) :=
  boxMarginAt_mono marginAt_17061 (by decide +kernel)
open private BoxTrial.VBox17062.whole_ok BoxTrial.VBox17062.node_checks BoxTrial.VBox17062.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17062
/-- archive line 17062: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17062 : BoxMarginAt BoxTrial.VBox17062.target (77/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17062.whole_ok BoxTrial.VBox17062.node_checks (by decide +kernel)
theorem marginK_17062 : BoxMarginAt BoxTrial.VBox17062.target (floorOfK 4000 17062 BoxTrial.VBox17062.target) :=
  boxMarginAt_mono marginAt_17062 (by decide +kernel)
open private BoxTrial.VBox17064.whole_ok BoxTrial.VBox17064.node_checks BoxTrial.VBox17064.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17064
/-- archive line 17064: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17064 : BoxMarginAt BoxTrial.VBox17064.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox17064.whole_ok BoxTrial.VBox17064.node_checks (by decide +kernel)
theorem marginK_17064 : BoxMarginAt BoxTrial.VBox17064.target (floorOfK 4000 17064 BoxTrial.VBox17064.target) :=
  boxMarginAt_mono marginAt_17064 (by decide +kernel)
open private BoxTrial.VBox17065.whole_ok BoxTrial.VBox17065.node_checks BoxTrial.VBox17065.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17065
/-- archive line 17065: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17065 : BoxMarginAt BoxTrial.VBox17065.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17065.whole_ok BoxTrial.VBox17065.node_checks (by decide +kernel)
theorem marginK_17065 : BoxMarginAt BoxTrial.VBox17065.target (floorOfK 4000 17065 BoxTrial.VBox17065.target) :=
  boxMarginAt_mono marginAt_17065 (by decide +kernel)
open private BoxTrial.VBox17068.whole_ok BoxTrial.VBox17068.node_checks BoxTrial.VBox17068.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17068
/-- archive line 17068: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17068 : BoxMarginAt BoxTrial.VBox17068.target (19/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17068.whole_ok BoxTrial.VBox17068.node_checks (by decide +kernel)
theorem marginK_17068 : BoxMarginAt BoxTrial.VBox17068.target (floorOfK 4000 17068 BoxTrial.VBox17068.target) :=
  boxMarginAt_mono marginAt_17068 (by decide +kernel)
open private BoxTrial.VBox17069.whole_ok BoxTrial.VBox17069.node_checks BoxTrial.VBox17069.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17069
/-- archive line 17069: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17069 : BoxMarginAt BoxTrial.VBox17069.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17069.whole_ok BoxTrial.VBox17069.node_checks (by decide +kernel)
theorem marginK_17069 : BoxMarginAt BoxTrial.VBox17069.target (floorOfK 4000 17069 BoxTrial.VBox17069.target) :=
  boxMarginAt_mono marginAt_17069 (by decide +kernel)
open private BoxTrial.VBox17072.whole_ok BoxTrial.VBox17072.node_checks BoxTrial.VBox17072.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17072
/-- archive line 17072: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17072 : BoxMarginAt BoxTrial.VBox17072.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox17072.whole_ok BoxTrial.VBox17072.node_checks (by decide +kernel)
theorem marginK_17072 : BoxMarginAt BoxTrial.VBox17072.target (floorOfK 4000 17072 BoxTrial.VBox17072.target) :=
  boxMarginAt_mono marginAt_17072 (by decide +kernel)
open private BoxTrial.VBox17073.whole_ok BoxTrial.VBox17073.node_checks BoxTrial.VBox17073.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17073
/-- archive line 17073: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17073 : BoxMarginAt BoxTrial.VBox17073.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17073.whole_ok BoxTrial.VBox17073.node_checks (by decide +kernel)
theorem marginK_17073 : BoxMarginAt BoxTrial.VBox17073.target (floorOfK 4000 17073 BoxTrial.VBox17073.target) :=
  boxMarginAt_mono marginAt_17073 (by decide +kernel)
open private BoxTrial.VBox17075.whole_ok BoxTrial.VBox17075.node_checks BoxTrial.VBox17075.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17075
/-- archive line 17075: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17075 : BoxMarginAt BoxTrial.VBox17075.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17075.whole_ok BoxTrial.VBox17075.node_checks (by decide +kernel)
theorem marginK_17075 : BoxMarginAt BoxTrial.VBox17075.target (floorOfK 4000 17075 BoxTrial.VBox17075.target) :=
  boxMarginAt_mono marginAt_17075 (by decide +kernel)
open private BoxTrial.VBox17076.whole_ok BoxTrial.VBox17076.node_checks BoxTrial.VBox17076.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17076
/-- archive line 17076: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17076 : BoxMarginAt BoxTrial.VBox17076.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17076.whole_ok BoxTrial.VBox17076.node_checks (by decide +kernel)
theorem marginK_17076 : BoxMarginAt BoxTrial.VBox17076.target (floorOfK 4000 17076 BoxTrial.VBox17076.target) :=
  boxMarginAt_mono marginAt_17076 (by decide +kernel)
open private BoxTrial.VBox17082.whole_ok BoxTrial.VBox17082.node_checks BoxTrial.VBox17082.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17082
/-- archive line 17082: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17082 : BoxMarginAt BoxTrial.VBox17082.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17082.whole_ok BoxTrial.VBox17082.node_checks (by decide +kernel)
theorem marginK_17082 : BoxMarginAt BoxTrial.VBox17082.target (floorOfK 4000 17082 BoxTrial.VBox17082.target) :=
  boxMarginAt_mono marginAt_17082 (by decide +kernel)
open private BoxTrial.VBox17083.whole_ok BoxTrial.VBox17083.node_checks BoxTrial.VBox17083.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17083
/-- archive line 17083: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17083 : BoxMarginAt BoxTrial.VBox17083.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17083.whole_ok BoxTrial.VBox17083.node_checks (by decide +kernel)
theorem marginK_17083 : BoxMarginAt BoxTrial.VBox17083.target (floorOfK 4000 17083 BoxTrial.VBox17083.target) :=
  boxMarginAt_mono marginAt_17083 (by decide +kernel)
open private BoxTrial.VBox17085.whole_ok BoxTrial.VBox17085.node_checks BoxTrial.VBox17085.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17085
/-- archive line 17085: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17085 : BoxMarginAt BoxTrial.VBox17085.target (47/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17085.whole_ok BoxTrial.VBox17085.node_checks (by decide +kernel)
theorem marginK_17085 : BoxMarginAt BoxTrial.VBox17085.target (floorOfK 4000 17085 BoxTrial.VBox17085.target) :=
  boxMarginAt_mono marginAt_17085 (by decide +kernel)
open private BoxTrial.VBox17086.whole_ok BoxTrial.VBox17086.node_checks BoxTrial.VBox17086.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17086
/-- archive line 17086: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17086 : BoxMarginAt BoxTrial.VBox17086.target (89/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17086.whole_ok BoxTrial.VBox17086.node_checks (by decide +kernel)
theorem marginK_17086 : BoxMarginAt BoxTrial.VBox17086.target (floorOfK 4000 17086 BoxTrial.VBox17086.target) :=
  boxMarginAt_mono marginAt_17086 (by decide +kernel)
open private BoxTrial.VBox17090.whole_ok BoxTrial.VBox17090.node_checks BoxTrial.VBox17090.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17090
/-- archive line 17090: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17090 : BoxMarginAt BoxTrial.VBox17090.target (99/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17090.whole_ok BoxTrial.VBox17090.node_checks (by decide +kernel)
theorem marginK_17090 : BoxMarginAt BoxTrial.VBox17090.target (floorOfK 4000 17090 BoxTrial.VBox17090.target) :=
  boxMarginAt_mono marginAt_17090 (by decide +kernel)
open private BoxTrial.VBox17091.whole_ok BoxTrial.VBox17091.node_checks BoxTrial.VBox17091.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17091
/-- archive line 17091: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17091 : BoxMarginAt BoxTrial.VBox17091.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17091.whole_ok BoxTrial.VBox17091.node_checks (by decide +kernel)
theorem marginK_17091 : BoxMarginAt BoxTrial.VBox17091.target (floorOfK 4000 17091 BoxTrial.VBox17091.target) :=
  boxMarginAt_mono marginAt_17091 (by decide +kernel)
open private BoxTrial.VBox17093.whole_ok BoxTrial.VBox17093.node_checks BoxTrial.VBox17093.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17093
/-- archive line 17093: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17093 : BoxMarginAt BoxTrial.VBox17093.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17093.whole_ok BoxTrial.VBox17093.node_checks (by decide +kernel)
theorem marginK_17093 : BoxMarginAt BoxTrial.VBox17093.target (floorOfK 4000 17093 BoxTrial.VBox17093.target) :=
  boxMarginAt_mono marginAt_17093 (by decide +kernel)
open private BoxTrial.VBox17094.whole_ok BoxTrial.VBox17094.node_checks BoxTrial.VBox17094.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17094
/-- archive line 17094: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17094 : BoxMarginAt BoxTrial.VBox17094.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17094.whole_ok BoxTrial.VBox17094.node_checks (by decide +kernel)
theorem marginK_17094 : BoxMarginAt BoxTrial.VBox17094.target (floorOfK 4000 17094 BoxTrial.VBox17094.target) :=
  boxMarginAt_mono marginAt_17094 (by decide +kernel)
open private BoxTrial.VBox17097.whole_ok BoxTrial.VBox17097.node_checks BoxTrial.VBox17097.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17097
/-- archive line 17097: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17097 : BoxMarginAt BoxTrial.VBox17097.target (89/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17097.whole_ok BoxTrial.VBox17097.node_checks (by decide +kernel)
theorem marginK_17097 : BoxMarginAt BoxTrial.VBox17097.target (floorOfK 4000 17097 BoxTrial.VBox17097.target) :=
  boxMarginAt_mono marginAt_17097 (by decide +kernel)
open private BoxTrial.VBox17098.whole_ok BoxTrial.VBox17098.node_checks BoxTrial.VBox17098.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17098
/-- archive line 17098: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17098 : BoxMarginAt BoxTrial.VBox17098.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17098.whole_ok BoxTrial.VBox17098.node_checks (by decide +kernel)
theorem marginK_17098 : BoxMarginAt BoxTrial.VBox17098.target (floorOfK 4000 17098 BoxTrial.VBox17098.target) :=
  boxMarginAt_mono marginAt_17098 (by decide +kernel)
open private BoxTrial.VBox17100.whole_ok BoxTrial.VBox17100.node_checks BoxTrial.VBox17100.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17100
/-- archive line 17100: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17100 : BoxMarginAt BoxTrial.VBox17100.target (23/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17100.whole_ok BoxTrial.VBox17100.node_checks (by decide +kernel)
theorem marginK_17100 : BoxMarginAt BoxTrial.VBox17100.target (floorOfK 4000 17100 BoxTrial.VBox17100.target) :=
  boxMarginAt_mono marginAt_17100 (by decide +kernel)
open private BoxTrial.VBox17107.whole_ok BoxTrial.VBox17107.node_checks BoxTrial.VBox17107.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17107
/-- archive line 17107: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17107 : BoxMarginAt BoxTrial.VBox17107.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17107.whole_ok BoxTrial.VBox17107.node_checks (by decide +kernel)
theorem marginK_17107 : BoxMarginAt BoxTrial.VBox17107.target (floorOfK 4000 17107 BoxTrial.VBox17107.target) :=
  boxMarginAt_mono marginAt_17107 (by decide +kernel)
open private BoxTrial.VBox17108.whole_ok BoxTrial.VBox17108.node_checks BoxTrial.VBox17108.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17108
/-- archive line 17108: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17108 : BoxMarginAt BoxTrial.VBox17108.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17108.whole_ok BoxTrial.VBox17108.node_checks (by decide +kernel)
theorem marginK_17108 : BoxMarginAt BoxTrial.VBox17108.target (floorOfK 4000 17108 BoxTrial.VBox17108.target) :=
  boxMarginAt_mono marginAt_17108 (by decide +kernel)
open private BoxTrial.VBox17110.whole_ok BoxTrial.VBox17110.node_checks BoxTrial.VBox17110.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17110
/-- archive line 17110: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17110 : BoxMarginAt BoxTrial.VBox17110.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17110.whole_ok BoxTrial.VBox17110.node_checks (by decide +kernel)
theorem marginK_17110 : BoxMarginAt BoxTrial.VBox17110.target (floorOfK 4000 17110 BoxTrial.VBox17110.target) :=
  boxMarginAt_mono marginAt_17110 (by decide +kernel)
open private BoxTrial.VBox17111.whole_ok BoxTrial.VBox17111.node_checks BoxTrial.VBox17111.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17111
/-- archive line 17111: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17111 : BoxMarginAt BoxTrial.VBox17111.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17111.whole_ok BoxTrial.VBox17111.node_checks (by decide +kernel)
theorem marginK_17111 : BoxMarginAt BoxTrial.VBox17111.target (floorOfK 4000 17111 BoxTrial.VBox17111.target) :=
  boxMarginAt_mono marginAt_17111 (by decide +kernel)
open private BoxTrial.VBox17115.whole_ok BoxTrial.VBox17115.node_checks BoxTrial.VBox17115.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17115
/-- archive line 17115: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17115 : BoxMarginAt BoxTrial.VBox17115.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17115.whole_ok BoxTrial.VBox17115.node_checks (by decide +kernel)
theorem marginK_17115 : BoxMarginAt BoxTrial.VBox17115.target (floorOfK 4000 17115 BoxTrial.VBox17115.target) :=
  boxMarginAt_mono marginAt_17115 (by decide +kernel)
open private BoxTrial.VBox17120.whole_ok BoxTrial.VBox17120.node_checks BoxTrial.VBox17120.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17120
/-- archive line 17120: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17120 : BoxMarginAt BoxTrial.VBox17120.target (33/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17120.whole_ok BoxTrial.VBox17120.node_checks (by decide +kernel)
theorem marginK_17120 : BoxMarginAt BoxTrial.VBox17120.target (floorOfK 4000 17120 BoxTrial.VBox17120.target) :=
  boxMarginAt_mono marginAt_17120 (by decide +kernel)
open private BoxTrial.VBox17127.whole_ok BoxTrial.VBox17127.node_checks BoxTrial.VBox17127.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17127
/-- archive line 17127: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17127 : BoxMarginAt BoxTrial.VBox17127.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17127.whole_ok BoxTrial.VBox17127.node_checks (by decide +kernel)
theorem marginK_17127 : BoxMarginAt BoxTrial.VBox17127.target (floorOfK 4000 17127 BoxTrial.VBox17127.target) :=
  boxMarginAt_mono marginAt_17127 (by decide +kernel)
open private BoxTrial.VBox17132.whole_ok BoxTrial.VBox17132.node_checks BoxTrial.VBox17132.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17132
/-- archive line 17132: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17132 : BoxMarginAt BoxTrial.VBox17132.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17132.whole_ok BoxTrial.VBox17132.node_checks (by decide +kernel)
theorem marginK_17132 : BoxMarginAt BoxTrial.VBox17132.target (floorOfK 4000 17132 BoxTrial.VBox17132.target) :=
  boxMarginAt_mono marginAt_17132 (by decide +kernel)
open private BoxTrial.VBox17140.whole_ok BoxTrial.VBox17140.node_checks BoxTrial.VBox17140.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17140
/-- archive line 17140: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17140 : BoxMarginAt BoxTrial.VBox17140.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17140.whole_ok BoxTrial.VBox17140.node_checks (by decide +kernel)
theorem marginK_17140 : BoxMarginAt BoxTrial.VBox17140.target (floorOfK 4000 17140 BoxTrial.VBox17140.target) :=
  boxMarginAt_mono marginAt_17140 (by decide +kernel)
open private BoxTrial.VBox17141.whole_ok BoxTrial.VBox17141.node_checks BoxTrial.VBox17141.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17141
/-- archive line 17141: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17141 : BoxMarginAt BoxTrial.VBox17141.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17141.whole_ok BoxTrial.VBox17141.node_checks (by decide +kernel)
theorem marginK_17141 : BoxMarginAt BoxTrial.VBox17141.target (floorOfK 4000 17141 BoxTrial.VBox17141.target) :=
  boxMarginAt_mono marginAt_17141 (by decide +kernel)
open private BoxTrial.VBox17143.whole_ok BoxTrial.VBox17143.node_checks BoxTrial.VBox17143.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17143
/-- archive line 17143: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17143 : BoxMarginAt BoxTrial.VBox17143.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox17143.whole_ok BoxTrial.VBox17143.node_checks (by decide +kernel)
theorem marginK_17143 : BoxMarginAt BoxTrial.VBox17143.target (floorOfK 4000 17143 BoxTrial.VBox17143.target) :=
  boxMarginAt_mono marginAt_17143 (by decide +kernel)
end BoxTrial.VAt_c104
