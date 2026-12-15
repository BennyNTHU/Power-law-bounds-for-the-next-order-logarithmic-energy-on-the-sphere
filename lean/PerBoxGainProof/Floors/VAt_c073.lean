import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10002
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10003
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10007
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10008
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10010
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10012
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10013
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10017
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10018
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10020
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10021
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10024
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10025
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10027
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10028
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10035
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10036
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10038
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10039
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10042
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10043
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10045
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10046
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10050
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10051
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10053
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10054
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10057
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10058
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10060
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10061
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10067
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10085
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10086
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10089
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10092
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10093
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10098
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10099
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10104
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10105
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10108
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10111
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10118
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10119
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10126
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10137
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10138
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10140
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10142
namespace BoxTrial.VAt_c073
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox10002.whole_ok BoxTrial.VBox10002.node_checks BoxTrial.VBox10002.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10002
/-- archive line 10002: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10002 : BoxMarginAt BoxTrial.VBox10002.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10002.whole_ok BoxTrial.VBox10002.node_checks (by decide +kernel)
theorem marginK_10002 : BoxMarginAt BoxTrial.VBox10002.target (floorOfK 4000 10002 BoxTrial.VBox10002.target) :=
  boxMarginAt_mono marginAt_10002 (by decide +kernel)
open private BoxTrial.VBox10003.whole_ok BoxTrial.VBox10003.node_checks BoxTrial.VBox10003.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10003
/-- archive line 10003: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10003 : BoxMarginAt BoxTrial.VBox10003.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10003.whole_ok BoxTrial.VBox10003.node_checks (by decide +kernel)
theorem marginK_10003 : BoxMarginAt BoxTrial.VBox10003.target (floorOfK 4000 10003 BoxTrial.VBox10003.target) :=
  boxMarginAt_mono marginAt_10003 (by decide +kernel)
open private BoxTrial.VBox10007.whole_ok BoxTrial.VBox10007.node_checks BoxTrial.VBox10007.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10007
/-- archive line 10007: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10007 : BoxMarginAt BoxTrial.VBox10007.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox10007.whole_ok BoxTrial.VBox10007.node_checks (by decide +kernel)
theorem marginK_10007 : BoxMarginAt BoxTrial.VBox10007.target (floorOfK 4000 10007 BoxTrial.VBox10007.target) :=
  boxMarginAt_mono marginAt_10007 (by decide +kernel)
open private BoxTrial.VBox10008.whole_ok BoxTrial.VBox10008.node_checks BoxTrial.VBox10008.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10008
/-- archive line 10008: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10008 : BoxMarginAt BoxTrial.VBox10008.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10008.whole_ok BoxTrial.VBox10008.node_checks (by decide +kernel)
theorem marginK_10008 : BoxMarginAt BoxTrial.VBox10008.target (floorOfK 4000 10008 BoxTrial.VBox10008.target) :=
  boxMarginAt_mono marginAt_10008 (by decide +kernel)
open private BoxTrial.VBox10010.whole_ok BoxTrial.VBox10010.node_checks BoxTrial.VBox10010.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10010
/-- archive line 10010: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10010 : BoxMarginAt BoxTrial.VBox10010.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10010.whole_ok BoxTrial.VBox10010.node_checks (by decide +kernel)
theorem marginK_10010 : BoxMarginAt BoxTrial.VBox10010.target (floorOfK 4000 10010 BoxTrial.VBox10010.target) :=
  boxMarginAt_mono marginAt_10010 (by decide +kernel)
open private BoxTrial.VBox10012.whole_ok BoxTrial.VBox10012.node_checks BoxTrial.VBox10012.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10012
/-- archive line 10012: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10012 : BoxMarginAt BoxTrial.VBox10012.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10012.whole_ok BoxTrial.VBox10012.node_checks (by decide +kernel)
theorem marginK_10012 : BoxMarginAt BoxTrial.VBox10012.target (floorOfK 4000 10012 BoxTrial.VBox10012.target) :=
  boxMarginAt_mono marginAt_10012 (by decide +kernel)
open private BoxTrial.VBox10013.whole_ok BoxTrial.VBox10013.node_checks BoxTrial.VBox10013.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10013
/-- archive line 10013: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10013 : BoxMarginAt BoxTrial.VBox10013.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10013.whole_ok BoxTrial.VBox10013.node_checks (by decide +kernel)
theorem marginK_10013 : BoxMarginAt BoxTrial.VBox10013.target (floorOfK 4000 10013 BoxTrial.VBox10013.target) :=
  boxMarginAt_mono marginAt_10013 (by decide +kernel)
open private BoxTrial.VBox10017.whole_ok BoxTrial.VBox10017.node_checks BoxTrial.VBox10017.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10017
/-- archive line 10017: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10017 : BoxMarginAt BoxTrial.VBox10017.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10017.whole_ok BoxTrial.VBox10017.node_checks (by decide +kernel)
theorem marginK_10017 : BoxMarginAt BoxTrial.VBox10017.target (floorOfK 4000 10017 BoxTrial.VBox10017.target) :=
  boxMarginAt_mono marginAt_10017 (by decide +kernel)
open private BoxTrial.VBox10018.whole_ok BoxTrial.VBox10018.node_checks BoxTrial.VBox10018.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10018
/-- archive line 10018: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10018 : BoxMarginAt BoxTrial.VBox10018.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10018.whole_ok BoxTrial.VBox10018.node_checks (by decide +kernel)
theorem marginK_10018 : BoxMarginAt BoxTrial.VBox10018.target (floorOfK 4000 10018 BoxTrial.VBox10018.target) :=
  boxMarginAt_mono marginAt_10018 (by decide +kernel)
open private BoxTrial.VBox10020.whole_ok BoxTrial.VBox10020.node_checks BoxTrial.VBox10020.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10020
/-- archive line 10020: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10020 : BoxMarginAt BoxTrial.VBox10020.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10020.whole_ok BoxTrial.VBox10020.node_checks (by decide +kernel)
theorem marginK_10020 : BoxMarginAt BoxTrial.VBox10020.target (floorOfK 4000 10020 BoxTrial.VBox10020.target) :=
  boxMarginAt_mono marginAt_10020 (by decide +kernel)
open private BoxTrial.VBox10021.whole_ok BoxTrial.VBox10021.node_checks BoxTrial.VBox10021.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10021
/-- archive line 10021: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10021 : BoxMarginAt BoxTrial.VBox10021.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10021.whole_ok BoxTrial.VBox10021.node_checks (by decide +kernel)
theorem marginK_10021 : BoxMarginAt BoxTrial.VBox10021.target (floorOfK 4000 10021 BoxTrial.VBox10021.target) :=
  boxMarginAt_mono marginAt_10021 (by decide +kernel)
open private BoxTrial.VBox10024.whole_ok BoxTrial.VBox10024.node_checks BoxTrial.VBox10024.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10024
/-- archive line 10024: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10024 : BoxMarginAt BoxTrial.VBox10024.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox10024.whole_ok BoxTrial.VBox10024.node_checks (by decide +kernel)
theorem marginK_10024 : BoxMarginAt BoxTrial.VBox10024.target (floorOfK 4000 10024 BoxTrial.VBox10024.target) :=
  boxMarginAt_mono marginAt_10024 (by decide +kernel)
open private BoxTrial.VBox10025.whole_ok BoxTrial.VBox10025.node_checks BoxTrial.VBox10025.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10025
/-- archive line 10025: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10025 : BoxMarginAt BoxTrial.VBox10025.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10025.whole_ok BoxTrial.VBox10025.node_checks (by decide +kernel)
theorem marginK_10025 : BoxMarginAt BoxTrial.VBox10025.target (floorOfK 4000 10025 BoxTrial.VBox10025.target) :=
  boxMarginAt_mono marginAt_10025 (by decide +kernel)
open private BoxTrial.VBox10027.whole_ok BoxTrial.VBox10027.node_checks BoxTrial.VBox10027.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10027
/-- archive line 10027: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10027 : BoxMarginAt BoxTrial.VBox10027.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10027.whole_ok BoxTrial.VBox10027.node_checks (by decide +kernel)
theorem marginK_10027 : BoxMarginAt BoxTrial.VBox10027.target (floorOfK 4000 10027 BoxTrial.VBox10027.target) :=
  boxMarginAt_mono marginAt_10027 (by decide +kernel)
open private BoxTrial.VBox10028.whole_ok BoxTrial.VBox10028.node_checks BoxTrial.VBox10028.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10028
/-- archive line 10028: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10028 : BoxMarginAt BoxTrial.VBox10028.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10028.whole_ok BoxTrial.VBox10028.node_checks (by decide +kernel)
theorem marginK_10028 : BoxMarginAt BoxTrial.VBox10028.target (floorOfK 4000 10028 BoxTrial.VBox10028.target) :=
  boxMarginAt_mono marginAt_10028 (by decide +kernel)
open private BoxTrial.VBox10035.whole_ok BoxTrial.VBox10035.node_checks BoxTrial.VBox10035.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10035
/-- archive line 10035: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10035 : BoxMarginAt BoxTrial.VBox10035.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10035.whole_ok BoxTrial.VBox10035.node_checks (by decide +kernel)
theorem marginK_10035 : BoxMarginAt BoxTrial.VBox10035.target (floorOfK 4000 10035 BoxTrial.VBox10035.target) :=
  boxMarginAt_mono marginAt_10035 (by decide +kernel)
open private BoxTrial.VBox10036.whole_ok BoxTrial.VBox10036.node_checks BoxTrial.VBox10036.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10036
/-- archive line 10036: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10036 : BoxMarginAt BoxTrial.VBox10036.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10036.whole_ok BoxTrial.VBox10036.node_checks (by decide +kernel)
theorem marginK_10036 : BoxMarginAt BoxTrial.VBox10036.target (floorOfK 4000 10036 BoxTrial.VBox10036.target) :=
  boxMarginAt_mono marginAt_10036 (by decide +kernel)
open private BoxTrial.VBox10038.whole_ok BoxTrial.VBox10038.node_checks BoxTrial.VBox10038.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10038
/-- archive line 10038: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10038 : BoxMarginAt BoxTrial.VBox10038.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10038.whole_ok BoxTrial.VBox10038.node_checks (by decide +kernel)
theorem marginK_10038 : BoxMarginAt BoxTrial.VBox10038.target (floorOfK 4000 10038 BoxTrial.VBox10038.target) :=
  boxMarginAt_mono marginAt_10038 (by decide +kernel)
open private BoxTrial.VBox10039.whole_ok BoxTrial.VBox10039.node_checks BoxTrial.VBox10039.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10039
/-- archive line 10039: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10039 : BoxMarginAt BoxTrial.VBox10039.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10039.whole_ok BoxTrial.VBox10039.node_checks (by decide +kernel)
theorem marginK_10039 : BoxMarginAt BoxTrial.VBox10039.target (floorOfK 4000 10039 BoxTrial.VBox10039.target) :=
  boxMarginAt_mono marginAt_10039 (by decide +kernel)
open private BoxTrial.VBox10042.whole_ok BoxTrial.VBox10042.node_checks BoxTrial.VBox10042.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10042
/-- archive line 10042: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10042 : BoxMarginAt BoxTrial.VBox10042.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10042.whole_ok BoxTrial.VBox10042.node_checks (by decide +kernel)
theorem marginK_10042 : BoxMarginAt BoxTrial.VBox10042.target (floorOfK 4000 10042 BoxTrial.VBox10042.target) :=
  boxMarginAt_mono marginAt_10042 (by decide +kernel)
open private BoxTrial.VBox10043.whole_ok BoxTrial.VBox10043.node_checks BoxTrial.VBox10043.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10043
/-- archive line 10043: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10043 : BoxMarginAt BoxTrial.VBox10043.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10043.whole_ok BoxTrial.VBox10043.node_checks (by decide +kernel)
theorem marginK_10043 : BoxMarginAt BoxTrial.VBox10043.target (floorOfK 4000 10043 BoxTrial.VBox10043.target) :=
  boxMarginAt_mono marginAt_10043 (by decide +kernel)
open private BoxTrial.VBox10045.whole_ok BoxTrial.VBox10045.node_checks BoxTrial.VBox10045.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10045
/-- archive line 10045: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10045 : BoxMarginAt BoxTrial.VBox10045.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10045.whole_ok BoxTrial.VBox10045.node_checks (by decide +kernel)
theorem marginK_10045 : BoxMarginAt BoxTrial.VBox10045.target (floorOfK 4000 10045 BoxTrial.VBox10045.target) :=
  boxMarginAt_mono marginAt_10045 (by decide +kernel)
open private BoxTrial.VBox10046.whole_ok BoxTrial.VBox10046.node_checks BoxTrial.VBox10046.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10046
/-- archive line 10046: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10046 : BoxMarginAt BoxTrial.VBox10046.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10046.whole_ok BoxTrial.VBox10046.node_checks (by decide +kernel)
theorem marginK_10046 : BoxMarginAt BoxTrial.VBox10046.target (floorOfK 4000 10046 BoxTrial.VBox10046.target) :=
  boxMarginAt_mono marginAt_10046 (by decide +kernel)
open private BoxTrial.VBox10050.whole_ok BoxTrial.VBox10050.node_checks BoxTrial.VBox10050.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10050
/-- archive line 10050: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10050 : BoxMarginAt BoxTrial.VBox10050.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10050.whole_ok BoxTrial.VBox10050.node_checks (by decide +kernel)
theorem marginK_10050 : BoxMarginAt BoxTrial.VBox10050.target (floorOfK 4000 10050 BoxTrial.VBox10050.target) :=
  boxMarginAt_mono marginAt_10050 (by decide +kernel)
open private BoxTrial.VBox10051.whole_ok BoxTrial.VBox10051.node_checks BoxTrial.VBox10051.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10051
/-- archive line 10051: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10051 : BoxMarginAt BoxTrial.VBox10051.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10051.whole_ok BoxTrial.VBox10051.node_checks (by decide +kernel)
theorem marginK_10051 : BoxMarginAt BoxTrial.VBox10051.target (floorOfK 4000 10051 BoxTrial.VBox10051.target) :=
  boxMarginAt_mono marginAt_10051 (by decide +kernel)
open private BoxTrial.VBox10053.whole_ok BoxTrial.VBox10053.node_checks BoxTrial.VBox10053.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10053
/-- archive line 10053: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10053 : BoxMarginAt BoxTrial.VBox10053.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10053.whole_ok BoxTrial.VBox10053.node_checks (by decide +kernel)
theorem marginK_10053 : BoxMarginAt BoxTrial.VBox10053.target (floorOfK 4000 10053 BoxTrial.VBox10053.target) :=
  boxMarginAt_mono marginAt_10053 (by decide +kernel)
open private BoxTrial.VBox10054.whole_ok BoxTrial.VBox10054.node_checks BoxTrial.VBox10054.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10054
/-- archive line 10054: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10054 : BoxMarginAt BoxTrial.VBox10054.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10054.whole_ok BoxTrial.VBox10054.node_checks (by decide +kernel)
theorem marginK_10054 : BoxMarginAt BoxTrial.VBox10054.target (floorOfK 4000 10054 BoxTrial.VBox10054.target) :=
  boxMarginAt_mono marginAt_10054 (by decide +kernel)
open private BoxTrial.VBox10057.whole_ok BoxTrial.VBox10057.node_checks BoxTrial.VBox10057.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10057
/-- archive line 10057: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10057 : BoxMarginAt BoxTrial.VBox10057.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10057.whole_ok BoxTrial.VBox10057.node_checks (by decide +kernel)
theorem marginK_10057 : BoxMarginAt BoxTrial.VBox10057.target (floorOfK 4000 10057 BoxTrial.VBox10057.target) :=
  boxMarginAt_mono marginAt_10057 (by decide +kernel)
open private BoxTrial.VBox10058.whole_ok BoxTrial.VBox10058.node_checks BoxTrial.VBox10058.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10058
/-- archive line 10058: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10058 : BoxMarginAt BoxTrial.VBox10058.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10058.whole_ok BoxTrial.VBox10058.node_checks (by decide +kernel)
theorem marginK_10058 : BoxMarginAt BoxTrial.VBox10058.target (floorOfK 4000 10058 BoxTrial.VBox10058.target) :=
  boxMarginAt_mono marginAt_10058 (by decide +kernel)
open private BoxTrial.VBox10060.whole_ok BoxTrial.VBox10060.node_checks BoxTrial.VBox10060.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10060
/-- archive line 10060: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10060 : BoxMarginAt BoxTrial.VBox10060.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10060.whole_ok BoxTrial.VBox10060.node_checks (by decide +kernel)
theorem marginK_10060 : BoxMarginAt BoxTrial.VBox10060.target (floorOfK 4000 10060 BoxTrial.VBox10060.target) :=
  boxMarginAt_mono marginAt_10060 (by decide +kernel)
open private BoxTrial.VBox10061.whole_ok BoxTrial.VBox10061.node_checks BoxTrial.VBox10061.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10061
/-- archive line 10061: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10061 : BoxMarginAt BoxTrial.VBox10061.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10061.whole_ok BoxTrial.VBox10061.node_checks (by decide +kernel)
theorem marginK_10061 : BoxMarginAt BoxTrial.VBox10061.target (floorOfK 4000 10061 BoxTrial.VBox10061.target) :=
  boxMarginAt_mono marginAt_10061 (by decide +kernel)
open private BoxTrial.VBox10067.whole_ok BoxTrial.VBox10067.node_checks BoxTrial.VBox10067.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10067
/-- archive line 10067: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10067 : BoxMarginAt BoxTrial.VBox10067.target (39/5000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10067.whole_ok BoxTrial.VBox10067.node_checks (by decide +kernel)
theorem marginK_10067 : BoxMarginAt BoxTrial.VBox10067.target (floorOfK 4000 10067 BoxTrial.VBox10067.target) :=
  boxMarginAt_mono marginAt_10067 (by decide +kernel)
open private BoxTrial.VBox10085.whole_ok BoxTrial.VBox10085.node_checks BoxTrial.VBox10085.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10085
/-- archive line 10085: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10085 : BoxMarginAt BoxTrial.VBox10085.target (9/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10085.whole_ok BoxTrial.VBox10085.node_checks (by decide +kernel)
theorem marginK_10085 : BoxMarginAt BoxTrial.VBox10085.target (floorOfK 4000 10085 BoxTrial.VBox10085.target) :=
  boxMarginAt_mono marginAt_10085 (by decide +kernel)
open private BoxTrial.VBox10086.whole_ok BoxTrial.VBox10086.node_checks BoxTrial.VBox10086.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10086
/-- archive line 10086: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10086 : BoxMarginAt BoxTrial.VBox10086.target (11/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10086.whole_ok BoxTrial.VBox10086.node_checks (by decide +kernel)
theorem marginK_10086 : BoxMarginAt BoxTrial.VBox10086.target (floorOfK 4000 10086 BoxTrial.VBox10086.target) :=
  boxMarginAt_mono marginAt_10086 (by decide +kernel)
open private BoxTrial.VBox10089.whole_ok BoxTrial.VBox10089.node_checks BoxTrial.VBox10089.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10089
/-- archive line 10089: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10089 : BoxMarginAt BoxTrial.VBox10089.target (67/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10089.whole_ok BoxTrial.VBox10089.node_checks (by decide +kernel)
theorem marginK_10089 : BoxMarginAt BoxTrial.VBox10089.target (floorOfK 4000 10089 BoxTrial.VBox10089.target) :=
  boxMarginAt_mono marginAt_10089 (by decide +kernel)
open private BoxTrial.VBox10092.whole_ok BoxTrial.VBox10092.node_checks BoxTrial.VBox10092.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10092
/-- archive line 10092: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10092 : BoxMarginAt BoxTrial.VBox10092.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10092.whole_ok BoxTrial.VBox10092.node_checks (by decide +kernel)
theorem marginK_10092 : BoxMarginAt BoxTrial.VBox10092.target (floorOfK 4000 10092 BoxTrial.VBox10092.target) :=
  boxMarginAt_mono marginAt_10092 (by decide +kernel)
open private BoxTrial.VBox10093.whole_ok BoxTrial.VBox10093.node_checks BoxTrial.VBox10093.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10093
/-- archive line 10093: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10093 : BoxMarginAt BoxTrial.VBox10093.target (23/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10093.whole_ok BoxTrial.VBox10093.node_checks (by decide +kernel)
theorem marginK_10093 : BoxMarginAt BoxTrial.VBox10093.target (floorOfK 4000 10093 BoxTrial.VBox10093.target) :=
  boxMarginAt_mono marginAt_10093 (by decide +kernel)
open private BoxTrial.VBox10098.whole_ok BoxTrial.VBox10098.node_checks BoxTrial.VBox10098.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10098
/-- archive line 10098: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10098 : BoxMarginAt BoxTrial.VBox10098.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10098.whole_ok BoxTrial.VBox10098.node_checks (by decide +kernel)
theorem marginK_10098 : BoxMarginAt BoxTrial.VBox10098.target (floorOfK 4000 10098 BoxTrial.VBox10098.target) :=
  boxMarginAt_mono marginAt_10098 (by decide +kernel)
open private BoxTrial.VBox10099.whole_ok BoxTrial.VBox10099.node_checks BoxTrial.VBox10099.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10099
/-- archive line 10099: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10099 : BoxMarginAt BoxTrial.VBox10099.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox10099.whole_ok BoxTrial.VBox10099.node_checks (by decide +kernel)
theorem marginK_10099 : BoxMarginAt BoxTrial.VBox10099.target (floorOfK 4000 10099 BoxTrial.VBox10099.target) :=
  boxMarginAt_mono marginAt_10099 (by decide +kernel)
open private BoxTrial.VBox10104.whole_ok BoxTrial.VBox10104.node_checks BoxTrial.VBox10104.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10104
/-- archive line 10104: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10104 : BoxMarginAt BoxTrial.VBox10104.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10104.whole_ok BoxTrial.VBox10104.node_checks (by decide +kernel)
theorem marginK_10104 : BoxMarginAt BoxTrial.VBox10104.target (floorOfK 4000 10104 BoxTrial.VBox10104.target) :=
  boxMarginAt_mono marginAt_10104 (by decide +kernel)
open private BoxTrial.VBox10105.whole_ok BoxTrial.VBox10105.node_checks BoxTrial.VBox10105.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10105
/-- archive line 10105: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10105 : BoxMarginAt BoxTrial.VBox10105.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10105.whole_ok BoxTrial.VBox10105.node_checks (by decide +kernel)
theorem marginK_10105 : BoxMarginAt BoxTrial.VBox10105.target (floorOfK 4000 10105 BoxTrial.VBox10105.target) :=
  boxMarginAt_mono marginAt_10105 (by decide +kernel)
open private BoxTrial.VBox10108.whole_ok BoxTrial.VBox10108.node_checks BoxTrial.VBox10108.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10108
/-- archive line 10108: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10108 : BoxMarginAt BoxTrial.VBox10108.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10108.whole_ok BoxTrial.VBox10108.node_checks (by decide +kernel)
theorem marginK_10108 : BoxMarginAt BoxTrial.VBox10108.target (floorOfK 4000 10108 BoxTrial.VBox10108.target) :=
  boxMarginAt_mono marginAt_10108 (by decide +kernel)
open private BoxTrial.VBox10111.whole_ok BoxTrial.VBox10111.node_checks BoxTrial.VBox10111.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10111
/-- archive line 10111: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10111 : BoxMarginAt BoxTrial.VBox10111.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10111.whole_ok BoxTrial.VBox10111.node_checks (by decide +kernel)
theorem marginK_10111 : BoxMarginAt BoxTrial.VBox10111.target (floorOfK 4000 10111 BoxTrial.VBox10111.target) :=
  boxMarginAt_mono marginAt_10111 (by decide +kernel)
open private BoxTrial.VBox10118.whole_ok BoxTrial.VBox10118.node_checks BoxTrial.VBox10118.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10118
/-- archive line 10118: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10118 : BoxMarginAt BoxTrial.VBox10118.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10118.whole_ok BoxTrial.VBox10118.node_checks (by decide +kernel)
theorem marginK_10118 : BoxMarginAt BoxTrial.VBox10118.target (floorOfK 4000 10118 BoxTrial.VBox10118.target) :=
  boxMarginAt_mono marginAt_10118 (by decide +kernel)
open private BoxTrial.VBox10119.whole_ok BoxTrial.VBox10119.node_checks BoxTrial.VBox10119.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10119
/-- archive line 10119: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10119 : BoxMarginAt BoxTrial.VBox10119.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10119.whole_ok BoxTrial.VBox10119.node_checks (by decide +kernel)
theorem marginK_10119 : BoxMarginAt BoxTrial.VBox10119.target (floorOfK 4000 10119 BoxTrial.VBox10119.target) :=
  boxMarginAt_mono marginAt_10119 (by decide +kernel)
open private BoxTrial.VBox10126.whole_ok BoxTrial.VBox10126.node_checks BoxTrial.VBox10126.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10126
/-- archive line 10126: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10126 : BoxMarginAt BoxTrial.VBox10126.target (9/2500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10126.whole_ok BoxTrial.VBox10126.node_checks (by decide +kernel)
theorem marginK_10126 : BoxMarginAt BoxTrial.VBox10126.target (floorOfK 4000 10126 BoxTrial.VBox10126.target) :=
  boxMarginAt_mono marginAt_10126 (by decide +kernel)
open private BoxTrial.VBox10137.whole_ok BoxTrial.VBox10137.node_checks BoxTrial.VBox10137.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10137
/-- archive line 10137: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10137 : BoxMarginAt BoxTrial.VBox10137.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10137.whole_ok BoxTrial.VBox10137.node_checks (by decide +kernel)
theorem marginK_10137 : BoxMarginAt BoxTrial.VBox10137.target (floorOfK 4000 10137 BoxTrial.VBox10137.target) :=
  boxMarginAt_mono marginAt_10137 (by decide +kernel)
open private BoxTrial.VBox10138.whole_ok BoxTrial.VBox10138.node_checks BoxTrial.VBox10138.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10138
/-- archive line 10138: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10138 : BoxMarginAt BoxTrial.VBox10138.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10138.whole_ok BoxTrial.VBox10138.node_checks (by decide +kernel)
theorem marginK_10138 : BoxMarginAt BoxTrial.VBox10138.target (floorOfK 4000 10138 BoxTrial.VBox10138.target) :=
  boxMarginAt_mono marginAt_10138 (by decide +kernel)
open private BoxTrial.VBox10140.whole_ok BoxTrial.VBox10140.node_checks BoxTrial.VBox10140.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10140
/-- archive line 10140: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10140 : BoxMarginAt BoxTrial.VBox10140.target (3/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10140.whole_ok BoxTrial.VBox10140.node_checks (by decide +kernel)
theorem marginK_10140 : BoxMarginAt BoxTrial.VBox10140.target (floorOfK 4000 10140 BoxTrial.VBox10140.target) :=
  boxMarginAt_mono marginAt_10140 (by decide +kernel)
open private BoxTrial.VBox10142.whole_ok BoxTrial.VBox10142.node_checks BoxTrial.VBox10142.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10142
/-- archive line 10142: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10142 : BoxMarginAt BoxTrial.VBox10142.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10142.whole_ok BoxTrial.VBox10142.node_checks (by decide +kernel)
theorem marginK_10142 : BoxMarginAt BoxTrial.VBox10142.target (floorOfK 4000 10142 BoxTrial.VBox10142.target) :=
  boxMarginAt_mono marginAt_10142 (by decide +kernel)
end BoxTrial.VAt_c073
