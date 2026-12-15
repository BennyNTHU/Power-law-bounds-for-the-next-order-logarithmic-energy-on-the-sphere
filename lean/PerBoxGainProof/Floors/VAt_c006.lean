import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox855
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox856
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox858
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox859
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox862
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox863
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox865
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox866
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox870
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox873
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox879
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox885
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox892
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox895
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox901
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox907
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox918
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox919
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox921
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox922
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox925
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox926
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox928
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox929
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox933
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox935
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox937
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox938
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox942
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox943
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox945
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox946
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox950
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox953
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox956
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox961
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox964
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox972
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox973
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox976
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox977
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox979
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox980
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox984
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox985
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox987
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox988
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox993
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox994
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox997
namespace BoxTrial.VAt_c006
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox855.whole_ok BoxTrial.VBox855.node_checks BoxTrial.VBox855.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox855
/-- archive line 855: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_855 : BoxMarginAt BoxTrial.VBox855.target (17/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox855.whole_ok BoxTrial.VBox855.node_checks (by decide +kernel)
theorem marginK_855 : BoxMarginAt BoxTrial.VBox855.target (floorOfK 4000 855 BoxTrial.VBox855.target) :=
  boxMarginAt_mono marginAt_855 (by decide +kernel)
open private BoxTrial.VBox856.whole_ok BoxTrial.VBox856.node_checks BoxTrial.VBox856.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox856
/-- archive line 856: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_856 : BoxMarginAt BoxTrial.VBox856.target (17/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox856.whole_ok BoxTrial.VBox856.node_checks (by decide +kernel)
theorem marginK_856 : BoxMarginAt BoxTrial.VBox856.target (floorOfK 4000 856 BoxTrial.VBox856.target) :=
  boxMarginAt_mono marginAt_856 (by decide +kernel)
open private BoxTrial.VBox858.whole_ok BoxTrial.VBox858.node_checks BoxTrial.VBox858.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox858
/-- archive line 858: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_858 : BoxMarginAt BoxTrial.VBox858.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox858.whole_ok BoxTrial.VBox858.node_checks (by decide +kernel)
theorem marginK_858 : BoxMarginAt BoxTrial.VBox858.target (floorOfK 4000 858 BoxTrial.VBox858.target) :=
  boxMarginAt_mono marginAt_858 (by decide +kernel)
open private BoxTrial.VBox859.whole_ok BoxTrial.VBox859.node_checks BoxTrial.VBox859.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox859
/-- archive line 859: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_859 : BoxMarginAt BoxTrial.VBox859.target (4/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox859.whole_ok BoxTrial.VBox859.node_checks (by decide +kernel)
theorem marginK_859 : BoxMarginAt BoxTrial.VBox859.target (floorOfK 4000 859 BoxTrial.VBox859.target) :=
  boxMarginAt_mono marginAt_859 (by decide +kernel)
open private BoxTrial.VBox862.whole_ok BoxTrial.VBox862.node_checks BoxTrial.VBox862.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox862
/-- archive line 862: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_862 : BoxMarginAt BoxTrial.VBox862.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox862.whole_ok BoxTrial.VBox862.node_checks (by decide +kernel)
theorem marginK_862 : BoxMarginAt BoxTrial.VBox862.target (floorOfK 4000 862 BoxTrial.VBox862.target) :=
  boxMarginAt_mono marginAt_862 (by decide +kernel)
open private BoxTrial.VBox863.whole_ok BoxTrial.VBox863.node_checks BoxTrial.VBox863.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox863
/-- archive line 863: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_863 : BoxMarginAt BoxTrial.VBox863.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox863.whole_ok BoxTrial.VBox863.node_checks (by decide +kernel)
theorem marginK_863 : BoxMarginAt BoxTrial.VBox863.target (floorOfK 4000 863 BoxTrial.VBox863.target) :=
  boxMarginAt_mono marginAt_863 (by decide +kernel)
open private BoxTrial.VBox865.whole_ok BoxTrial.VBox865.node_checks BoxTrial.VBox865.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox865
/-- archive line 865: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_865 : BoxMarginAt BoxTrial.VBox865.target (4/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox865.whole_ok BoxTrial.VBox865.node_checks (by decide +kernel)
theorem marginK_865 : BoxMarginAt BoxTrial.VBox865.target (floorOfK 4000 865 BoxTrial.VBox865.target) :=
  boxMarginAt_mono marginAt_865 (by decide +kernel)
open private BoxTrial.VBox866.whole_ok BoxTrial.VBox866.node_checks BoxTrial.VBox866.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox866
/-- archive line 866: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_866 : BoxMarginAt BoxTrial.VBox866.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox866.whole_ok BoxTrial.VBox866.node_checks (by decide +kernel)
theorem marginK_866 : BoxMarginAt BoxTrial.VBox866.target (floorOfK 4000 866 BoxTrial.VBox866.target) :=
  boxMarginAt_mono marginAt_866 (by decide +kernel)
open private BoxTrial.VBox870.whole_ok BoxTrial.VBox870.node_checks BoxTrial.VBox870.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox870
/-- archive line 870: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_870 : BoxMarginAt BoxTrial.VBox870.target (17/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox870.whole_ok BoxTrial.VBox870.node_checks (by decide +kernel)
theorem marginK_870 : BoxMarginAt BoxTrial.VBox870.target (floorOfK 4000 870 BoxTrial.VBox870.target) :=
  boxMarginAt_mono marginAt_870 (by decide +kernel)
open private BoxTrial.VBox873.whole_ok BoxTrial.VBox873.node_checks BoxTrial.VBox873.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox873
/-- archive line 873: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_873 : BoxMarginAt BoxTrial.VBox873.target (1/20 : ℚ) :=
  valueMarginAt BoxTrial.VBox873.whole_ok BoxTrial.VBox873.node_checks (by decide +kernel)
theorem marginK_873 : BoxMarginAt BoxTrial.VBox873.target (floorOfK 4000 873 BoxTrial.VBox873.target) :=
  boxMarginAt_mono marginAt_873 (by decide +kernel)
open private BoxTrial.VBox879.whole_ok BoxTrial.VBox879.node_checks BoxTrial.VBox879.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox879
/-- archive line 879: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_879 : BoxMarginAt BoxTrial.VBox879.target (27/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox879.whole_ok BoxTrial.VBox879.node_checks (by decide +kernel)
theorem marginK_879 : BoxMarginAt BoxTrial.VBox879.target (floorOfK 4000 879 BoxTrial.VBox879.target) :=
  boxMarginAt_mono marginAt_879 (by decide +kernel)
open private BoxTrial.VBox885.whole_ok BoxTrial.VBox885.node_checks BoxTrial.VBox885.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox885
/-- archive line 885: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_885 : BoxMarginAt BoxTrial.VBox885.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox885.whole_ok BoxTrial.VBox885.node_checks (by decide +kernel)
theorem marginK_885 : BoxMarginAt BoxTrial.VBox885.target (floorOfK 4000 885 BoxTrial.VBox885.target) :=
  boxMarginAt_mono marginAt_885 (by decide +kernel)
open private BoxTrial.VBox892.whole_ok BoxTrial.VBox892.node_checks BoxTrial.VBox892.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox892
/-- archive line 892: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_892 : BoxMarginAt BoxTrial.VBox892.target (33/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox892.whole_ok BoxTrial.VBox892.node_checks (by decide +kernel)
theorem marginK_892 : BoxMarginAt BoxTrial.VBox892.target (floorOfK 4000 892 BoxTrial.VBox892.target) :=
  boxMarginAt_mono marginAt_892 (by decide +kernel)
open private BoxTrial.VBox895.whole_ok BoxTrial.VBox895.node_checks BoxTrial.VBox895.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox895
/-- archive line 895: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_895 : BoxMarginAt BoxTrial.VBox895.target (6/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox895.whole_ok BoxTrial.VBox895.node_checks (by decide +kernel)
theorem marginK_895 : BoxMarginAt BoxTrial.VBox895.target (floorOfK 4000 895 BoxTrial.VBox895.target) :=
  boxMarginAt_mono marginAt_895 (by decide +kernel)
open private BoxTrial.VBox901.whole_ok BoxTrial.VBox901.node_checks BoxTrial.VBox901.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox901
/-- archive line 901: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_901 : BoxMarginAt BoxTrial.VBox901.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox901.whole_ok BoxTrial.VBox901.node_checks (by decide +kernel)
theorem marginK_901 : BoxMarginAt BoxTrial.VBox901.target (floorOfK 4000 901 BoxTrial.VBox901.target) :=
  boxMarginAt_mono marginAt_901 (by decide +kernel)
open private BoxTrial.VBox907.whole_ok BoxTrial.VBox907.node_checks BoxTrial.VBox907.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox907
/-- archive line 907: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_907 : BoxMarginAt BoxTrial.VBox907.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox907.whole_ok BoxTrial.VBox907.node_checks (by decide +kernel)
theorem marginK_907 : BoxMarginAt BoxTrial.VBox907.target (floorOfK 4000 907 BoxTrial.VBox907.target) :=
  boxMarginAt_mono marginAt_907 (by decide +kernel)
open private BoxTrial.VBox918.whole_ok BoxTrial.VBox918.node_checks BoxTrial.VBox918.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox918
/-- archive line 918: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_918 : BoxMarginAt BoxTrial.VBox918.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox918.whole_ok BoxTrial.VBox918.node_checks (by decide +kernel)
theorem marginK_918 : BoxMarginAt BoxTrial.VBox918.target (floorOfK 4000 918 BoxTrial.VBox918.target) :=
  boxMarginAt_mono marginAt_918 (by decide +kernel)
open private BoxTrial.VBox919.whole_ok BoxTrial.VBox919.node_checks BoxTrial.VBox919.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox919
/-- archive line 919: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_919 : BoxMarginAt BoxTrial.VBox919.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox919.whole_ok BoxTrial.VBox919.node_checks (by decide +kernel)
theorem marginK_919 : BoxMarginAt BoxTrial.VBox919.target (floorOfK 4000 919 BoxTrial.VBox919.target) :=
  boxMarginAt_mono marginAt_919 (by decide +kernel)
open private BoxTrial.VBox921.whole_ok BoxTrial.VBox921.node_checks BoxTrial.VBox921.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox921
/-- archive line 921: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_921 : BoxMarginAt BoxTrial.VBox921.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox921.whole_ok BoxTrial.VBox921.node_checks (by decide +kernel)
theorem marginK_921 : BoxMarginAt BoxTrial.VBox921.target (floorOfK 4000 921 BoxTrial.VBox921.target) :=
  boxMarginAt_mono marginAt_921 (by decide +kernel)
open private BoxTrial.VBox922.whole_ok BoxTrial.VBox922.node_checks BoxTrial.VBox922.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox922
/-- archive line 922: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_922 : BoxMarginAt BoxTrial.VBox922.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox922.whole_ok BoxTrial.VBox922.node_checks (by decide +kernel)
theorem marginK_922 : BoxMarginAt BoxTrial.VBox922.target (floorOfK 4000 922 BoxTrial.VBox922.target) :=
  boxMarginAt_mono marginAt_922 (by decide +kernel)
open private BoxTrial.VBox925.whole_ok BoxTrial.VBox925.node_checks BoxTrial.VBox925.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox925
/-- archive line 925: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_925 : BoxMarginAt BoxTrial.VBox925.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox925.whole_ok BoxTrial.VBox925.node_checks (by decide +kernel)
theorem marginK_925 : BoxMarginAt BoxTrial.VBox925.target (floorOfK 4000 925 BoxTrial.VBox925.target) :=
  boxMarginAt_mono marginAt_925 (by decide +kernel)
open private BoxTrial.VBox926.whole_ok BoxTrial.VBox926.node_checks BoxTrial.VBox926.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox926
/-- archive line 926: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_926 : BoxMarginAt BoxTrial.VBox926.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox926.whole_ok BoxTrial.VBox926.node_checks (by decide +kernel)
theorem marginK_926 : BoxMarginAt BoxTrial.VBox926.target (floorOfK 4000 926 BoxTrial.VBox926.target) :=
  boxMarginAt_mono marginAt_926 (by decide +kernel)
open private BoxTrial.VBox928.whole_ok BoxTrial.VBox928.node_checks BoxTrial.VBox928.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox928
/-- archive line 928: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_928 : BoxMarginAt BoxTrial.VBox928.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox928.whole_ok BoxTrial.VBox928.node_checks (by decide +kernel)
theorem marginK_928 : BoxMarginAt BoxTrial.VBox928.target (floorOfK 4000 928 BoxTrial.VBox928.target) :=
  boxMarginAt_mono marginAt_928 (by decide +kernel)
open private BoxTrial.VBox929.whole_ok BoxTrial.VBox929.node_checks BoxTrial.VBox929.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox929
/-- archive line 929: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_929 : BoxMarginAt BoxTrial.VBox929.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox929.whole_ok BoxTrial.VBox929.node_checks (by decide +kernel)
theorem marginK_929 : BoxMarginAt BoxTrial.VBox929.target (floorOfK 4000 929 BoxTrial.VBox929.target) :=
  boxMarginAt_mono marginAt_929 (by decide +kernel)
open private BoxTrial.VBox933.whole_ok BoxTrial.VBox933.node_checks BoxTrial.VBox933.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox933
/-- archive line 933: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_933 : BoxMarginAt BoxTrial.VBox933.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox933.whole_ok BoxTrial.VBox933.node_checks (by decide +kernel)
theorem marginK_933 : BoxMarginAt BoxTrial.VBox933.target (floorOfK 4000 933 BoxTrial.VBox933.target) :=
  boxMarginAt_mono marginAt_933 (by decide +kernel)
open private BoxTrial.VBox935.whole_ok BoxTrial.VBox935.node_checks BoxTrial.VBox935.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox935
/-- archive line 935: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_935 : BoxMarginAt BoxTrial.VBox935.target (9/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox935.whole_ok BoxTrial.VBox935.node_checks (by decide +kernel)
theorem marginK_935 : BoxMarginAt BoxTrial.VBox935.target (floorOfK 4000 935 BoxTrial.VBox935.target) :=
  boxMarginAt_mono marginAt_935 (by decide +kernel)
open private BoxTrial.VBox937.whole_ok BoxTrial.VBox937.node_checks BoxTrial.VBox937.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox937
/-- archive line 937: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_937 : BoxMarginAt BoxTrial.VBox937.target (11/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox937.whole_ok BoxTrial.VBox937.node_checks (by decide +kernel)
theorem marginK_937 : BoxMarginAt BoxTrial.VBox937.target (floorOfK 4000 937 BoxTrial.VBox937.target) :=
  boxMarginAt_mono marginAt_937 (by decide +kernel)
open private BoxTrial.VBox938.whole_ok BoxTrial.VBox938.node_checks BoxTrial.VBox938.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox938
/-- archive line 938: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_938 : BoxMarginAt BoxTrial.VBox938.target (43/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox938.whole_ok BoxTrial.VBox938.node_checks (by decide +kernel)
theorem marginK_938 : BoxMarginAt BoxTrial.VBox938.target (floorOfK 4000 938 BoxTrial.VBox938.target) :=
  boxMarginAt_mono marginAt_938 (by decide +kernel)
open private BoxTrial.VBox942.whole_ok BoxTrial.VBox942.node_checks BoxTrial.VBox942.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox942
/-- archive line 942: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_942 : BoxMarginAt BoxTrial.VBox942.target (43/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox942.whole_ok BoxTrial.VBox942.node_checks (by decide +kernel)
theorem marginK_942 : BoxMarginAt BoxTrial.VBox942.target (floorOfK 4000 942 BoxTrial.VBox942.target) :=
  boxMarginAt_mono marginAt_942 (by decide +kernel)
open private BoxTrial.VBox943.whole_ok BoxTrial.VBox943.node_checks BoxTrial.VBox943.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox943
/-- archive line 943: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_943 : BoxMarginAt BoxTrial.VBox943.target (11/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox943.whole_ok BoxTrial.VBox943.node_checks (by decide +kernel)
theorem marginK_943 : BoxMarginAt BoxTrial.VBox943.target (floorOfK 4000 943 BoxTrial.VBox943.target) :=
  boxMarginAt_mono marginAt_943 (by decide +kernel)
open private BoxTrial.VBox945.whole_ok BoxTrial.VBox945.node_checks BoxTrial.VBox945.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox945
/-- archive line 945: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_945 : BoxMarginAt BoxTrial.VBox945.target (43/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox945.whole_ok BoxTrial.VBox945.node_checks (by decide +kernel)
theorem marginK_945 : BoxMarginAt BoxTrial.VBox945.target (floorOfK 4000 945 BoxTrial.VBox945.target) :=
  boxMarginAt_mono marginAt_945 (by decide +kernel)
open private BoxTrial.VBox946.whole_ok BoxTrial.VBox946.node_checks BoxTrial.VBox946.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox946
/-- archive line 946: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_946 : BoxMarginAt BoxTrial.VBox946.target (11/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox946.whole_ok BoxTrial.VBox946.node_checks (by decide +kernel)
theorem marginK_946 : BoxMarginAt BoxTrial.VBox946.target (floorOfK 4000 946 BoxTrial.VBox946.target) :=
  boxMarginAt_mono marginAt_946 (by decide +kernel)
open private BoxTrial.VBox950.whole_ok BoxTrial.VBox950.node_checks BoxTrial.VBox950.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox950
/-- archive line 950: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_950 : BoxMarginAt BoxTrial.VBox950.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox950.whole_ok BoxTrial.VBox950.node_checks (by decide +kernel)
theorem marginK_950 : BoxMarginAt BoxTrial.VBox950.target (floorOfK 4000 950 BoxTrial.VBox950.target) :=
  boxMarginAt_mono marginAt_950 (by decide +kernel)
open private BoxTrial.VBox953.whole_ok BoxTrial.VBox953.node_checks BoxTrial.VBox953.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox953
/-- archive line 953: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_953 : BoxMarginAt BoxTrial.VBox953.target (43/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox953.whole_ok BoxTrial.VBox953.node_checks (by decide +kernel)
theorem marginK_953 : BoxMarginAt BoxTrial.VBox953.target (floorOfK 4000 953 BoxTrial.VBox953.target) :=
  boxMarginAt_mono marginAt_953 (by decide +kernel)
open private BoxTrial.VBox956.whole_ok BoxTrial.VBox956.node_checks BoxTrial.VBox956.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox956
/-- archive line 956: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_956 : BoxMarginAt BoxTrial.VBox956.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox956.whole_ok BoxTrial.VBox956.node_checks (by decide +kernel)
theorem marginK_956 : BoxMarginAt BoxTrial.VBox956.target (floorOfK 4000 956 BoxTrial.VBox956.target) :=
  boxMarginAt_mono marginAt_956 (by decide +kernel)
open private BoxTrial.VBox961.whole_ok BoxTrial.VBox961.node_checks BoxTrial.VBox961.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox961
/-- archive line 961: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_961 : BoxMarginAt BoxTrial.VBox961.target (21/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox961.whole_ok BoxTrial.VBox961.node_checks (by decide +kernel)
theorem marginK_961 : BoxMarginAt BoxTrial.VBox961.target (floorOfK 4000 961 BoxTrial.VBox961.target) :=
  boxMarginAt_mono marginAt_961 (by decide +kernel)
open private BoxTrial.VBox964.whole_ok BoxTrial.VBox964.node_checks BoxTrial.VBox964.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox964
/-- archive line 964: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_964 : BoxMarginAt BoxTrial.VBox964.target (9/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox964.whole_ok BoxTrial.VBox964.node_checks (by decide +kernel)
theorem marginK_964 : BoxMarginAt BoxTrial.VBox964.target (floorOfK 4000 964 BoxTrial.VBox964.target) :=
  boxMarginAt_mono marginAt_964 (by decide +kernel)
open private BoxTrial.VBox972.whole_ok BoxTrial.VBox972.node_checks BoxTrial.VBox972.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox972
/-- archive line 972: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_972 : BoxMarginAt BoxTrial.VBox972.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox972.whole_ok BoxTrial.VBox972.node_checks (by decide +kernel)
theorem marginK_972 : BoxMarginAt BoxTrial.VBox972.target (floorOfK 4000 972 BoxTrial.VBox972.target) :=
  boxMarginAt_mono marginAt_972 (by decide +kernel)
open private BoxTrial.VBox973.whole_ok BoxTrial.VBox973.node_checks BoxTrial.VBox973.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox973
/-- archive line 973: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_973 : BoxMarginAt BoxTrial.VBox973.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox973.whole_ok BoxTrial.VBox973.node_checks (by decide +kernel)
theorem marginK_973 : BoxMarginAt BoxTrial.VBox973.target (floorOfK 4000 973 BoxTrial.VBox973.target) :=
  boxMarginAt_mono marginAt_973 (by decide +kernel)
open private BoxTrial.VBox976.whole_ok BoxTrial.VBox976.node_checks BoxTrial.VBox976.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox976
/-- archive line 976: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_976 : BoxMarginAt BoxTrial.VBox976.target (1/25 : ℚ) :=
  valueMarginAt BoxTrial.VBox976.whole_ok BoxTrial.VBox976.node_checks (by decide +kernel)
theorem marginK_976 : BoxMarginAt BoxTrial.VBox976.target (floorOfK 4000 976 BoxTrial.VBox976.target) :=
  boxMarginAt_mono marginAt_976 (by decide +kernel)
open private BoxTrial.VBox977.whole_ok BoxTrial.VBox977.node_checks BoxTrial.VBox977.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox977
/-- archive line 977: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_977 : BoxMarginAt BoxTrial.VBox977.target (1/25 : ℚ) :=
  valueMarginAt BoxTrial.VBox977.whole_ok BoxTrial.VBox977.node_checks (by decide +kernel)
theorem marginK_977 : BoxMarginAt BoxTrial.VBox977.target (floorOfK 4000 977 BoxTrial.VBox977.target) :=
  boxMarginAt_mono marginAt_977 (by decide +kernel)
open private BoxTrial.VBox979.whole_ok BoxTrial.VBox979.node_checks BoxTrial.VBox979.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox979
/-- archive line 979: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_979 : BoxMarginAt BoxTrial.VBox979.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox979.whole_ok BoxTrial.VBox979.node_checks (by decide +kernel)
theorem marginK_979 : BoxMarginAt BoxTrial.VBox979.target (floorOfK 4000 979 BoxTrial.VBox979.target) :=
  boxMarginAt_mono marginAt_979 (by decide +kernel)
open private BoxTrial.VBox980.whole_ok BoxTrial.VBox980.node_checks BoxTrial.VBox980.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox980
/-- archive line 980: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_980 : BoxMarginAt BoxTrial.VBox980.target (37/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox980.whole_ok BoxTrial.VBox980.node_checks (by decide +kernel)
theorem marginK_980 : BoxMarginAt BoxTrial.VBox980.target (floorOfK 4000 980 BoxTrial.VBox980.target) :=
  boxMarginAt_mono marginAt_980 (by decide +kernel)
open private BoxTrial.VBox984.whole_ok BoxTrial.VBox984.node_checks BoxTrial.VBox984.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox984
/-- archive line 984: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_984 : BoxMarginAt BoxTrial.VBox984.target (1/25 : ℚ) :=
  valueMarginAt BoxTrial.VBox984.whole_ok BoxTrial.VBox984.node_checks (by decide +kernel)
theorem marginK_984 : BoxMarginAt BoxTrial.VBox984.target (floorOfK 4000 984 BoxTrial.VBox984.target) :=
  boxMarginAt_mono marginAt_984 (by decide +kernel)
open private BoxTrial.VBox985.whole_ok BoxTrial.VBox985.node_checks BoxTrial.VBox985.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox985
/-- archive line 985: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_985 : BoxMarginAt BoxTrial.VBox985.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox985.whole_ok BoxTrial.VBox985.node_checks (by decide +kernel)
theorem marginK_985 : BoxMarginAt BoxTrial.VBox985.target (floorOfK 4000 985 BoxTrial.VBox985.target) :=
  boxMarginAt_mono marginAt_985 (by decide +kernel)
open private BoxTrial.VBox987.whole_ok BoxTrial.VBox987.node_checks BoxTrial.VBox987.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox987
/-- archive line 987: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_987 : BoxMarginAt BoxTrial.VBox987.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox987.whole_ok BoxTrial.VBox987.node_checks (by decide +kernel)
theorem marginK_987 : BoxMarginAt BoxTrial.VBox987.target (floorOfK 4000 987 BoxTrial.VBox987.target) :=
  boxMarginAt_mono marginAt_987 (by decide +kernel)
open private BoxTrial.VBox988.whole_ok BoxTrial.VBox988.node_checks BoxTrial.VBox988.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox988
/-- archive line 988: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_988 : BoxMarginAt BoxTrial.VBox988.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox988.whole_ok BoxTrial.VBox988.node_checks (by decide +kernel)
theorem marginK_988 : BoxMarginAt BoxTrial.VBox988.target (floorOfK 4000 988 BoxTrial.VBox988.target) :=
  boxMarginAt_mono marginAt_988 (by decide +kernel)
open private BoxTrial.VBox993.whole_ok BoxTrial.VBox993.node_checks BoxTrial.VBox993.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox993
/-- archive line 993: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_993 : BoxMarginAt BoxTrial.VBox993.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox993.whole_ok BoxTrial.VBox993.node_checks (by decide +kernel)
theorem marginK_993 : BoxMarginAt BoxTrial.VBox993.target (floorOfK 4000 993 BoxTrial.VBox993.target) :=
  boxMarginAt_mono marginAt_993 (by decide +kernel)
open private BoxTrial.VBox994.whole_ok BoxTrial.VBox994.node_checks BoxTrial.VBox994.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox994
/-- archive line 994: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_994 : BoxMarginAt BoxTrial.VBox994.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox994.whole_ok BoxTrial.VBox994.node_checks (by decide +kernel)
theorem marginK_994 : BoxMarginAt BoxTrial.VBox994.target (floorOfK 4000 994 BoxTrial.VBox994.target) :=
  boxMarginAt_mono marginAt_994 (by decide +kernel)
open private BoxTrial.VBox997.whole_ok BoxTrial.VBox997.node_checks BoxTrial.VBox997.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox997
/-- archive line 997: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_997 : BoxMarginAt BoxTrial.VBox997.target (37/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox997.whole_ok BoxTrial.VBox997.node_checks (by decide +kernel)
theorem marginK_997 : BoxMarginAt BoxTrial.VBox997.target (floorOfK 4000 997 BoxTrial.VBox997.target) :=
  boxMarginAt_mono marginAt_997 (by decide +kernel)
end BoxTrial.VAt_c006
