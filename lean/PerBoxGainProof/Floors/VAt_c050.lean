import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6902
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6903
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6905
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6906
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6909
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6910
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6912
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6913
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6917
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6918
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6920
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6924
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6925
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6927
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6933
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6935
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6936
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6938
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6940
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6941
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6945
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6946
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6948
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6949
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6952
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6953
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6955
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6956
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6961
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6962
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6964
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6965
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6968
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6969
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6971
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6972
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6976
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6977
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6979
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6983
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6991
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6993
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6994
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6997
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6998
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7000
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7002
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7003
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7007
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7008
namespace BoxTrial.VAt_c050
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox6902.whole_ok BoxTrial.VBox6902.node_checks BoxTrial.VBox6902.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6902
/-- archive line 6902: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6902 : BoxMarginAt BoxTrial.VBox6902.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6902.whole_ok BoxTrial.VBox6902.node_checks (by decide +kernel)
theorem marginK_6902 : BoxMarginAt BoxTrial.VBox6902.target (floorOfK 4000 6902 BoxTrial.VBox6902.target) :=
  boxMarginAt_mono marginAt_6902 (by decide +kernel)
open private BoxTrial.VBox6903.whole_ok BoxTrial.VBox6903.node_checks BoxTrial.VBox6903.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6903
/-- archive line 6903: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6903 : BoxMarginAt BoxTrial.VBox6903.target (43/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6903.whole_ok BoxTrial.VBox6903.node_checks (by decide +kernel)
theorem marginK_6903 : BoxMarginAt BoxTrial.VBox6903.target (floorOfK 4000 6903 BoxTrial.VBox6903.target) :=
  boxMarginAt_mono marginAt_6903 (by decide +kernel)
open private BoxTrial.VBox6905.whole_ok BoxTrial.VBox6905.node_checks BoxTrial.VBox6905.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6905
/-- archive line 6905: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6905 : BoxMarginAt BoxTrial.VBox6905.target (43/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6905.whole_ok BoxTrial.VBox6905.node_checks (by decide +kernel)
theorem marginK_6905 : BoxMarginAt BoxTrial.VBox6905.target (floorOfK 4000 6905 BoxTrial.VBox6905.target) :=
  boxMarginAt_mono marginAt_6905 (by decide +kernel)
open private BoxTrial.VBox6906.whole_ok BoxTrial.VBox6906.node_checks BoxTrial.VBox6906.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6906
/-- archive line 6906: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6906 : BoxMarginAt BoxTrial.VBox6906.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6906.whole_ok BoxTrial.VBox6906.node_checks (by decide +kernel)
theorem marginK_6906 : BoxMarginAt BoxTrial.VBox6906.target (floorOfK 4000 6906 BoxTrial.VBox6906.target) :=
  boxMarginAt_mono marginAt_6906 (by decide +kernel)
open private BoxTrial.VBox6909.whole_ok BoxTrial.VBox6909.node_checks BoxTrial.VBox6909.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6909
/-- archive line 6909: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6909 : BoxMarginAt BoxTrial.VBox6909.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6909.whole_ok BoxTrial.VBox6909.node_checks (by decide +kernel)
theorem marginK_6909 : BoxMarginAt BoxTrial.VBox6909.target (floorOfK 4000 6909 BoxTrial.VBox6909.target) :=
  boxMarginAt_mono marginAt_6909 (by decide +kernel)
open private BoxTrial.VBox6910.whole_ok BoxTrial.VBox6910.node_checks BoxTrial.VBox6910.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6910
/-- archive line 6910: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6910 : BoxMarginAt BoxTrial.VBox6910.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6910.whole_ok BoxTrial.VBox6910.node_checks (by decide +kernel)
theorem marginK_6910 : BoxMarginAt BoxTrial.VBox6910.target (floorOfK 4000 6910 BoxTrial.VBox6910.target) :=
  boxMarginAt_mono marginAt_6910 (by decide +kernel)
open private BoxTrial.VBox6912.whole_ok BoxTrial.VBox6912.node_checks BoxTrial.VBox6912.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6912
/-- archive line 6912: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6912 : BoxMarginAt BoxTrial.VBox6912.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6912.whole_ok BoxTrial.VBox6912.node_checks (by decide +kernel)
theorem marginK_6912 : BoxMarginAt BoxTrial.VBox6912.target (floorOfK 4000 6912 BoxTrial.VBox6912.target) :=
  boxMarginAt_mono marginAt_6912 (by decide +kernel)
open private BoxTrial.VBox6913.whole_ok BoxTrial.VBox6913.node_checks BoxTrial.VBox6913.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6913
/-- archive line 6913: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6913 : BoxMarginAt BoxTrial.VBox6913.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6913.whole_ok BoxTrial.VBox6913.node_checks (by decide +kernel)
theorem marginK_6913 : BoxMarginAt BoxTrial.VBox6913.target (floorOfK 4000 6913 BoxTrial.VBox6913.target) :=
  boxMarginAt_mono marginAt_6913 (by decide +kernel)
open private BoxTrial.VBox6917.whole_ok BoxTrial.VBox6917.node_checks BoxTrial.VBox6917.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6917
/-- archive line 6917: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6917 : BoxMarginAt BoxTrial.VBox6917.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6917.whole_ok BoxTrial.VBox6917.node_checks (by decide +kernel)
theorem marginK_6917 : BoxMarginAt BoxTrial.VBox6917.target (floorOfK 4000 6917 BoxTrial.VBox6917.target) :=
  boxMarginAt_mono marginAt_6917 (by decide +kernel)
open private BoxTrial.VBox6918.whole_ok BoxTrial.VBox6918.node_checks BoxTrial.VBox6918.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6918
/-- archive line 6918: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6918 : BoxMarginAt BoxTrial.VBox6918.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6918.whole_ok BoxTrial.VBox6918.node_checks (by decide +kernel)
theorem marginK_6918 : BoxMarginAt BoxTrial.VBox6918.target (floorOfK 4000 6918 BoxTrial.VBox6918.target) :=
  boxMarginAt_mono marginAt_6918 (by decide +kernel)
open private BoxTrial.VBox6920.whole_ok BoxTrial.VBox6920.node_checks BoxTrial.VBox6920.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6920
/-- archive line 6920: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6920 : BoxMarginAt BoxTrial.VBox6920.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6920.whole_ok BoxTrial.VBox6920.node_checks (by decide +kernel)
theorem marginK_6920 : BoxMarginAt BoxTrial.VBox6920.target (floorOfK 4000 6920 BoxTrial.VBox6920.target) :=
  boxMarginAt_mono marginAt_6920 (by decide +kernel)
open private BoxTrial.VBox6924.whole_ok BoxTrial.VBox6924.node_checks BoxTrial.VBox6924.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6924
/-- archive line 6924: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6924 : BoxMarginAt BoxTrial.VBox6924.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6924.whole_ok BoxTrial.VBox6924.node_checks (by decide +kernel)
theorem marginK_6924 : BoxMarginAt BoxTrial.VBox6924.target (floorOfK 4000 6924 BoxTrial.VBox6924.target) :=
  boxMarginAt_mono marginAt_6924 (by decide +kernel)
open private BoxTrial.VBox6925.whole_ok BoxTrial.VBox6925.node_checks BoxTrial.VBox6925.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6925
/-- archive line 6925: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6925 : BoxMarginAt BoxTrial.VBox6925.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6925.whole_ok BoxTrial.VBox6925.node_checks (by decide +kernel)
theorem marginK_6925 : BoxMarginAt BoxTrial.VBox6925.target (floorOfK 4000 6925 BoxTrial.VBox6925.target) :=
  boxMarginAt_mono marginAt_6925 (by decide +kernel)
open private BoxTrial.VBox6927.whole_ok BoxTrial.VBox6927.node_checks BoxTrial.VBox6927.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6927
/-- archive line 6927: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6927 : BoxMarginAt BoxTrial.VBox6927.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6927.whole_ok BoxTrial.VBox6927.node_checks (by decide +kernel)
theorem marginK_6927 : BoxMarginAt BoxTrial.VBox6927.target (floorOfK 4000 6927 BoxTrial.VBox6927.target) :=
  boxMarginAt_mono marginAt_6927 (by decide +kernel)
open private BoxTrial.VBox6933.whole_ok BoxTrial.VBox6933.node_checks BoxTrial.VBox6933.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6933
/-- archive line 6933: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6933 : BoxMarginAt BoxTrial.VBox6933.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6933.whole_ok BoxTrial.VBox6933.node_checks (by decide +kernel)
theorem marginK_6933 : BoxMarginAt BoxTrial.VBox6933.target (floorOfK 4000 6933 BoxTrial.VBox6933.target) :=
  boxMarginAt_mono marginAt_6933 (by decide +kernel)
open private BoxTrial.VBox6935.whole_ok BoxTrial.VBox6935.node_checks BoxTrial.VBox6935.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6935
/-- archive line 6935: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6935 : BoxMarginAt BoxTrial.VBox6935.target (31/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6935.whole_ok BoxTrial.VBox6935.node_checks (by decide +kernel)
theorem marginK_6935 : BoxMarginAt BoxTrial.VBox6935.target (floorOfK 4000 6935 BoxTrial.VBox6935.target) :=
  boxMarginAt_mono marginAt_6935 (by decide +kernel)
open private BoxTrial.VBox6936.whole_ok BoxTrial.VBox6936.node_checks BoxTrial.VBox6936.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6936
/-- archive line 6936: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6936 : BoxMarginAt BoxTrial.VBox6936.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6936.whole_ok BoxTrial.VBox6936.node_checks (by decide +kernel)
theorem marginK_6936 : BoxMarginAt BoxTrial.VBox6936.target (floorOfK 4000 6936 BoxTrial.VBox6936.target) :=
  boxMarginAt_mono marginAt_6936 (by decide +kernel)
open private BoxTrial.VBox6938.whole_ok BoxTrial.VBox6938.node_checks BoxTrial.VBox6938.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6938
/-- archive line 6938: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6938 : BoxMarginAt BoxTrial.VBox6938.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6938.whole_ok BoxTrial.VBox6938.node_checks (by decide +kernel)
theorem marginK_6938 : BoxMarginAt BoxTrial.VBox6938.target (floorOfK 4000 6938 BoxTrial.VBox6938.target) :=
  boxMarginAt_mono marginAt_6938 (by decide +kernel)
open private BoxTrial.VBox6940.whole_ok BoxTrial.VBox6940.node_checks BoxTrial.VBox6940.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6940
/-- archive line 6940: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6940 : BoxMarginAt BoxTrial.VBox6940.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox6940.whole_ok BoxTrial.VBox6940.node_checks (by decide +kernel)
theorem marginK_6940 : BoxMarginAt BoxTrial.VBox6940.target (floorOfK 4000 6940 BoxTrial.VBox6940.target) :=
  boxMarginAt_mono marginAt_6940 (by decide +kernel)
open private BoxTrial.VBox6941.whole_ok BoxTrial.VBox6941.node_checks BoxTrial.VBox6941.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6941
/-- archive line 6941: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6941 : BoxMarginAt BoxTrial.VBox6941.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6941.whole_ok BoxTrial.VBox6941.node_checks (by decide +kernel)
theorem marginK_6941 : BoxMarginAt BoxTrial.VBox6941.target (floorOfK 4000 6941 BoxTrial.VBox6941.target) :=
  boxMarginAt_mono marginAt_6941 (by decide +kernel)
open private BoxTrial.VBox6945.whole_ok BoxTrial.VBox6945.node_checks BoxTrial.VBox6945.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6945
/-- archive line 6945: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6945 : BoxMarginAt BoxTrial.VBox6945.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6945.whole_ok BoxTrial.VBox6945.node_checks (by decide +kernel)
theorem marginK_6945 : BoxMarginAt BoxTrial.VBox6945.target (floorOfK 4000 6945 BoxTrial.VBox6945.target) :=
  boxMarginAt_mono marginAt_6945 (by decide +kernel)
open private BoxTrial.VBox6946.whole_ok BoxTrial.VBox6946.node_checks BoxTrial.VBox6946.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6946
/-- archive line 6946: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6946 : BoxMarginAt BoxTrial.VBox6946.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6946.whole_ok BoxTrial.VBox6946.node_checks (by decide +kernel)
theorem marginK_6946 : BoxMarginAt BoxTrial.VBox6946.target (floorOfK 4000 6946 BoxTrial.VBox6946.target) :=
  boxMarginAt_mono marginAt_6946 (by decide +kernel)
open private BoxTrial.VBox6948.whole_ok BoxTrial.VBox6948.node_checks BoxTrial.VBox6948.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6948
/-- archive line 6948: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6948 : BoxMarginAt BoxTrial.VBox6948.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox6948.whole_ok BoxTrial.VBox6948.node_checks (by decide +kernel)
theorem marginK_6948 : BoxMarginAt BoxTrial.VBox6948.target (floorOfK 4000 6948 BoxTrial.VBox6948.target) :=
  boxMarginAt_mono marginAt_6948 (by decide +kernel)
open private BoxTrial.VBox6949.whole_ok BoxTrial.VBox6949.node_checks BoxTrial.VBox6949.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6949
/-- archive line 6949: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6949 : BoxMarginAt BoxTrial.VBox6949.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6949.whole_ok BoxTrial.VBox6949.node_checks (by decide +kernel)
theorem marginK_6949 : BoxMarginAt BoxTrial.VBox6949.target (floorOfK 4000 6949 BoxTrial.VBox6949.target) :=
  boxMarginAt_mono marginAt_6949 (by decide +kernel)
open private BoxTrial.VBox6952.whole_ok BoxTrial.VBox6952.node_checks BoxTrial.VBox6952.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6952
/-- archive line 6952: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6952 : BoxMarginAt BoxTrial.VBox6952.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6952.whole_ok BoxTrial.VBox6952.node_checks (by decide +kernel)
theorem marginK_6952 : BoxMarginAt BoxTrial.VBox6952.target (floorOfK 4000 6952 BoxTrial.VBox6952.target) :=
  boxMarginAt_mono marginAt_6952 (by decide +kernel)
open private BoxTrial.VBox6953.whole_ok BoxTrial.VBox6953.node_checks BoxTrial.VBox6953.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6953
/-- archive line 6953: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6953 : BoxMarginAt BoxTrial.VBox6953.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6953.whole_ok BoxTrial.VBox6953.node_checks (by decide +kernel)
theorem marginK_6953 : BoxMarginAt BoxTrial.VBox6953.target (floorOfK 4000 6953 BoxTrial.VBox6953.target) :=
  boxMarginAt_mono marginAt_6953 (by decide +kernel)
open private BoxTrial.VBox6955.whole_ok BoxTrial.VBox6955.node_checks BoxTrial.VBox6955.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6955
/-- archive line 6955: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6955 : BoxMarginAt BoxTrial.VBox6955.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6955.whole_ok BoxTrial.VBox6955.node_checks (by decide +kernel)
theorem marginK_6955 : BoxMarginAt BoxTrial.VBox6955.target (floorOfK 4000 6955 BoxTrial.VBox6955.target) :=
  boxMarginAt_mono marginAt_6955 (by decide +kernel)
open private BoxTrial.VBox6956.whole_ok BoxTrial.VBox6956.node_checks BoxTrial.VBox6956.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6956
/-- archive line 6956: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6956 : BoxMarginAt BoxTrial.VBox6956.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6956.whole_ok BoxTrial.VBox6956.node_checks (by decide +kernel)
theorem marginK_6956 : BoxMarginAt BoxTrial.VBox6956.target (floorOfK 4000 6956 BoxTrial.VBox6956.target) :=
  boxMarginAt_mono marginAt_6956 (by decide +kernel)
open private BoxTrial.VBox6961.whole_ok BoxTrial.VBox6961.node_checks BoxTrial.VBox6961.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6961
/-- archive line 6961: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6961 : BoxMarginAt BoxTrial.VBox6961.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6961.whole_ok BoxTrial.VBox6961.node_checks (by decide +kernel)
theorem marginK_6961 : BoxMarginAt BoxTrial.VBox6961.target (floorOfK 4000 6961 BoxTrial.VBox6961.target) :=
  boxMarginAt_mono marginAt_6961 (by decide +kernel)
open private BoxTrial.VBox6962.whole_ok BoxTrial.VBox6962.node_checks BoxTrial.VBox6962.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6962
/-- archive line 6962: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6962 : BoxMarginAt BoxTrial.VBox6962.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6962.whole_ok BoxTrial.VBox6962.node_checks (by decide +kernel)
theorem marginK_6962 : BoxMarginAt BoxTrial.VBox6962.target (floorOfK 4000 6962 BoxTrial.VBox6962.target) :=
  boxMarginAt_mono marginAt_6962 (by decide +kernel)
open private BoxTrial.VBox6964.whole_ok BoxTrial.VBox6964.node_checks BoxTrial.VBox6964.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6964
/-- archive line 6964: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6964 : BoxMarginAt BoxTrial.VBox6964.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6964.whole_ok BoxTrial.VBox6964.node_checks (by decide +kernel)
theorem marginK_6964 : BoxMarginAt BoxTrial.VBox6964.target (floorOfK 4000 6964 BoxTrial.VBox6964.target) :=
  boxMarginAt_mono marginAt_6964 (by decide +kernel)
open private BoxTrial.VBox6965.whole_ok BoxTrial.VBox6965.node_checks BoxTrial.VBox6965.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6965
/-- archive line 6965: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6965 : BoxMarginAt BoxTrial.VBox6965.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6965.whole_ok BoxTrial.VBox6965.node_checks (by decide +kernel)
theorem marginK_6965 : BoxMarginAt BoxTrial.VBox6965.target (floorOfK 4000 6965 BoxTrial.VBox6965.target) :=
  boxMarginAt_mono marginAt_6965 (by decide +kernel)
open private BoxTrial.VBox6968.whole_ok BoxTrial.VBox6968.node_checks BoxTrial.VBox6968.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6968
/-- archive line 6968: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6968 : BoxMarginAt BoxTrial.VBox6968.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6968.whole_ok BoxTrial.VBox6968.node_checks (by decide +kernel)
theorem marginK_6968 : BoxMarginAt BoxTrial.VBox6968.target (floorOfK 4000 6968 BoxTrial.VBox6968.target) :=
  boxMarginAt_mono marginAt_6968 (by decide +kernel)
open private BoxTrial.VBox6969.whole_ok BoxTrial.VBox6969.node_checks BoxTrial.VBox6969.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6969
/-- archive line 6969: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6969 : BoxMarginAt BoxTrial.VBox6969.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6969.whole_ok BoxTrial.VBox6969.node_checks (by decide +kernel)
theorem marginK_6969 : BoxMarginAt BoxTrial.VBox6969.target (floorOfK 4000 6969 BoxTrial.VBox6969.target) :=
  boxMarginAt_mono marginAt_6969 (by decide +kernel)
open private BoxTrial.VBox6971.whole_ok BoxTrial.VBox6971.node_checks BoxTrial.VBox6971.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6971
/-- archive line 6971: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6971 : BoxMarginAt BoxTrial.VBox6971.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6971.whole_ok BoxTrial.VBox6971.node_checks (by decide +kernel)
theorem marginK_6971 : BoxMarginAt BoxTrial.VBox6971.target (floorOfK 4000 6971 BoxTrial.VBox6971.target) :=
  boxMarginAt_mono marginAt_6971 (by decide +kernel)
open private BoxTrial.VBox6972.whole_ok BoxTrial.VBox6972.node_checks BoxTrial.VBox6972.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6972
/-- archive line 6972: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6972 : BoxMarginAt BoxTrial.VBox6972.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6972.whole_ok BoxTrial.VBox6972.node_checks (by decide +kernel)
theorem marginK_6972 : BoxMarginAt BoxTrial.VBox6972.target (floorOfK 4000 6972 BoxTrial.VBox6972.target) :=
  boxMarginAt_mono marginAt_6972 (by decide +kernel)
open private BoxTrial.VBox6976.whole_ok BoxTrial.VBox6976.node_checks BoxTrial.VBox6976.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6976
/-- archive line 6976: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6976 : BoxMarginAt BoxTrial.VBox6976.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6976.whole_ok BoxTrial.VBox6976.node_checks (by decide +kernel)
theorem marginK_6976 : BoxMarginAt BoxTrial.VBox6976.target (floorOfK 4000 6976 BoxTrial.VBox6976.target) :=
  boxMarginAt_mono marginAt_6976 (by decide +kernel)
open private BoxTrial.VBox6977.whole_ok BoxTrial.VBox6977.node_checks BoxTrial.VBox6977.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6977
/-- archive line 6977: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6977 : BoxMarginAt BoxTrial.VBox6977.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6977.whole_ok BoxTrial.VBox6977.node_checks (by decide +kernel)
theorem marginK_6977 : BoxMarginAt BoxTrial.VBox6977.target (floorOfK 4000 6977 BoxTrial.VBox6977.target) :=
  boxMarginAt_mono marginAt_6977 (by decide +kernel)
open private BoxTrial.VBox6979.whole_ok BoxTrial.VBox6979.node_checks BoxTrial.VBox6979.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6979
/-- archive line 6979: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6979 : BoxMarginAt BoxTrial.VBox6979.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox6979.whole_ok BoxTrial.VBox6979.node_checks (by decide +kernel)
theorem marginK_6979 : BoxMarginAt BoxTrial.VBox6979.target (floorOfK 4000 6979 BoxTrial.VBox6979.target) :=
  boxMarginAt_mono marginAt_6979 (by decide +kernel)
open private BoxTrial.VBox6983.whole_ok BoxTrial.VBox6983.node_checks BoxTrial.VBox6983.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6983
/-- archive line 6983: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6983 : BoxMarginAt BoxTrial.VBox6983.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6983.whole_ok BoxTrial.VBox6983.node_checks (by decide +kernel)
theorem marginK_6983 : BoxMarginAt BoxTrial.VBox6983.target (floorOfK 4000 6983 BoxTrial.VBox6983.target) :=
  boxMarginAt_mono marginAt_6983 (by decide +kernel)
open private BoxTrial.VBox6991.whole_ok BoxTrial.VBox6991.node_checks BoxTrial.VBox6991.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6991
/-- archive line 6991: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6991 : BoxMarginAt BoxTrial.VBox6991.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6991.whole_ok BoxTrial.VBox6991.node_checks (by decide +kernel)
theorem marginK_6991 : BoxMarginAt BoxTrial.VBox6991.target (floorOfK 4000 6991 BoxTrial.VBox6991.target) :=
  boxMarginAt_mono marginAt_6991 (by decide +kernel)
open private BoxTrial.VBox6993.whole_ok BoxTrial.VBox6993.node_checks BoxTrial.VBox6993.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6993
/-- archive line 6993: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6993 : BoxMarginAt BoxTrial.VBox6993.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6993.whole_ok BoxTrial.VBox6993.node_checks (by decide +kernel)
theorem marginK_6993 : BoxMarginAt BoxTrial.VBox6993.target (floorOfK 4000 6993 BoxTrial.VBox6993.target) :=
  boxMarginAt_mono marginAt_6993 (by decide +kernel)
open private BoxTrial.VBox6994.whole_ok BoxTrial.VBox6994.node_checks BoxTrial.VBox6994.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6994
/-- archive line 6994: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6994 : BoxMarginAt BoxTrial.VBox6994.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6994.whole_ok BoxTrial.VBox6994.node_checks (by decide +kernel)
theorem marginK_6994 : BoxMarginAt BoxTrial.VBox6994.target (floorOfK 4000 6994 BoxTrial.VBox6994.target) :=
  boxMarginAt_mono marginAt_6994 (by decide +kernel)
open private BoxTrial.VBox6997.whole_ok BoxTrial.VBox6997.node_checks BoxTrial.VBox6997.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6997
/-- archive line 6997: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6997 : BoxMarginAt BoxTrial.VBox6997.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6997.whole_ok BoxTrial.VBox6997.node_checks (by decide +kernel)
theorem marginK_6997 : BoxMarginAt BoxTrial.VBox6997.target (floorOfK 4000 6997 BoxTrial.VBox6997.target) :=
  boxMarginAt_mono marginAt_6997 (by decide +kernel)
open private BoxTrial.VBox6998.whole_ok BoxTrial.VBox6998.node_checks BoxTrial.VBox6998.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6998
/-- archive line 6998: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6998 : BoxMarginAt BoxTrial.VBox6998.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6998.whole_ok BoxTrial.VBox6998.node_checks (by decide +kernel)
theorem marginK_6998 : BoxMarginAt BoxTrial.VBox6998.target (floorOfK 4000 6998 BoxTrial.VBox6998.target) :=
  boxMarginAt_mono marginAt_6998 (by decide +kernel)
open private BoxTrial.VBox7000.whole_ok BoxTrial.VBox7000.node_checks BoxTrial.VBox7000.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7000
/-- archive line 7000: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7000 : BoxMarginAt BoxTrial.VBox7000.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7000.whole_ok BoxTrial.VBox7000.node_checks (by decide +kernel)
theorem marginK_7000 : BoxMarginAt BoxTrial.VBox7000.target (floorOfK 4000 7000 BoxTrial.VBox7000.target) :=
  boxMarginAt_mono marginAt_7000 (by decide +kernel)
open private BoxTrial.VBox7002.whole_ok BoxTrial.VBox7002.node_checks BoxTrial.VBox7002.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7002
/-- archive line 7002: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7002 : BoxMarginAt BoxTrial.VBox7002.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7002.whole_ok BoxTrial.VBox7002.node_checks (by decide +kernel)
theorem marginK_7002 : BoxMarginAt BoxTrial.VBox7002.target (floorOfK 4000 7002 BoxTrial.VBox7002.target) :=
  boxMarginAt_mono marginAt_7002 (by decide +kernel)
open private BoxTrial.VBox7003.whole_ok BoxTrial.VBox7003.node_checks BoxTrial.VBox7003.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7003
/-- archive line 7003: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7003 : BoxMarginAt BoxTrial.VBox7003.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox7003.whole_ok BoxTrial.VBox7003.node_checks (by decide +kernel)
theorem marginK_7003 : BoxMarginAt BoxTrial.VBox7003.target (floorOfK 4000 7003 BoxTrial.VBox7003.target) :=
  boxMarginAt_mono marginAt_7003 (by decide +kernel)
open private BoxTrial.VBox7007.whole_ok BoxTrial.VBox7007.node_checks BoxTrial.VBox7007.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7007
/-- archive line 7007: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7007 : BoxMarginAt BoxTrial.VBox7007.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7007.whole_ok BoxTrial.VBox7007.node_checks (by decide +kernel)
theorem marginK_7007 : BoxMarginAt BoxTrial.VBox7007.target (floorOfK 4000 7007 BoxTrial.VBox7007.target) :=
  boxMarginAt_mono marginAt_7007 (by decide +kernel)
open private BoxTrial.VBox7008.whole_ok BoxTrial.VBox7008.node_checks BoxTrial.VBox7008.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7008
/-- archive line 7008: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7008 : BoxMarginAt BoxTrial.VBox7008.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7008.whole_ok BoxTrial.VBox7008.node_checks (by decide +kernel)
theorem marginK_7008 : BoxMarginAt BoxTrial.VBox7008.target (floorOfK 4000 7008 BoxTrial.VBox7008.target) :=
  boxMarginAt_mono marginAt_7008 (by decide +kernel)
end BoxTrial.VAt_c050
