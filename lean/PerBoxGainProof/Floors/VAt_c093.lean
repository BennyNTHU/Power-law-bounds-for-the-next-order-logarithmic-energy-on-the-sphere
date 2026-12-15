import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13945
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13946
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13949
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13950
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13952
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13958
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13960
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13967
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13968
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13970
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13971
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13974
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13980
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14008
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14013
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14036
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14037
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14039
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14041
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14042
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14045
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14046
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14048
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14050
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14051
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14057
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14058
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14060
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14061
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14068
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14071
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14081
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14087
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14088
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14097
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14098
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14100
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14104
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14105
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14107
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14121
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14122
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14124
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14128
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14138
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14161
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14164
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14168
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14172
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14173
namespace BoxTrial.VAt_c093
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox13945.whole_ok BoxTrial.VBox13945.node_checks BoxTrial.VBox13945.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13945
/-- archive line 13945: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13945 : BoxMarginAt BoxTrial.VBox13945.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13945.whole_ok BoxTrial.VBox13945.node_checks (by decide +kernel)
theorem marginK_13945 : BoxMarginAt BoxTrial.VBox13945.target (floorOfK 4000 13945 BoxTrial.VBox13945.target) :=
  boxMarginAt_mono marginAt_13945 (by decide +kernel)
open private BoxTrial.VBox13946.whole_ok BoxTrial.VBox13946.node_checks BoxTrial.VBox13946.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13946
/-- archive line 13946: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13946 : BoxMarginAt BoxTrial.VBox13946.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13946.whole_ok BoxTrial.VBox13946.node_checks (by decide +kernel)
theorem marginK_13946 : BoxMarginAt BoxTrial.VBox13946.target (floorOfK 4000 13946 BoxTrial.VBox13946.target) :=
  boxMarginAt_mono marginAt_13946 (by decide +kernel)
open private BoxTrial.VBox13949.whole_ok BoxTrial.VBox13949.node_checks BoxTrial.VBox13949.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13949
/-- archive line 13949: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13949 : BoxMarginAt BoxTrial.VBox13949.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13949.whole_ok BoxTrial.VBox13949.node_checks (by decide +kernel)
theorem marginK_13949 : BoxMarginAt BoxTrial.VBox13949.target (floorOfK 4000 13949 BoxTrial.VBox13949.target) :=
  boxMarginAt_mono marginAt_13949 (by decide +kernel)
open private BoxTrial.VBox13950.whole_ok BoxTrial.VBox13950.node_checks BoxTrial.VBox13950.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13950
/-- archive line 13950: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13950 : BoxMarginAt BoxTrial.VBox13950.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13950.whole_ok BoxTrial.VBox13950.node_checks (by decide +kernel)
theorem marginK_13950 : BoxMarginAt BoxTrial.VBox13950.target (floorOfK 4000 13950 BoxTrial.VBox13950.target) :=
  boxMarginAt_mono marginAt_13950 (by decide +kernel)
open private BoxTrial.VBox13952.whole_ok BoxTrial.VBox13952.node_checks BoxTrial.VBox13952.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13952
/-- archive line 13952: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13952 : BoxMarginAt BoxTrial.VBox13952.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13952.whole_ok BoxTrial.VBox13952.node_checks (by decide +kernel)
theorem marginK_13952 : BoxMarginAt BoxTrial.VBox13952.target (floorOfK 4000 13952 BoxTrial.VBox13952.target) :=
  boxMarginAt_mono marginAt_13952 (by decide +kernel)
open private BoxTrial.VBox13958.whole_ok BoxTrial.VBox13958.node_checks BoxTrial.VBox13958.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13958
/-- archive line 13958: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13958 : BoxMarginAt BoxTrial.VBox13958.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13958.whole_ok BoxTrial.VBox13958.node_checks (by decide +kernel)
theorem marginK_13958 : BoxMarginAt BoxTrial.VBox13958.target (floorOfK 4000 13958 BoxTrial.VBox13958.target) :=
  boxMarginAt_mono marginAt_13958 (by decide +kernel)
open private BoxTrial.VBox13960.whole_ok BoxTrial.VBox13960.node_checks BoxTrial.VBox13960.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13960
/-- archive line 13960: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13960 : BoxMarginAt BoxTrial.VBox13960.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13960.whole_ok BoxTrial.VBox13960.node_checks (by decide +kernel)
theorem marginK_13960 : BoxMarginAt BoxTrial.VBox13960.target (floorOfK 4000 13960 BoxTrial.VBox13960.target) :=
  boxMarginAt_mono marginAt_13960 (by decide +kernel)
open private BoxTrial.VBox13967.whole_ok BoxTrial.VBox13967.node_checks BoxTrial.VBox13967.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13967
/-- archive line 13967: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13967 : BoxMarginAt BoxTrial.VBox13967.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13967.whole_ok BoxTrial.VBox13967.node_checks (by decide +kernel)
theorem marginK_13967 : BoxMarginAt BoxTrial.VBox13967.target (floorOfK 4000 13967 BoxTrial.VBox13967.target) :=
  boxMarginAt_mono marginAt_13967 (by decide +kernel)
open private BoxTrial.VBox13968.whole_ok BoxTrial.VBox13968.node_checks BoxTrial.VBox13968.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13968
/-- archive line 13968: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13968 : BoxMarginAt BoxTrial.VBox13968.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13968.whole_ok BoxTrial.VBox13968.node_checks (by decide +kernel)
theorem marginK_13968 : BoxMarginAt BoxTrial.VBox13968.target (floorOfK 4000 13968 BoxTrial.VBox13968.target) :=
  boxMarginAt_mono marginAt_13968 (by decide +kernel)
open private BoxTrial.VBox13970.whole_ok BoxTrial.VBox13970.node_checks BoxTrial.VBox13970.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13970
/-- archive line 13970: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13970 : BoxMarginAt BoxTrial.VBox13970.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13970.whole_ok BoxTrial.VBox13970.node_checks (by decide +kernel)
theorem marginK_13970 : BoxMarginAt BoxTrial.VBox13970.target (floorOfK 4000 13970 BoxTrial.VBox13970.target) :=
  boxMarginAt_mono marginAt_13970 (by decide +kernel)
open private BoxTrial.VBox13971.whole_ok BoxTrial.VBox13971.node_checks BoxTrial.VBox13971.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13971
/-- archive line 13971: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13971 : BoxMarginAt BoxTrial.VBox13971.target (33/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13971.whole_ok BoxTrial.VBox13971.node_checks (by decide +kernel)
theorem marginK_13971 : BoxMarginAt BoxTrial.VBox13971.target (floorOfK 4000 13971 BoxTrial.VBox13971.target) :=
  boxMarginAt_mono marginAt_13971 (by decide +kernel)
open private BoxTrial.VBox13974.whole_ok BoxTrial.VBox13974.node_checks BoxTrial.VBox13974.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13974
/-- archive line 13974: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13974 : BoxMarginAt BoxTrial.VBox13974.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13974.whole_ok BoxTrial.VBox13974.node_checks (by decide +kernel)
theorem marginK_13974 : BoxMarginAt BoxTrial.VBox13974.target (floorOfK 4000 13974 BoxTrial.VBox13974.target) :=
  boxMarginAt_mono marginAt_13974 (by decide +kernel)
open private BoxTrial.VBox13980.whole_ok BoxTrial.VBox13980.node_checks BoxTrial.VBox13980.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13980
/-- archive line 13980: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13980 : BoxMarginAt BoxTrial.VBox13980.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13980.whole_ok BoxTrial.VBox13980.node_checks (by decide +kernel)
theorem marginK_13980 : BoxMarginAt BoxTrial.VBox13980.target (floorOfK 4000 13980 BoxTrial.VBox13980.target) :=
  boxMarginAt_mono marginAt_13980 (by decide +kernel)
open private BoxTrial.VBox14008.whole_ok BoxTrial.VBox14008.node_checks BoxTrial.VBox14008.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14008
/-- archive line 14008: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14008 : BoxMarginAt BoxTrial.VBox14008.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14008.whole_ok BoxTrial.VBox14008.node_checks (by decide +kernel)
theorem marginK_14008 : BoxMarginAt BoxTrial.VBox14008.target (floorOfK 4000 14008 BoxTrial.VBox14008.target) :=
  boxMarginAt_mono marginAt_14008 (by decide +kernel)
open private BoxTrial.VBox14013.whole_ok BoxTrial.VBox14013.node_checks BoxTrial.VBox14013.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14013
/-- archive line 14013: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14013 : BoxMarginAt BoxTrial.VBox14013.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14013.whole_ok BoxTrial.VBox14013.node_checks (by decide +kernel)
theorem marginK_14013 : BoxMarginAt BoxTrial.VBox14013.target (floorOfK 4000 14013 BoxTrial.VBox14013.target) :=
  boxMarginAt_mono marginAt_14013 (by decide +kernel)
open private BoxTrial.VBox14036.whole_ok BoxTrial.VBox14036.node_checks BoxTrial.VBox14036.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14036
/-- archive line 14036: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14036 : BoxMarginAt BoxTrial.VBox14036.target (47/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14036.whole_ok BoxTrial.VBox14036.node_checks (by decide +kernel)
theorem marginK_14036 : BoxMarginAt BoxTrial.VBox14036.target (floorOfK 4000 14036 BoxTrial.VBox14036.target) :=
  boxMarginAt_mono marginAt_14036 (by decide +kernel)
open private BoxTrial.VBox14037.whole_ok BoxTrial.VBox14037.node_checks BoxTrial.VBox14037.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14037
/-- archive line 14037: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14037 : BoxMarginAt BoxTrial.VBox14037.target (77/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14037.whole_ok BoxTrial.VBox14037.node_checks (by decide +kernel)
theorem marginK_14037 : BoxMarginAt BoxTrial.VBox14037.target (floorOfK 4000 14037 BoxTrial.VBox14037.target) :=
  boxMarginAt_mono marginAt_14037 (by decide +kernel)
open private BoxTrial.VBox14039.whole_ok BoxTrial.VBox14039.node_checks BoxTrial.VBox14039.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14039
/-- archive line 14039: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14039 : BoxMarginAt BoxTrial.VBox14039.target (99/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14039.whole_ok BoxTrial.VBox14039.node_checks (by decide +kernel)
theorem marginK_14039 : BoxMarginAt BoxTrial.VBox14039.target (floorOfK 4000 14039 BoxTrial.VBox14039.target) :=
  boxMarginAt_mono marginAt_14039 (by decide +kernel)
open private BoxTrial.VBox14041.whole_ok BoxTrial.VBox14041.node_checks BoxTrial.VBox14041.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14041
/-- archive line 14041: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14041 : BoxMarginAt BoxTrial.VBox14041.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14041.whole_ok BoxTrial.VBox14041.node_checks (by decide +kernel)
theorem marginK_14041 : BoxMarginAt BoxTrial.VBox14041.target (floorOfK 4000 14041 BoxTrial.VBox14041.target) :=
  boxMarginAt_mono marginAt_14041 (by decide +kernel)
open private BoxTrial.VBox14042.whole_ok BoxTrial.VBox14042.node_checks BoxTrial.VBox14042.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14042
/-- archive line 14042: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14042 : BoxMarginAt BoxTrial.VBox14042.target (89/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14042.whole_ok BoxTrial.VBox14042.node_checks (by decide +kernel)
theorem marginK_14042 : BoxMarginAt BoxTrial.VBox14042.target (floorOfK 4000 14042 BoxTrial.VBox14042.target) :=
  boxMarginAt_mono marginAt_14042 (by decide +kernel)
open private BoxTrial.VBox14045.whole_ok BoxTrial.VBox14045.node_checks BoxTrial.VBox14045.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14045
/-- archive line 14045: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14045 : BoxMarginAt BoxTrial.VBox14045.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14045.whole_ok BoxTrial.VBox14045.node_checks (by decide +kernel)
theorem marginK_14045 : BoxMarginAt BoxTrial.VBox14045.target (floorOfK 4000 14045 BoxTrial.VBox14045.target) :=
  boxMarginAt_mono marginAt_14045 (by decide +kernel)
open private BoxTrial.VBox14046.whole_ok BoxTrial.VBox14046.node_checks BoxTrial.VBox14046.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14046
/-- archive line 14046: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14046 : BoxMarginAt BoxTrial.VBox14046.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14046.whole_ok BoxTrial.VBox14046.node_checks (by decide +kernel)
theorem marginK_14046 : BoxMarginAt BoxTrial.VBox14046.target (floorOfK 4000 14046 BoxTrial.VBox14046.target) :=
  boxMarginAt_mono marginAt_14046 (by decide +kernel)
open private BoxTrial.VBox14048.whole_ok BoxTrial.VBox14048.node_checks BoxTrial.VBox14048.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14048
/-- archive line 14048: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14048 : BoxMarginAt BoxTrial.VBox14048.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14048.whole_ok BoxTrial.VBox14048.node_checks (by decide +kernel)
theorem marginK_14048 : BoxMarginAt BoxTrial.VBox14048.target (floorOfK 4000 14048 BoxTrial.VBox14048.target) :=
  boxMarginAt_mono marginAt_14048 (by decide +kernel)
open private BoxTrial.VBox14050.whole_ok BoxTrial.VBox14050.node_checks BoxTrial.VBox14050.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14050
/-- archive line 14050: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14050 : BoxMarginAt BoxTrial.VBox14050.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14050.whole_ok BoxTrial.VBox14050.node_checks (by decide +kernel)
theorem marginK_14050 : BoxMarginAt BoxTrial.VBox14050.target (floorOfK 4000 14050 BoxTrial.VBox14050.target) :=
  boxMarginAt_mono marginAt_14050 (by decide +kernel)
open private BoxTrial.VBox14051.whole_ok BoxTrial.VBox14051.node_checks BoxTrial.VBox14051.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14051
/-- archive line 14051: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14051 : BoxMarginAt BoxTrial.VBox14051.target (23/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14051.whole_ok BoxTrial.VBox14051.node_checks (by decide +kernel)
theorem marginK_14051 : BoxMarginAt BoxTrial.VBox14051.target (floorOfK 4000 14051 BoxTrial.VBox14051.target) :=
  boxMarginAt_mono marginAt_14051 (by decide +kernel)
open private BoxTrial.VBox14057.whole_ok BoxTrial.VBox14057.node_checks BoxTrial.VBox14057.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14057
/-- archive line 14057: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14057 : BoxMarginAt BoxTrial.VBox14057.target (63/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14057.whole_ok BoxTrial.VBox14057.node_checks (by decide +kernel)
theorem marginK_14057 : BoxMarginAt BoxTrial.VBox14057.target (floorOfK 4000 14057 BoxTrial.VBox14057.target) :=
  boxMarginAt_mono marginAt_14057 (by decide +kernel)
open private BoxTrial.VBox14058.whole_ok BoxTrial.VBox14058.node_checks BoxTrial.VBox14058.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14058
/-- archive line 14058: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14058 : BoxMarginAt BoxTrial.VBox14058.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14058.whole_ok BoxTrial.VBox14058.node_checks (by decide +kernel)
theorem marginK_14058 : BoxMarginAt BoxTrial.VBox14058.target (floorOfK 4000 14058 BoxTrial.VBox14058.target) :=
  boxMarginAt_mono marginAt_14058 (by decide +kernel)
open private BoxTrial.VBox14060.whole_ok BoxTrial.VBox14060.node_checks BoxTrial.VBox14060.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14060
/-- archive line 14060: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14060 : BoxMarginAt BoxTrial.VBox14060.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14060.whole_ok BoxTrial.VBox14060.node_checks (by decide +kernel)
theorem marginK_14060 : BoxMarginAt BoxTrial.VBox14060.target (floorOfK 4000 14060 BoxTrial.VBox14060.target) :=
  boxMarginAt_mono marginAt_14060 (by decide +kernel)
open private BoxTrial.VBox14061.whole_ok BoxTrial.VBox14061.node_checks BoxTrial.VBox14061.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14061
/-- archive line 14061: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14061 : BoxMarginAt BoxTrial.VBox14061.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14061.whole_ok BoxTrial.VBox14061.node_checks (by decide +kernel)
theorem marginK_14061 : BoxMarginAt BoxTrial.VBox14061.target (floorOfK 4000 14061 BoxTrial.VBox14061.target) :=
  boxMarginAt_mono marginAt_14061 (by decide +kernel)
open private BoxTrial.VBox14068.whole_ok BoxTrial.VBox14068.node_checks BoxTrial.VBox14068.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14068
/-- archive line 14068: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14068 : BoxMarginAt BoxTrial.VBox14068.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14068.whole_ok BoxTrial.VBox14068.node_checks (by decide +kernel)
theorem marginK_14068 : BoxMarginAt BoxTrial.VBox14068.target (floorOfK 4000 14068 BoxTrial.VBox14068.target) :=
  boxMarginAt_mono marginAt_14068 (by decide +kernel)
open private BoxTrial.VBox14071.whole_ok BoxTrial.VBox14071.node_checks BoxTrial.VBox14071.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14071
/-- archive line 14071: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14071 : BoxMarginAt BoxTrial.VBox14071.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14071.whole_ok BoxTrial.VBox14071.node_checks (by decide +kernel)
theorem marginK_14071 : BoxMarginAt BoxTrial.VBox14071.target (floorOfK 4000 14071 BoxTrial.VBox14071.target) :=
  boxMarginAt_mono marginAt_14071 (by decide +kernel)
open private BoxTrial.VBox14081.whole_ok BoxTrial.VBox14081.node_checks BoxTrial.VBox14081.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14081
/-- archive line 14081: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14081 : BoxMarginAt BoxTrial.VBox14081.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14081.whole_ok BoxTrial.VBox14081.node_checks (by decide +kernel)
theorem marginK_14081 : BoxMarginAt BoxTrial.VBox14081.target (floorOfK 4000 14081 BoxTrial.VBox14081.target) :=
  boxMarginAt_mono marginAt_14081 (by decide +kernel)
open private BoxTrial.VBox14087.whole_ok BoxTrial.VBox14087.node_checks BoxTrial.VBox14087.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14087
/-- archive line 14087: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14087 : BoxMarginAt BoxTrial.VBox14087.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14087.whole_ok BoxTrial.VBox14087.node_checks (by decide +kernel)
theorem marginK_14087 : BoxMarginAt BoxTrial.VBox14087.target (floorOfK 4000 14087 BoxTrial.VBox14087.target) :=
  boxMarginAt_mono marginAt_14087 (by decide +kernel)
open private BoxTrial.VBox14088.whole_ok BoxTrial.VBox14088.node_checks BoxTrial.VBox14088.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14088
/-- archive line 14088: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14088 : BoxMarginAt BoxTrial.VBox14088.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14088.whole_ok BoxTrial.VBox14088.node_checks (by decide +kernel)
theorem marginK_14088 : BoxMarginAt BoxTrial.VBox14088.target (floorOfK 4000 14088 BoxTrial.VBox14088.target) :=
  boxMarginAt_mono marginAt_14088 (by decide +kernel)
open private BoxTrial.VBox14097.whole_ok BoxTrial.VBox14097.node_checks BoxTrial.VBox14097.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14097
/-- archive line 14097: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14097 : BoxMarginAt BoxTrial.VBox14097.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14097.whole_ok BoxTrial.VBox14097.node_checks (by decide +kernel)
theorem marginK_14097 : BoxMarginAt BoxTrial.VBox14097.target (floorOfK 4000 14097 BoxTrial.VBox14097.target) :=
  boxMarginAt_mono marginAt_14097 (by decide +kernel)
open private BoxTrial.VBox14098.whole_ok BoxTrial.VBox14098.node_checks BoxTrial.VBox14098.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14098
/-- archive line 14098: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14098 : BoxMarginAt BoxTrial.VBox14098.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox14098.whole_ok BoxTrial.VBox14098.node_checks (by decide +kernel)
theorem marginK_14098 : BoxMarginAt BoxTrial.VBox14098.target (floorOfK 4000 14098 BoxTrial.VBox14098.target) :=
  boxMarginAt_mono marginAt_14098 (by decide +kernel)
open private BoxTrial.VBox14100.whole_ok BoxTrial.VBox14100.node_checks BoxTrial.VBox14100.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14100
/-- archive line 14100: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14100 : BoxMarginAt BoxTrial.VBox14100.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14100.whole_ok BoxTrial.VBox14100.node_checks (by decide +kernel)
theorem marginK_14100 : BoxMarginAt BoxTrial.VBox14100.target (floorOfK 4000 14100 BoxTrial.VBox14100.target) :=
  boxMarginAt_mono marginAt_14100 (by decide +kernel)
open private BoxTrial.VBox14104.whole_ok BoxTrial.VBox14104.node_checks BoxTrial.VBox14104.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14104
/-- archive line 14104: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14104 : BoxMarginAt BoxTrial.VBox14104.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14104.whole_ok BoxTrial.VBox14104.node_checks (by decide +kernel)
theorem marginK_14104 : BoxMarginAt BoxTrial.VBox14104.target (floorOfK 4000 14104 BoxTrial.VBox14104.target) :=
  boxMarginAt_mono marginAt_14104 (by decide +kernel)
open private BoxTrial.VBox14105.whole_ok BoxTrial.VBox14105.node_checks BoxTrial.VBox14105.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14105
/-- archive line 14105: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14105 : BoxMarginAt BoxTrial.VBox14105.target (23/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14105.whole_ok BoxTrial.VBox14105.node_checks (by decide +kernel)
theorem marginK_14105 : BoxMarginAt BoxTrial.VBox14105.target (floorOfK 4000 14105 BoxTrial.VBox14105.target) :=
  boxMarginAt_mono marginAt_14105 (by decide +kernel)
open private BoxTrial.VBox14107.whole_ok BoxTrial.VBox14107.node_checks BoxTrial.VBox14107.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14107
/-- archive line 14107: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14107 : BoxMarginAt BoxTrial.VBox14107.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14107.whole_ok BoxTrial.VBox14107.node_checks (by decide +kernel)
theorem marginK_14107 : BoxMarginAt BoxTrial.VBox14107.target (floorOfK 4000 14107 BoxTrial.VBox14107.target) :=
  boxMarginAt_mono marginAt_14107 (by decide +kernel)
open private BoxTrial.VBox14121.whole_ok BoxTrial.VBox14121.node_checks BoxTrial.VBox14121.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14121
/-- archive line 14121: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14121 : BoxMarginAt BoxTrial.VBox14121.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14121.whole_ok BoxTrial.VBox14121.node_checks (by decide +kernel)
theorem marginK_14121 : BoxMarginAt BoxTrial.VBox14121.target (floorOfK 4000 14121 BoxTrial.VBox14121.target) :=
  boxMarginAt_mono marginAt_14121 (by decide +kernel)
open private BoxTrial.VBox14122.whole_ok BoxTrial.VBox14122.node_checks BoxTrial.VBox14122.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14122
/-- archive line 14122: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14122 : BoxMarginAt BoxTrial.VBox14122.target (47/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14122.whole_ok BoxTrial.VBox14122.node_checks (by decide +kernel)
theorem marginK_14122 : BoxMarginAt BoxTrial.VBox14122.target (floorOfK 4000 14122 BoxTrial.VBox14122.target) :=
  boxMarginAt_mono marginAt_14122 (by decide +kernel)
open private BoxTrial.VBox14124.whole_ok BoxTrial.VBox14124.node_checks BoxTrial.VBox14124.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14124
/-- archive line 14124: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14124 : BoxMarginAt BoxTrial.VBox14124.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14124.whole_ok BoxTrial.VBox14124.node_checks (by decide +kernel)
theorem marginK_14124 : BoxMarginAt BoxTrial.VBox14124.target (floorOfK 4000 14124 BoxTrial.VBox14124.target) :=
  boxMarginAt_mono marginAt_14124 (by decide +kernel)
open private BoxTrial.VBox14128.whole_ok BoxTrial.VBox14128.node_checks BoxTrial.VBox14128.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14128
/-- archive line 14128: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14128 : BoxMarginAt BoxTrial.VBox14128.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14128.whole_ok BoxTrial.VBox14128.node_checks (by decide +kernel)
theorem marginK_14128 : BoxMarginAt BoxTrial.VBox14128.target (floorOfK 4000 14128 BoxTrial.VBox14128.target) :=
  boxMarginAt_mono marginAt_14128 (by decide +kernel)
open private BoxTrial.VBox14138.whole_ok BoxTrial.VBox14138.node_checks BoxTrial.VBox14138.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14138
/-- archive line 14138: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14138 : BoxMarginAt BoxTrial.VBox14138.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14138.whole_ok BoxTrial.VBox14138.node_checks (by decide +kernel)
theorem marginK_14138 : BoxMarginAt BoxTrial.VBox14138.target (floorOfK 4000 14138 BoxTrial.VBox14138.target) :=
  boxMarginAt_mono marginAt_14138 (by decide +kernel)
open private BoxTrial.VBox14161.whole_ok BoxTrial.VBox14161.node_checks BoxTrial.VBox14161.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14161
/-- archive line 14161: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14161 : BoxMarginAt BoxTrial.VBox14161.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox14161.whole_ok BoxTrial.VBox14161.node_checks (by decide +kernel)
theorem marginK_14161 : BoxMarginAt BoxTrial.VBox14161.target (floorOfK 4000 14161 BoxTrial.VBox14161.target) :=
  boxMarginAt_mono marginAt_14161 (by decide +kernel)
open private BoxTrial.VBox14164.whole_ok BoxTrial.VBox14164.node_checks BoxTrial.VBox14164.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14164
/-- archive line 14164: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14164 : BoxMarginAt BoxTrial.VBox14164.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox14164.whole_ok BoxTrial.VBox14164.node_checks (by decide +kernel)
theorem marginK_14164 : BoxMarginAt BoxTrial.VBox14164.target (floorOfK 4000 14164 BoxTrial.VBox14164.target) :=
  boxMarginAt_mono marginAt_14164 (by decide +kernel)
open private BoxTrial.VBox14168.whole_ok BoxTrial.VBox14168.node_checks BoxTrial.VBox14168.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14168
/-- archive line 14168: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14168 : BoxMarginAt BoxTrial.VBox14168.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14168.whole_ok BoxTrial.VBox14168.node_checks (by decide +kernel)
theorem marginK_14168 : BoxMarginAt BoxTrial.VBox14168.target (floorOfK 4000 14168 BoxTrial.VBox14168.target) :=
  boxMarginAt_mono marginAt_14168 (by decide +kernel)
open private BoxTrial.VBox14172.whole_ok BoxTrial.VBox14172.node_checks BoxTrial.VBox14172.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14172
/-- archive line 14172: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14172 : BoxMarginAt BoxTrial.VBox14172.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14172.whole_ok BoxTrial.VBox14172.node_checks (by decide +kernel)
theorem marginK_14172 : BoxMarginAt BoxTrial.VBox14172.target (floorOfK 4000 14172 BoxTrial.VBox14172.target) :=
  boxMarginAt_mono marginAt_14172 (by decide +kernel)
open private BoxTrial.VBox14173.whole_ok BoxTrial.VBox14173.node_checks BoxTrial.VBox14173.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14173
/-- archive line 14173: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14173 : BoxMarginAt BoxTrial.VBox14173.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14173.whole_ok BoxTrial.VBox14173.node_checks (by decide +kernel)
theorem marginK_14173 : BoxMarginAt BoxTrial.VBox14173.target (floorOfK 4000 14173 BoxTrial.VBox14173.target) :=
  boxMarginAt_mono marginAt_14173 (by decide +kernel)
end BoxTrial.VAt_c093
