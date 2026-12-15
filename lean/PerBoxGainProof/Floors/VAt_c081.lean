import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11978
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11979
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11983
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11984
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11987
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11988
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11990
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11991
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11995
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11996
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11998
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11999
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12002
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12005
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12012
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12013
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12015
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12016
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12019
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12020
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12022
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12023
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12027
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12028
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12030
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12032
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12033
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12036
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12037
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12040
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12041
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12044
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12045
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12047
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12048
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12053
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12054
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12056
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12058
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12059
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12062
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12063
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12065
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12067
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12069
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12070
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12075
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12076
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12079
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12080
namespace BoxTrial.VAt_c081
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox11978.whole_ok BoxTrial.VBox11978.node_checks BoxTrial.VBox11978.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11978
/-- archive line 11978: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11978 : BoxMarginAt BoxTrial.VBox11978.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11978.whole_ok BoxTrial.VBox11978.node_checks (by decide +kernel)
theorem marginK_11978 : BoxMarginAt BoxTrial.VBox11978.target (floorOfK 4000 11978 BoxTrial.VBox11978.target) :=
  boxMarginAt_mono marginAt_11978 (by decide +kernel)
open private BoxTrial.VBox11979.whole_ok BoxTrial.VBox11979.node_checks BoxTrial.VBox11979.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11979
/-- archive line 11979: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11979 : BoxMarginAt BoxTrial.VBox11979.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11979.whole_ok BoxTrial.VBox11979.node_checks (by decide +kernel)
theorem marginK_11979 : BoxMarginAt BoxTrial.VBox11979.target (floorOfK 4000 11979 BoxTrial.VBox11979.target) :=
  boxMarginAt_mono marginAt_11979 (by decide +kernel)
open private BoxTrial.VBox11983.whole_ok BoxTrial.VBox11983.node_checks BoxTrial.VBox11983.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11983
/-- archive line 11983: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11983 : BoxMarginAt BoxTrial.VBox11983.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11983.whole_ok BoxTrial.VBox11983.node_checks (by decide +kernel)
theorem marginK_11983 : BoxMarginAt BoxTrial.VBox11983.target (floorOfK 4000 11983 BoxTrial.VBox11983.target) :=
  boxMarginAt_mono marginAt_11983 (by decide +kernel)
open private BoxTrial.VBox11984.whole_ok BoxTrial.VBox11984.node_checks BoxTrial.VBox11984.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11984
/-- archive line 11984: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11984 : BoxMarginAt BoxTrial.VBox11984.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11984.whole_ok BoxTrial.VBox11984.node_checks (by decide +kernel)
theorem marginK_11984 : BoxMarginAt BoxTrial.VBox11984.target (floorOfK 4000 11984 BoxTrial.VBox11984.target) :=
  boxMarginAt_mono marginAt_11984 (by decide +kernel)
open private BoxTrial.VBox11987.whole_ok BoxTrial.VBox11987.node_checks BoxTrial.VBox11987.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11987
/-- archive line 11987: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11987 : BoxMarginAt BoxTrial.VBox11987.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11987.whole_ok BoxTrial.VBox11987.node_checks (by decide +kernel)
theorem marginK_11987 : BoxMarginAt BoxTrial.VBox11987.target (floorOfK 4000 11987 BoxTrial.VBox11987.target) :=
  boxMarginAt_mono marginAt_11987 (by decide +kernel)
open private BoxTrial.VBox11988.whole_ok BoxTrial.VBox11988.node_checks BoxTrial.VBox11988.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11988
/-- archive line 11988: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11988 : BoxMarginAt BoxTrial.VBox11988.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11988.whole_ok BoxTrial.VBox11988.node_checks (by decide +kernel)
theorem marginK_11988 : BoxMarginAt BoxTrial.VBox11988.target (floorOfK 4000 11988 BoxTrial.VBox11988.target) :=
  boxMarginAt_mono marginAt_11988 (by decide +kernel)
open private BoxTrial.VBox11990.whole_ok BoxTrial.VBox11990.node_checks BoxTrial.VBox11990.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11990
/-- archive line 11990: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11990 : BoxMarginAt BoxTrial.VBox11990.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11990.whole_ok BoxTrial.VBox11990.node_checks (by decide +kernel)
theorem marginK_11990 : BoxMarginAt BoxTrial.VBox11990.target (floorOfK 4000 11990 BoxTrial.VBox11990.target) :=
  boxMarginAt_mono marginAt_11990 (by decide +kernel)
open private BoxTrial.VBox11991.whole_ok BoxTrial.VBox11991.node_checks BoxTrial.VBox11991.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11991
/-- archive line 11991: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11991 : BoxMarginAt BoxTrial.VBox11991.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11991.whole_ok BoxTrial.VBox11991.node_checks (by decide +kernel)
theorem marginK_11991 : BoxMarginAt BoxTrial.VBox11991.target (floorOfK 4000 11991 BoxTrial.VBox11991.target) :=
  boxMarginAt_mono marginAt_11991 (by decide +kernel)
open private BoxTrial.VBox11995.whole_ok BoxTrial.VBox11995.node_checks BoxTrial.VBox11995.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11995
/-- archive line 11995: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11995 : BoxMarginAt BoxTrial.VBox11995.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11995.whole_ok BoxTrial.VBox11995.node_checks (by decide +kernel)
theorem marginK_11995 : BoxMarginAt BoxTrial.VBox11995.target (floorOfK 4000 11995 BoxTrial.VBox11995.target) :=
  boxMarginAt_mono marginAt_11995 (by decide +kernel)
open private BoxTrial.VBox11996.whole_ok BoxTrial.VBox11996.node_checks BoxTrial.VBox11996.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11996
/-- archive line 11996: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11996 : BoxMarginAt BoxTrial.VBox11996.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11996.whole_ok BoxTrial.VBox11996.node_checks (by decide +kernel)
theorem marginK_11996 : BoxMarginAt BoxTrial.VBox11996.target (floorOfK 4000 11996 BoxTrial.VBox11996.target) :=
  boxMarginAt_mono marginAt_11996 (by decide +kernel)
open private BoxTrial.VBox11998.whole_ok BoxTrial.VBox11998.node_checks BoxTrial.VBox11998.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11998
/-- archive line 11998: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11998 : BoxMarginAt BoxTrial.VBox11998.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11998.whole_ok BoxTrial.VBox11998.node_checks (by decide +kernel)
theorem marginK_11998 : BoxMarginAt BoxTrial.VBox11998.target (floorOfK 4000 11998 BoxTrial.VBox11998.target) :=
  boxMarginAt_mono marginAt_11998 (by decide +kernel)
open private BoxTrial.VBox11999.whole_ok BoxTrial.VBox11999.node_checks BoxTrial.VBox11999.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11999
/-- archive line 11999: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11999 : BoxMarginAt BoxTrial.VBox11999.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11999.whole_ok BoxTrial.VBox11999.node_checks (by decide +kernel)
theorem marginK_11999 : BoxMarginAt BoxTrial.VBox11999.target (floorOfK 4000 11999 BoxTrial.VBox11999.target) :=
  boxMarginAt_mono marginAt_11999 (by decide +kernel)
open private BoxTrial.VBox12002.whole_ok BoxTrial.VBox12002.node_checks BoxTrial.VBox12002.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12002
/-- archive line 12002: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12002 : BoxMarginAt BoxTrial.VBox12002.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12002.whole_ok BoxTrial.VBox12002.node_checks (by decide +kernel)
theorem marginK_12002 : BoxMarginAt BoxTrial.VBox12002.target (floorOfK 4000 12002 BoxTrial.VBox12002.target) :=
  boxMarginAt_mono marginAt_12002 (by decide +kernel)
open private BoxTrial.VBox12005.whole_ok BoxTrial.VBox12005.node_checks BoxTrial.VBox12005.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12005
/-- archive line 12005: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12005 : BoxMarginAt BoxTrial.VBox12005.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12005.whole_ok BoxTrial.VBox12005.node_checks (by decide +kernel)
theorem marginK_12005 : BoxMarginAt BoxTrial.VBox12005.target (floorOfK 4000 12005 BoxTrial.VBox12005.target) :=
  boxMarginAt_mono marginAt_12005 (by decide +kernel)
open private BoxTrial.VBox12012.whole_ok BoxTrial.VBox12012.node_checks BoxTrial.VBox12012.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12012
/-- archive line 12012: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12012 : BoxMarginAt BoxTrial.VBox12012.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12012.whole_ok BoxTrial.VBox12012.node_checks (by decide +kernel)
theorem marginK_12012 : BoxMarginAt BoxTrial.VBox12012.target (floorOfK 4000 12012 BoxTrial.VBox12012.target) :=
  boxMarginAt_mono marginAt_12012 (by decide +kernel)
open private BoxTrial.VBox12013.whole_ok BoxTrial.VBox12013.node_checks BoxTrial.VBox12013.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12013
/-- archive line 12013: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12013 : BoxMarginAt BoxTrial.VBox12013.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12013.whole_ok BoxTrial.VBox12013.node_checks (by decide +kernel)
theorem marginK_12013 : BoxMarginAt BoxTrial.VBox12013.target (floorOfK 4000 12013 BoxTrial.VBox12013.target) :=
  boxMarginAt_mono marginAt_12013 (by decide +kernel)
open private BoxTrial.VBox12015.whole_ok BoxTrial.VBox12015.node_checks BoxTrial.VBox12015.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12015
/-- archive line 12015: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12015 : BoxMarginAt BoxTrial.VBox12015.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12015.whole_ok BoxTrial.VBox12015.node_checks (by decide +kernel)
theorem marginK_12015 : BoxMarginAt BoxTrial.VBox12015.target (floorOfK 4000 12015 BoxTrial.VBox12015.target) :=
  boxMarginAt_mono marginAt_12015 (by decide +kernel)
open private BoxTrial.VBox12016.whole_ok BoxTrial.VBox12016.node_checks BoxTrial.VBox12016.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12016
/-- archive line 12016: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12016 : BoxMarginAt BoxTrial.VBox12016.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12016.whole_ok BoxTrial.VBox12016.node_checks (by decide +kernel)
theorem marginK_12016 : BoxMarginAt BoxTrial.VBox12016.target (floorOfK 4000 12016 BoxTrial.VBox12016.target) :=
  boxMarginAt_mono marginAt_12016 (by decide +kernel)
open private BoxTrial.VBox12019.whole_ok BoxTrial.VBox12019.node_checks BoxTrial.VBox12019.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12019
/-- archive line 12019: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12019 : BoxMarginAt BoxTrial.VBox12019.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12019.whole_ok BoxTrial.VBox12019.node_checks (by decide +kernel)
theorem marginK_12019 : BoxMarginAt BoxTrial.VBox12019.target (floorOfK 4000 12019 BoxTrial.VBox12019.target) :=
  boxMarginAt_mono marginAt_12019 (by decide +kernel)
open private BoxTrial.VBox12020.whole_ok BoxTrial.VBox12020.node_checks BoxTrial.VBox12020.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12020
/-- archive line 12020: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12020 : BoxMarginAt BoxTrial.VBox12020.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12020.whole_ok BoxTrial.VBox12020.node_checks (by decide +kernel)
theorem marginK_12020 : BoxMarginAt BoxTrial.VBox12020.target (floorOfK 4000 12020 BoxTrial.VBox12020.target) :=
  boxMarginAt_mono marginAt_12020 (by decide +kernel)
open private BoxTrial.VBox12022.whole_ok BoxTrial.VBox12022.node_checks BoxTrial.VBox12022.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12022
/-- archive line 12022: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12022 : BoxMarginAt BoxTrial.VBox12022.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12022.whole_ok BoxTrial.VBox12022.node_checks (by decide +kernel)
theorem marginK_12022 : BoxMarginAt BoxTrial.VBox12022.target (floorOfK 4000 12022 BoxTrial.VBox12022.target) :=
  boxMarginAt_mono marginAt_12022 (by decide +kernel)
open private BoxTrial.VBox12023.whole_ok BoxTrial.VBox12023.node_checks BoxTrial.VBox12023.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12023
/-- archive line 12023: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12023 : BoxMarginAt BoxTrial.VBox12023.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12023.whole_ok BoxTrial.VBox12023.node_checks (by decide +kernel)
theorem marginK_12023 : BoxMarginAt BoxTrial.VBox12023.target (floorOfK 4000 12023 BoxTrial.VBox12023.target) :=
  boxMarginAt_mono marginAt_12023 (by decide +kernel)
open private BoxTrial.VBox12027.whole_ok BoxTrial.VBox12027.node_checks BoxTrial.VBox12027.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12027
/-- archive line 12027: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12027 : BoxMarginAt BoxTrial.VBox12027.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12027.whole_ok BoxTrial.VBox12027.node_checks (by decide +kernel)
theorem marginK_12027 : BoxMarginAt BoxTrial.VBox12027.target (floorOfK 4000 12027 BoxTrial.VBox12027.target) :=
  boxMarginAt_mono marginAt_12027 (by decide +kernel)
open private BoxTrial.VBox12028.whole_ok BoxTrial.VBox12028.node_checks BoxTrial.VBox12028.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12028
/-- archive line 12028: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12028 : BoxMarginAt BoxTrial.VBox12028.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12028.whole_ok BoxTrial.VBox12028.node_checks (by decide +kernel)
theorem marginK_12028 : BoxMarginAt BoxTrial.VBox12028.target (floorOfK 4000 12028 BoxTrial.VBox12028.target) :=
  boxMarginAt_mono marginAt_12028 (by decide +kernel)
open private BoxTrial.VBox12030.whole_ok BoxTrial.VBox12030.node_checks BoxTrial.VBox12030.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12030
/-- archive line 12030: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12030 : BoxMarginAt BoxTrial.VBox12030.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12030.whole_ok BoxTrial.VBox12030.node_checks (by decide +kernel)
theorem marginK_12030 : BoxMarginAt BoxTrial.VBox12030.target (floorOfK 4000 12030 BoxTrial.VBox12030.target) :=
  boxMarginAt_mono marginAt_12030 (by decide +kernel)
open private BoxTrial.VBox12032.whole_ok BoxTrial.VBox12032.node_checks BoxTrial.VBox12032.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12032
/-- archive line 12032: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12032 : BoxMarginAt BoxTrial.VBox12032.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12032.whole_ok BoxTrial.VBox12032.node_checks (by decide +kernel)
theorem marginK_12032 : BoxMarginAt BoxTrial.VBox12032.target (floorOfK 4000 12032 BoxTrial.VBox12032.target) :=
  boxMarginAt_mono marginAt_12032 (by decide +kernel)
open private BoxTrial.VBox12033.whole_ok BoxTrial.VBox12033.node_checks BoxTrial.VBox12033.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12033
/-- archive line 12033: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12033 : BoxMarginAt BoxTrial.VBox12033.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12033.whole_ok BoxTrial.VBox12033.node_checks (by decide +kernel)
theorem marginK_12033 : BoxMarginAt BoxTrial.VBox12033.target (floorOfK 4000 12033 BoxTrial.VBox12033.target) :=
  boxMarginAt_mono marginAt_12033 (by decide +kernel)
open private BoxTrial.VBox12036.whole_ok BoxTrial.VBox12036.node_checks BoxTrial.VBox12036.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12036
/-- archive line 12036: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12036 : BoxMarginAt BoxTrial.VBox12036.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12036.whole_ok BoxTrial.VBox12036.node_checks (by decide +kernel)
theorem marginK_12036 : BoxMarginAt BoxTrial.VBox12036.target (floorOfK 4000 12036 BoxTrial.VBox12036.target) :=
  boxMarginAt_mono marginAt_12036 (by decide +kernel)
open private BoxTrial.VBox12037.whole_ok BoxTrial.VBox12037.node_checks BoxTrial.VBox12037.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12037
/-- archive line 12037: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12037 : BoxMarginAt BoxTrial.VBox12037.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12037.whole_ok BoxTrial.VBox12037.node_checks (by decide +kernel)
theorem marginK_12037 : BoxMarginAt BoxTrial.VBox12037.target (floorOfK 4000 12037 BoxTrial.VBox12037.target) :=
  boxMarginAt_mono marginAt_12037 (by decide +kernel)
open private BoxTrial.VBox12040.whole_ok BoxTrial.VBox12040.node_checks BoxTrial.VBox12040.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12040
/-- archive line 12040: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12040 : BoxMarginAt BoxTrial.VBox12040.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12040.whole_ok BoxTrial.VBox12040.node_checks (by decide +kernel)
theorem marginK_12040 : BoxMarginAt BoxTrial.VBox12040.target (floorOfK 4000 12040 BoxTrial.VBox12040.target) :=
  boxMarginAt_mono marginAt_12040 (by decide +kernel)
open private BoxTrial.VBox12041.whole_ok BoxTrial.VBox12041.node_checks BoxTrial.VBox12041.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12041
/-- archive line 12041: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12041 : BoxMarginAt BoxTrial.VBox12041.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12041.whole_ok BoxTrial.VBox12041.node_checks (by decide +kernel)
theorem marginK_12041 : BoxMarginAt BoxTrial.VBox12041.target (floorOfK 4000 12041 BoxTrial.VBox12041.target) :=
  boxMarginAt_mono marginAt_12041 (by decide +kernel)
open private BoxTrial.VBox12044.whole_ok BoxTrial.VBox12044.node_checks BoxTrial.VBox12044.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12044
/-- archive line 12044: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12044 : BoxMarginAt BoxTrial.VBox12044.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12044.whole_ok BoxTrial.VBox12044.node_checks (by decide +kernel)
theorem marginK_12044 : BoxMarginAt BoxTrial.VBox12044.target (floorOfK 4000 12044 BoxTrial.VBox12044.target) :=
  boxMarginAt_mono marginAt_12044 (by decide +kernel)
open private BoxTrial.VBox12045.whole_ok BoxTrial.VBox12045.node_checks BoxTrial.VBox12045.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12045
/-- archive line 12045: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12045 : BoxMarginAt BoxTrial.VBox12045.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12045.whole_ok BoxTrial.VBox12045.node_checks (by decide +kernel)
theorem marginK_12045 : BoxMarginAt BoxTrial.VBox12045.target (floorOfK 4000 12045 BoxTrial.VBox12045.target) :=
  boxMarginAt_mono marginAt_12045 (by decide +kernel)
open private BoxTrial.VBox12047.whole_ok BoxTrial.VBox12047.node_checks BoxTrial.VBox12047.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12047
/-- archive line 12047: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12047 : BoxMarginAt BoxTrial.VBox12047.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12047.whole_ok BoxTrial.VBox12047.node_checks (by decide +kernel)
theorem marginK_12047 : BoxMarginAt BoxTrial.VBox12047.target (floorOfK 4000 12047 BoxTrial.VBox12047.target) :=
  boxMarginAt_mono marginAt_12047 (by decide +kernel)
open private BoxTrial.VBox12048.whole_ok BoxTrial.VBox12048.node_checks BoxTrial.VBox12048.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12048
/-- archive line 12048: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12048 : BoxMarginAt BoxTrial.VBox12048.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12048.whole_ok BoxTrial.VBox12048.node_checks (by decide +kernel)
theorem marginK_12048 : BoxMarginAt BoxTrial.VBox12048.target (floorOfK 4000 12048 BoxTrial.VBox12048.target) :=
  boxMarginAt_mono marginAt_12048 (by decide +kernel)
open private BoxTrial.VBox12053.whole_ok BoxTrial.VBox12053.node_checks BoxTrial.VBox12053.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12053
/-- archive line 12053: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12053 : BoxMarginAt BoxTrial.VBox12053.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12053.whole_ok BoxTrial.VBox12053.node_checks (by decide +kernel)
theorem marginK_12053 : BoxMarginAt BoxTrial.VBox12053.target (floorOfK 4000 12053 BoxTrial.VBox12053.target) :=
  boxMarginAt_mono marginAt_12053 (by decide +kernel)
open private BoxTrial.VBox12054.whole_ok BoxTrial.VBox12054.node_checks BoxTrial.VBox12054.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12054
/-- archive line 12054: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12054 : BoxMarginAt BoxTrial.VBox12054.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12054.whole_ok BoxTrial.VBox12054.node_checks (by decide +kernel)
theorem marginK_12054 : BoxMarginAt BoxTrial.VBox12054.target (floorOfK 4000 12054 BoxTrial.VBox12054.target) :=
  boxMarginAt_mono marginAt_12054 (by decide +kernel)
open private BoxTrial.VBox12056.whole_ok BoxTrial.VBox12056.node_checks BoxTrial.VBox12056.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12056
/-- archive line 12056: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12056 : BoxMarginAt BoxTrial.VBox12056.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12056.whole_ok BoxTrial.VBox12056.node_checks (by decide +kernel)
theorem marginK_12056 : BoxMarginAt BoxTrial.VBox12056.target (floorOfK 4000 12056 BoxTrial.VBox12056.target) :=
  boxMarginAt_mono marginAt_12056 (by decide +kernel)
open private BoxTrial.VBox12058.whole_ok BoxTrial.VBox12058.node_checks BoxTrial.VBox12058.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12058
/-- archive line 12058: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12058 : BoxMarginAt BoxTrial.VBox12058.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12058.whole_ok BoxTrial.VBox12058.node_checks (by decide +kernel)
theorem marginK_12058 : BoxMarginAt BoxTrial.VBox12058.target (floorOfK 4000 12058 BoxTrial.VBox12058.target) :=
  boxMarginAt_mono marginAt_12058 (by decide +kernel)
open private BoxTrial.VBox12059.whole_ok BoxTrial.VBox12059.node_checks BoxTrial.VBox12059.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12059
/-- archive line 12059: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12059 : BoxMarginAt BoxTrial.VBox12059.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12059.whole_ok BoxTrial.VBox12059.node_checks (by decide +kernel)
theorem marginK_12059 : BoxMarginAt BoxTrial.VBox12059.target (floorOfK 4000 12059 BoxTrial.VBox12059.target) :=
  boxMarginAt_mono marginAt_12059 (by decide +kernel)
open private BoxTrial.VBox12062.whole_ok BoxTrial.VBox12062.node_checks BoxTrial.VBox12062.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12062
/-- archive line 12062: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12062 : BoxMarginAt BoxTrial.VBox12062.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12062.whole_ok BoxTrial.VBox12062.node_checks (by decide +kernel)
theorem marginK_12062 : BoxMarginAt BoxTrial.VBox12062.target (floorOfK 4000 12062 BoxTrial.VBox12062.target) :=
  boxMarginAt_mono marginAt_12062 (by decide +kernel)
open private BoxTrial.VBox12063.whole_ok BoxTrial.VBox12063.node_checks BoxTrial.VBox12063.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12063
/-- archive line 12063: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12063 : BoxMarginAt BoxTrial.VBox12063.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12063.whole_ok BoxTrial.VBox12063.node_checks (by decide +kernel)
theorem marginK_12063 : BoxMarginAt BoxTrial.VBox12063.target (floorOfK 4000 12063 BoxTrial.VBox12063.target) :=
  boxMarginAt_mono marginAt_12063 (by decide +kernel)
open private BoxTrial.VBox12065.whole_ok BoxTrial.VBox12065.node_checks BoxTrial.VBox12065.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12065
/-- archive line 12065: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12065 : BoxMarginAt BoxTrial.VBox12065.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12065.whole_ok BoxTrial.VBox12065.node_checks (by decide +kernel)
theorem marginK_12065 : BoxMarginAt BoxTrial.VBox12065.target (floorOfK 4000 12065 BoxTrial.VBox12065.target) :=
  boxMarginAt_mono marginAt_12065 (by decide +kernel)
open private BoxTrial.VBox12067.whole_ok BoxTrial.VBox12067.node_checks BoxTrial.VBox12067.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12067
/-- archive line 12067: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12067 : BoxMarginAt BoxTrial.VBox12067.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12067.whole_ok BoxTrial.VBox12067.node_checks (by decide +kernel)
theorem marginK_12067 : BoxMarginAt BoxTrial.VBox12067.target (floorOfK 4000 12067 BoxTrial.VBox12067.target) :=
  boxMarginAt_mono marginAt_12067 (by decide +kernel)
open private BoxTrial.VBox12069.whole_ok BoxTrial.VBox12069.node_checks BoxTrial.VBox12069.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12069
/-- archive line 12069: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12069 : BoxMarginAt BoxTrial.VBox12069.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12069.whole_ok BoxTrial.VBox12069.node_checks (by decide +kernel)
theorem marginK_12069 : BoxMarginAt BoxTrial.VBox12069.target (floorOfK 4000 12069 BoxTrial.VBox12069.target) :=
  boxMarginAt_mono marginAt_12069 (by decide +kernel)
open private BoxTrial.VBox12070.whole_ok BoxTrial.VBox12070.node_checks BoxTrial.VBox12070.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12070
/-- archive line 12070: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12070 : BoxMarginAt BoxTrial.VBox12070.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12070.whole_ok BoxTrial.VBox12070.node_checks (by decide +kernel)
theorem marginK_12070 : BoxMarginAt BoxTrial.VBox12070.target (floorOfK 4000 12070 BoxTrial.VBox12070.target) :=
  boxMarginAt_mono marginAt_12070 (by decide +kernel)
open private BoxTrial.VBox12075.whole_ok BoxTrial.VBox12075.node_checks BoxTrial.VBox12075.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12075
/-- archive line 12075: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12075 : BoxMarginAt BoxTrial.VBox12075.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12075.whole_ok BoxTrial.VBox12075.node_checks (by decide +kernel)
theorem marginK_12075 : BoxMarginAt BoxTrial.VBox12075.target (floorOfK 4000 12075 BoxTrial.VBox12075.target) :=
  boxMarginAt_mono marginAt_12075 (by decide +kernel)
open private BoxTrial.VBox12076.whole_ok BoxTrial.VBox12076.node_checks BoxTrial.VBox12076.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12076
/-- archive line 12076: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12076 : BoxMarginAt BoxTrial.VBox12076.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12076.whole_ok BoxTrial.VBox12076.node_checks (by decide +kernel)
theorem marginK_12076 : BoxMarginAt BoxTrial.VBox12076.target (floorOfK 4000 12076 BoxTrial.VBox12076.target) :=
  boxMarginAt_mono marginAt_12076 (by decide +kernel)
open private BoxTrial.VBox12079.whole_ok BoxTrial.VBox12079.node_checks BoxTrial.VBox12079.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12079
/-- archive line 12079: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12079 : BoxMarginAt BoxTrial.VBox12079.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12079.whole_ok BoxTrial.VBox12079.node_checks (by decide +kernel)
theorem marginK_12079 : BoxMarginAt BoxTrial.VBox12079.target (floorOfK 4000 12079 BoxTrial.VBox12079.target) :=
  boxMarginAt_mono marginAt_12079 (by decide +kernel)
open private BoxTrial.VBox12080.whole_ok BoxTrial.VBox12080.node_checks BoxTrial.VBox12080.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12080
/-- archive line 12080: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12080 : BoxMarginAt BoxTrial.VBox12080.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12080.whole_ok BoxTrial.VBox12080.node_checks (by decide +kernel)
theorem marginK_12080 : BoxMarginAt BoxTrial.VBox12080.target (floorOfK 4000 12080 BoxTrial.VBox12080.target) :=
  boxMarginAt_mono marginAt_12080 (by decide +kernel)
end BoxTrial.VAt_c081
