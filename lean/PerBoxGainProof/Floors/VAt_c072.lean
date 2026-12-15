import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9901
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9903
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9904
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9907
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9908
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9910
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9911
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9916
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9917
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9919
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9920
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9923
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9924
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9926
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9927
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9931
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9932
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9934
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9935
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9938
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9939
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9941
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9942
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9950
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9952
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9953
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9956
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9957
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9959
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9960
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9964
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9965
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9967
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9968
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9971
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9972
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9975
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9976
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9978
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9979
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9984
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9985
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9987
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9988
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9992
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9993
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9995
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9996
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9999
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10000
namespace BoxTrial.VAt_c072
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox9901.whole_ok BoxTrial.VBox9901.node_checks BoxTrial.VBox9901.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9901
/-- archive line 9901: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9901 : BoxMarginAt BoxTrial.VBox9901.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9901.whole_ok BoxTrial.VBox9901.node_checks (by decide +kernel)
theorem marginK_9901 : BoxMarginAt BoxTrial.VBox9901.target (floorOfK 4000 9901 BoxTrial.VBox9901.target) :=
  boxMarginAt_mono marginAt_9901 (by decide +kernel)
open private BoxTrial.VBox9903.whole_ok BoxTrial.VBox9903.node_checks BoxTrial.VBox9903.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9903
/-- archive line 9903: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9903 : BoxMarginAt BoxTrial.VBox9903.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9903.whole_ok BoxTrial.VBox9903.node_checks (by decide +kernel)
theorem marginK_9903 : BoxMarginAt BoxTrial.VBox9903.target (floorOfK 4000 9903 BoxTrial.VBox9903.target) :=
  boxMarginAt_mono marginAt_9903 (by decide +kernel)
open private BoxTrial.VBox9904.whole_ok BoxTrial.VBox9904.node_checks BoxTrial.VBox9904.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9904
/-- archive line 9904: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9904 : BoxMarginAt BoxTrial.VBox9904.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9904.whole_ok BoxTrial.VBox9904.node_checks (by decide +kernel)
theorem marginK_9904 : BoxMarginAt BoxTrial.VBox9904.target (floorOfK 4000 9904 BoxTrial.VBox9904.target) :=
  boxMarginAt_mono marginAt_9904 (by decide +kernel)
open private BoxTrial.VBox9907.whole_ok BoxTrial.VBox9907.node_checks BoxTrial.VBox9907.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9907
/-- archive line 9907: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9907 : BoxMarginAt BoxTrial.VBox9907.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox9907.whole_ok BoxTrial.VBox9907.node_checks (by decide +kernel)
theorem marginK_9907 : BoxMarginAt BoxTrial.VBox9907.target (floorOfK 4000 9907 BoxTrial.VBox9907.target) :=
  boxMarginAt_mono marginAt_9907 (by decide +kernel)
open private BoxTrial.VBox9908.whole_ok BoxTrial.VBox9908.node_checks BoxTrial.VBox9908.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9908
/-- archive line 9908: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9908 : BoxMarginAt BoxTrial.VBox9908.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9908.whole_ok BoxTrial.VBox9908.node_checks (by decide +kernel)
theorem marginK_9908 : BoxMarginAt BoxTrial.VBox9908.target (floorOfK 4000 9908 BoxTrial.VBox9908.target) :=
  boxMarginAt_mono marginAt_9908 (by decide +kernel)
open private BoxTrial.VBox9910.whole_ok BoxTrial.VBox9910.node_checks BoxTrial.VBox9910.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9910
/-- archive line 9910: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9910 : BoxMarginAt BoxTrial.VBox9910.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9910.whole_ok BoxTrial.VBox9910.node_checks (by decide +kernel)
theorem marginK_9910 : BoxMarginAt BoxTrial.VBox9910.target (floorOfK 4000 9910 BoxTrial.VBox9910.target) :=
  boxMarginAt_mono marginAt_9910 (by decide +kernel)
open private BoxTrial.VBox9911.whole_ok BoxTrial.VBox9911.node_checks BoxTrial.VBox9911.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9911
/-- archive line 9911: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9911 : BoxMarginAt BoxTrial.VBox9911.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9911.whole_ok BoxTrial.VBox9911.node_checks (by decide +kernel)
theorem marginK_9911 : BoxMarginAt BoxTrial.VBox9911.target (floorOfK 4000 9911 BoxTrial.VBox9911.target) :=
  boxMarginAt_mono marginAt_9911 (by decide +kernel)
open private BoxTrial.VBox9916.whole_ok BoxTrial.VBox9916.node_checks BoxTrial.VBox9916.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9916
/-- archive line 9916: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9916 : BoxMarginAt BoxTrial.VBox9916.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9916.whole_ok BoxTrial.VBox9916.node_checks (by decide +kernel)
theorem marginK_9916 : BoxMarginAt BoxTrial.VBox9916.target (floorOfK 4000 9916 BoxTrial.VBox9916.target) :=
  boxMarginAt_mono marginAt_9916 (by decide +kernel)
open private BoxTrial.VBox9917.whole_ok BoxTrial.VBox9917.node_checks BoxTrial.VBox9917.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9917
/-- archive line 9917: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9917 : BoxMarginAt BoxTrial.VBox9917.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9917.whole_ok BoxTrial.VBox9917.node_checks (by decide +kernel)
theorem marginK_9917 : BoxMarginAt BoxTrial.VBox9917.target (floorOfK 4000 9917 BoxTrial.VBox9917.target) :=
  boxMarginAt_mono marginAt_9917 (by decide +kernel)
open private BoxTrial.VBox9919.whole_ok BoxTrial.VBox9919.node_checks BoxTrial.VBox9919.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9919
/-- archive line 9919: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9919 : BoxMarginAt BoxTrial.VBox9919.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9919.whole_ok BoxTrial.VBox9919.node_checks (by decide +kernel)
theorem marginK_9919 : BoxMarginAt BoxTrial.VBox9919.target (floorOfK 4000 9919 BoxTrial.VBox9919.target) :=
  boxMarginAt_mono marginAt_9919 (by decide +kernel)
open private BoxTrial.VBox9920.whole_ok BoxTrial.VBox9920.node_checks BoxTrial.VBox9920.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9920
/-- archive line 9920: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9920 : BoxMarginAt BoxTrial.VBox9920.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9920.whole_ok BoxTrial.VBox9920.node_checks (by decide +kernel)
theorem marginK_9920 : BoxMarginAt BoxTrial.VBox9920.target (floorOfK 4000 9920 BoxTrial.VBox9920.target) :=
  boxMarginAt_mono marginAt_9920 (by decide +kernel)
open private BoxTrial.VBox9923.whole_ok BoxTrial.VBox9923.node_checks BoxTrial.VBox9923.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9923
/-- archive line 9923: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9923 : BoxMarginAt BoxTrial.VBox9923.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9923.whole_ok BoxTrial.VBox9923.node_checks (by decide +kernel)
theorem marginK_9923 : BoxMarginAt BoxTrial.VBox9923.target (floorOfK 4000 9923 BoxTrial.VBox9923.target) :=
  boxMarginAt_mono marginAt_9923 (by decide +kernel)
open private BoxTrial.VBox9924.whole_ok BoxTrial.VBox9924.node_checks BoxTrial.VBox9924.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9924
/-- archive line 9924: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9924 : BoxMarginAt BoxTrial.VBox9924.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox9924.whole_ok BoxTrial.VBox9924.node_checks (by decide +kernel)
theorem marginK_9924 : BoxMarginAt BoxTrial.VBox9924.target (floorOfK 4000 9924 BoxTrial.VBox9924.target) :=
  boxMarginAt_mono marginAt_9924 (by decide +kernel)
open private BoxTrial.VBox9926.whole_ok BoxTrial.VBox9926.node_checks BoxTrial.VBox9926.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9926
/-- archive line 9926: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9926 : BoxMarginAt BoxTrial.VBox9926.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9926.whole_ok BoxTrial.VBox9926.node_checks (by decide +kernel)
theorem marginK_9926 : BoxMarginAt BoxTrial.VBox9926.target (floorOfK 4000 9926 BoxTrial.VBox9926.target) :=
  boxMarginAt_mono marginAt_9926 (by decide +kernel)
open private BoxTrial.VBox9927.whole_ok BoxTrial.VBox9927.node_checks BoxTrial.VBox9927.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9927
/-- archive line 9927: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9927 : BoxMarginAt BoxTrial.VBox9927.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9927.whole_ok BoxTrial.VBox9927.node_checks (by decide +kernel)
theorem marginK_9927 : BoxMarginAt BoxTrial.VBox9927.target (floorOfK 4000 9927 BoxTrial.VBox9927.target) :=
  boxMarginAt_mono marginAt_9927 (by decide +kernel)
open private BoxTrial.VBox9931.whole_ok BoxTrial.VBox9931.node_checks BoxTrial.VBox9931.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9931
/-- archive line 9931: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9931 : BoxMarginAt BoxTrial.VBox9931.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9931.whole_ok BoxTrial.VBox9931.node_checks (by decide +kernel)
theorem marginK_9931 : BoxMarginAt BoxTrial.VBox9931.target (floorOfK 4000 9931 BoxTrial.VBox9931.target) :=
  boxMarginAt_mono marginAt_9931 (by decide +kernel)
open private BoxTrial.VBox9932.whole_ok BoxTrial.VBox9932.node_checks BoxTrial.VBox9932.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9932
/-- archive line 9932: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9932 : BoxMarginAt BoxTrial.VBox9932.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9932.whole_ok BoxTrial.VBox9932.node_checks (by decide +kernel)
theorem marginK_9932 : BoxMarginAt BoxTrial.VBox9932.target (floorOfK 4000 9932 BoxTrial.VBox9932.target) :=
  boxMarginAt_mono marginAt_9932 (by decide +kernel)
open private BoxTrial.VBox9934.whole_ok BoxTrial.VBox9934.node_checks BoxTrial.VBox9934.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9934
/-- archive line 9934: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9934 : BoxMarginAt BoxTrial.VBox9934.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9934.whole_ok BoxTrial.VBox9934.node_checks (by decide +kernel)
theorem marginK_9934 : BoxMarginAt BoxTrial.VBox9934.target (floorOfK 4000 9934 BoxTrial.VBox9934.target) :=
  boxMarginAt_mono marginAt_9934 (by decide +kernel)
open private BoxTrial.VBox9935.whole_ok BoxTrial.VBox9935.node_checks BoxTrial.VBox9935.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9935
/-- archive line 9935: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9935 : BoxMarginAt BoxTrial.VBox9935.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9935.whole_ok BoxTrial.VBox9935.node_checks (by decide +kernel)
theorem marginK_9935 : BoxMarginAt BoxTrial.VBox9935.target (floorOfK 4000 9935 BoxTrial.VBox9935.target) :=
  boxMarginAt_mono marginAt_9935 (by decide +kernel)
open private BoxTrial.VBox9938.whole_ok BoxTrial.VBox9938.node_checks BoxTrial.VBox9938.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9938
/-- archive line 9938: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9938 : BoxMarginAt BoxTrial.VBox9938.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9938.whole_ok BoxTrial.VBox9938.node_checks (by decide +kernel)
theorem marginK_9938 : BoxMarginAt BoxTrial.VBox9938.target (floorOfK 4000 9938 BoxTrial.VBox9938.target) :=
  boxMarginAt_mono marginAt_9938 (by decide +kernel)
open private BoxTrial.VBox9939.whole_ok BoxTrial.VBox9939.node_checks BoxTrial.VBox9939.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9939
/-- archive line 9939: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9939 : BoxMarginAt BoxTrial.VBox9939.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9939.whole_ok BoxTrial.VBox9939.node_checks (by decide +kernel)
theorem marginK_9939 : BoxMarginAt BoxTrial.VBox9939.target (floorOfK 4000 9939 BoxTrial.VBox9939.target) :=
  boxMarginAt_mono marginAt_9939 (by decide +kernel)
open private BoxTrial.VBox9941.whole_ok BoxTrial.VBox9941.node_checks BoxTrial.VBox9941.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9941
/-- archive line 9941: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9941 : BoxMarginAt BoxTrial.VBox9941.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9941.whole_ok BoxTrial.VBox9941.node_checks (by decide +kernel)
theorem marginK_9941 : BoxMarginAt BoxTrial.VBox9941.target (floorOfK 4000 9941 BoxTrial.VBox9941.target) :=
  boxMarginAt_mono marginAt_9941 (by decide +kernel)
open private BoxTrial.VBox9942.whole_ok BoxTrial.VBox9942.node_checks BoxTrial.VBox9942.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9942
/-- archive line 9942: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9942 : BoxMarginAt BoxTrial.VBox9942.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9942.whole_ok BoxTrial.VBox9942.node_checks (by decide +kernel)
theorem marginK_9942 : BoxMarginAt BoxTrial.VBox9942.target (floorOfK 4000 9942 BoxTrial.VBox9942.target) :=
  boxMarginAt_mono marginAt_9942 (by decide +kernel)
open private BoxTrial.VBox9950.whole_ok BoxTrial.VBox9950.node_checks BoxTrial.VBox9950.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9950
/-- archive line 9950: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9950 : BoxMarginAt BoxTrial.VBox9950.target (49/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9950.whole_ok BoxTrial.VBox9950.node_checks (by decide +kernel)
theorem marginK_9950 : BoxMarginAt BoxTrial.VBox9950.target (floorOfK 4000 9950 BoxTrial.VBox9950.target) :=
  boxMarginAt_mono marginAt_9950 (by decide +kernel)
open private BoxTrial.VBox9952.whole_ok BoxTrial.VBox9952.node_checks BoxTrial.VBox9952.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9952
/-- archive line 9952: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9952 : BoxMarginAt BoxTrial.VBox9952.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9952.whole_ok BoxTrial.VBox9952.node_checks (by decide +kernel)
theorem marginK_9952 : BoxMarginAt BoxTrial.VBox9952.target (floorOfK 4000 9952 BoxTrial.VBox9952.target) :=
  boxMarginAt_mono marginAt_9952 (by decide +kernel)
open private BoxTrial.VBox9953.whole_ok BoxTrial.VBox9953.node_checks BoxTrial.VBox9953.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9953
/-- archive line 9953: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9953 : BoxMarginAt BoxTrial.VBox9953.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9953.whole_ok BoxTrial.VBox9953.node_checks (by decide +kernel)
theorem marginK_9953 : BoxMarginAt BoxTrial.VBox9953.target (floorOfK 4000 9953 BoxTrial.VBox9953.target) :=
  boxMarginAt_mono marginAt_9953 (by decide +kernel)
open private BoxTrial.VBox9956.whole_ok BoxTrial.VBox9956.node_checks BoxTrial.VBox9956.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9956
/-- archive line 9956: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9956 : BoxMarginAt BoxTrial.VBox9956.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9956.whole_ok BoxTrial.VBox9956.node_checks (by decide +kernel)
theorem marginK_9956 : BoxMarginAt BoxTrial.VBox9956.target (floorOfK 4000 9956 BoxTrial.VBox9956.target) :=
  boxMarginAt_mono marginAt_9956 (by decide +kernel)
open private BoxTrial.VBox9957.whole_ok BoxTrial.VBox9957.node_checks BoxTrial.VBox9957.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9957
/-- archive line 9957: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9957 : BoxMarginAt BoxTrial.VBox9957.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9957.whole_ok BoxTrial.VBox9957.node_checks (by decide +kernel)
theorem marginK_9957 : BoxMarginAt BoxTrial.VBox9957.target (floorOfK 4000 9957 BoxTrial.VBox9957.target) :=
  boxMarginAt_mono marginAt_9957 (by decide +kernel)
open private BoxTrial.VBox9959.whole_ok BoxTrial.VBox9959.node_checks BoxTrial.VBox9959.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9959
/-- archive line 9959: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9959 : BoxMarginAt BoxTrial.VBox9959.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9959.whole_ok BoxTrial.VBox9959.node_checks (by decide +kernel)
theorem marginK_9959 : BoxMarginAt BoxTrial.VBox9959.target (floorOfK 4000 9959 BoxTrial.VBox9959.target) :=
  boxMarginAt_mono marginAt_9959 (by decide +kernel)
open private BoxTrial.VBox9960.whole_ok BoxTrial.VBox9960.node_checks BoxTrial.VBox9960.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9960
/-- archive line 9960: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9960 : BoxMarginAt BoxTrial.VBox9960.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9960.whole_ok BoxTrial.VBox9960.node_checks (by decide +kernel)
theorem marginK_9960 : BoxMarginAt BoxTrial.VBox9960.target (floorOfK 4000 9960 BoxTrial.VBox9960.target) :=
  boxMarginAt_mono marginAt_9960 (by decide +kernel)
open private BoxTrial.VBox9964.whole_ok BoxTrial.VBox9964.node_checks BoxTrial.VBox9964.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9964
/-- archive line 9964: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9964 : BoxMarginAt BoxTrial.VBox9964.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9964.whole_ok BoxTrial.VBox9964.node_checks (by decide +kernel)
theorem marginK_9964 : BoxMarginAt BoxTrial.VBox9964.target (floorOfK 4000 9964 BoxTrial.VBox9964.target) :=
  boxMarginAt_mono marginAt_9964 (by decide +kernel)
open private BoxTrial.VBox9965.whole_ok BoxTrial.VBox9965.node_checks BoxTrial.VBox9965.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9965
/-- archive line 9965: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9965 : BoxMarginAt BoxTrial.VBox9965.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9965.whole_ok BoxTrial.VBox9965.node_checks (by decide +kernel)
theorem marginK_9965 : BoxMarginAt BoxTrial.VBox9965.target (floorOfK 4000 9965 BoxTrial.VBox9965.target) :=
  boxMarginAt_mono marginAt_9965 (by decide +kernel)
open private BoxTrial.VBox9967.whole_ok BoxTrial.VBox9967.node_checks BoxTrial.VBox9967.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9967
/-- archive line 9967: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9967 : BoxMarginAt BoxTrial.VBox9967.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9967.whole_ok BoxTrial.VBox9967.node_checks (by decide +kernel)
theorem marginK_9967 : BoxMarginAt BoxTrial.VBox9967.target (floorOfK 4000 9967 BoxTrial.VBox9967.target) :=
  boxMarginAt_mono marginAt_9967 (by decide +kernel)
open private BoxTrial.VBox9968.whole_ok BoxTrial.VBox9968.node_checks BoxTrial.VBox9968.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9968
/-- archive line 9968: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9968 : BoxMarginAt BoxTrial.VBox9968.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9968.whole_ok BoxTrial.VBox9968.node_checks (by decide +kernel)
theorem marginK_9968 : BoxMarginAt BoxTrial.VBox9968.target (floorOfK 4000 9968 BoxTrial.VBox9968.target) :=
  boxMarginAt_mono marginAt_9968 (by decide +kernel)
open private BoxTrial.VBox9971.whole_ok BoxTrial.VBox9971.node_checks BoxTrial.VBox9971.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9971
/-- archive line 9971: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9971 : BoxMarginAt BoxTrial.VBox9971.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9971.whole_ok BoxTrial.VBox9971.node_checks (by decide +kernel)
theorem marginK_9971 : BoxMarginAt BoxTrial.VBox9971.target (floorOfK 4000 9971 BoxTrial.VBox9971.target) :=
  boxMarginAt_mono marginAt_9971 (by decide +kernel)
open private BoxTrial.VBox9972.whole_ok BoxTrial.VBox9972.node_checks BoxTrial.VBox9972.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9972
/-- archive line 9972: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9972 : BoxMarginAt BoxTrial.VBox9972.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9972.whole_ok BoxTrial.VBox9972.node_checks (by decide +kernel)
theorem marginK_9972 : BoxMarginAt BoxTrial.VBox9972.target (floorOfK 4000 9972 BoxTrial.VBox9972.target) :=
  boxMarginAt_mono marginAt_9972 (by decide +kernel)
open private BoxTrial.VBox9975.whole_ok BoxTrial.VBox9975.node_checks BoxTrial.VBox9975.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9975
/-- archive line 9975: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9975 : BoxMarginAt BoxTrial.VBox9975.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9975.whole_ok BoxTrial.VBox9975.node_checks (by decide +kernel)
theorem marginK_9975 : BoxMarginAt BoxTrial.VBox9975.target (floorOfK 4000 9975 BoxTrial.VBox9975.target) :=
  boxMarginAt_mono marginAt_9975 (by decide +kernel)
open private BoxTrial.VBox9976.whole_ok BoxTrial.VBox9976.node_checks BoxTrial.VBox9976.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9976
/-- archive line 9976: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9976 : BoxMarginAt BoxTrial.VBox9976.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9976.whole_ok BoxTrial.VBox9976.node_checks (by decide +kernel)
theorem marginK_9976 : BoxMarginAt BoxTrial.VBox9976.target (floorOfK 4000 9976 BoxTrial.VBox9976.target) :=
  boxMarginAt_mono marginAt_9976 (by decide +kernel)
open private BoxTrial.VBox9978.whole_ok BoxTrial.VBox9978.node_checks BoxTrial.VBox9978.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9978
/-- archive line 9978: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9978 : BoxMarginAt BoxTrial.VBox9978.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9978.whole_ok BoxTrial.VBox9978.node_checks (by decide +kernel)
theorem marginK_9978 : BoxMarginAt BoxTrial.VBox9978.target (floorOfK 4000 9978 BoxTrial.VBox9978.target) :=
  boxMarginAt_mono marginAt_9978 (by decide +kernel)
open private BoxTrial.VBox9979.whole_ok BoxTrial.VBox9979.node_checks BoxTrial.VBox9979.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9979
/-- archive line 9979: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9979 : BoxMarginAt BoxTrial.VBox9979.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9979.whole_ok BoxTrial.VBox9979.node_checks (by decide +kernel)
theorem marginK_9979 : BoxMarginAt BoxTrial.VBox9979.target (floorOfK 4000 9979 BoxTrial.VBox9979.target) :=
  boxMarginAt_mono marginAt_9979 (by decide +kernel)
open private BoxTrial.VBox9984.whole_ok BoxTrial.VBox9984.node_checks BoxTrial.VBox9984.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9984
/-- archive line 9984: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9984 : BoxMarginAt BoxTrial.VBox9984.target (89/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9984.whole_ok BoxTrial.VBox9984.node_checks (by decide +kernel)
theorem marginK_9984 : BoxMarginAt BoxTrial.VBox9984.target (floorOfK 4000 9984 BoxTrial.VBox9984.target) :=
  boxMarginAt_mono marginAt_9984 (by decide +kernel)
open private BoxTrial.VBox9985.whole_ok BoxTrial.VBox9985.node_checks BoxTrial.VBox9985.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9985
/-- archive line 9985: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9985 : BoxMarginAt BoxTrial.VBox9985.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9985.whole_ok BoxTrial.VBox9985.node_checks (by decide +kernel)
theorem marginK_9985 : BoxMarginAt BoxTrial.VBox9985.target (floorOfK 4000 9985 BoxTrial.VBox9985.target) :=
  boxMarginAt_mono marginAt_9985 (by decide +kernel)
open private BoxTrial.VBox9987.whole_ok BoxTrial.VBox9987.node_checks BoxTrial.VBox9987.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9987
/-- archive line 9987: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9987 : BoxMarginAt BoxTrial.VBox9987.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9987.whole_ok BoxTrial.VBox9987.node_checks (by decide +kernel)
theorem marginK_9987 : BoxMarginAt BoxTrial.VBox9987.target (floorOfK 4000 9987 BoxTrial.VBox9987.target) :=
  boxMarginAt_mono marginAt_9987 (by decide +kernel)
open private BoxTrial.VBox9988.whole_ok BoxTrial.VBox9988.node_checks BoxTrial.VBox9988.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9988
/-- archive line 9988: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9988 : BoxMarginAt BoxTrial.VBox9988.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9988.whole_ok BoxTrial.VBox9988.node_checks (by decide +kernel)
theorem marginK_9988 : BoxMarginAt BoxTrial.VBox9988.target (floorOfK 4000 9988 BoxTrial.VBox9988.target) :=
  boxMarginAt_mono marginAt_9988 (by decide +kernel)
open private BoxTrial.VBox9992.whole_ok BoxTrial.VBox9992.node_checks BoxTrial.VBox9992.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9992
/-- archive line 9992: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9992 : BoxMarginAt BoxTrial.VBox9992.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9992.whole_ok BoxTrial.VBox9992.node_checks (by decide +kernel)
theorem marginK_9992 : BoxMarginAt BoxTrial.VBox9992.target (floorOfK 4000 9992 BoxTrial.VBox9992.target) :=
  boxMarginAt_mono marginAt_9992 (by decide +kernel)
open private BoxTrial.VBox9993.whole_ok BoxTrial.VBox9993.node_checks BoxTrial.VBox9993.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9993
/-- archive line 9993: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9993 : BoxMarginAt BoxTrial.VBox9993.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9993.whole_ok BoxTrial.VBox9993.node_checks (by decide +kernel)
theorem marginK_9993 : BoxMarginAt BoxTrial.VBox9993.target (floorOfK 4000 9993 BoxTrial.VBox9993.target) :=
  boxMarginAt_mono marginAt_9993 (by decide +kernel)
open private BoxTrial.VBox9995.whole_ok BoxTrial.VBox9995.node_checks BoxTrial.VBox9995.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9995
/-- archive line 9995: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9995 : BoxMarginAt BoxTrial.VBox9995.target (33/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9995.whole_ok BoxTrial.VBox9995.node_checks (by decide +kernel)
theorem marginK_9995 : BoxMarginAt BoxTrial.VBox9995.target (floorOfK 4000 9995 BoxTrial.VBox9995.target) :=
  boxMarginAt_mono marginAt_9995 (by decide +kernel)
open private BoxTrial.VBox9996.whole_ok BoxTrial.VBox9996.node_checks BoxTrial.VBox9996.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9996
/-- archive line 9996: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9996 : BoxMarginAt BoxTrial.VBox9996.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9996.whole_ok BoxTrial.VBox9996.node_checks (by decide +kernel)
theorem marginK_9996 : BoxMarginAt BoxTrial.VBox9996.target (floorOfK 4000 9996 BoxTrial.VBox9996.target) :=
  boxMarginAt_mono marginAt_9996 (by decide +kernel)
open private BoxTrial.VBox9999.whole_ok BoxTrial.VBox9999.node_checks BoxTrial.VBox9999.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9999
/-- archive line 9999: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9999 : BoxMarginAt BoxTrial.VBox9999.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9999.whole_ok BoxTrial.VBox9999.node_checks (by decide +kernel)
theorem marginK_9999 : BoxMarginAt BoxTrial.VBox9999.target (floorOfK 4000 9999 BoxTrial.VBox9999.target) :=
  boxMarginAt_mono marginAt_9999 (by decide +kernel)
open private BoxTrial.VBox10000.whole_ok BoxTrial.VBox10000.node_checks BoxTrial.VBox10000.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10000
/-- archive line 10000: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10000 : BoxMarginAt BoxTrial.VBox10000.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10000.whole_ok BoxTrial.VBox10000.node_checks (by decide +kernel)
theorem marginK_10000 : BoxMarginAt BoxTrial.VBox10000.target (floorOfK 4000 10000 BoxTrial.VBox10000.target) :=
  boxMarginAt_mono marginAt_10000 (by decide +kernel)
end BoxTrial.VAt_c072
