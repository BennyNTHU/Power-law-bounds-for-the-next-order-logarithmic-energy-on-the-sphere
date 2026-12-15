import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11878
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11880
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11881
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11885
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11886
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11888
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11889
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11892
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11893
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11895
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11896
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11903
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11904
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11906
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11907
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11910
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11911
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11913
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11914
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11918
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11919
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11921
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11923
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11924
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11927
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11928
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11930
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11932
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11933
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11938
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11939
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11941
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11942
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11945
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11946
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11948
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11950
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11951
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11956
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11957
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11960
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11961
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11963
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11964
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11968
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11969
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11971
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11972
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11975
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11976
namespace BoxTrial.VAt_c080
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox11878.whole_ok BoxTrial.VBox11878.node_checks BoxTrial.VBox11878.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11878
/-- archive line 11878: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11878 : BoxMarginAt BoxTrial.VBox11878.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11878.whole_ok BoxTrial.VBox11878.node_checks (by decide +kernel)
theorem marginK_11878 : BoxMarginAt BoxTrial.VBox11878.target (floorOfK 4000 11878 BoxTrial.VBox11878.target) :=
  boxMarginAt_mono marginAt_11878 (by decide +kernel)
open private BoxTrial.VBox11880.whole_ok BoxTrial.VBox11880.node_checks BoxTrial.VBox11880.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11880
/-- archive line 11880: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11880 : BoxMarginAt BoxTrial.VBox11880.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox11880.whole_ok BoxTrial.VBox11880.node_checks (by decide +kernel)
theorem marginK_11880 : BoxMarginAt BoxTrial.VBox11880.target (floorOfK 4000 11880 BoxTrial.VBox11880.target) :=
  boxMarginAt_mono marginAt_11880 (by decide +kernel)
open private BoxTrial.VBox11881.whole_ok BoxTrial.VBox11881.node_checks BoxTrial.VBox11881.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11881
/-- archive line 11881: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11881 : BoxMarginAt BoxTrial.VBox11881.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11881.whole_ok BoxTrial.VBox11881.node_checks (by decide +kernel)
theorem marginK_11881 : BoxMarginAt BoxTrial.VBox11881.target (floorOfK 4000 11881 BoxTrial.VBox11881.target) :=
  boxMarginAt_mono marginAt_11881 (by decide +kernel)
open private BoxTrial.VBox11885.whole_ok BoxTrial.VBox11885.node_checks BoxTrial.VBox11885.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11885
/-- archive line 11885: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11885 : BoxMarginAt BoxTrial.VBox11885.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11885.whole_ok BoxTrial.VBox11885.node_checks (by decide +kernel)
theorem marginK_11885 : BoxMarginAt BoxTrial.VBox11885.target (floorOfK 4000 11885 BoxTrial.VBox11885.target) :=
  boxMarginAt_mono marginAt_11885 (by decide +kernel)
open private BoxTrial.VBox11886.whole_ok BoxTrial.VBox11886.node_checks BoxTrial.VBox11886.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11886
/-- archive line 11886: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11886 : BoxMarginAt BoxTrial.VBox11886.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11886.whole_ok BoxTrial.VBox11886.node_checks (by decide +kernel)
theorem marginK_11886 : BoxMarginAt BoxTrial.VBox11886.target (floorOfK 4000 11886 BoxTrial.VBox11886.target) :=
  boxMarginAt_mono marginAt_11886 (by decide +kernel)
open private BoxTrial.VBox11888.whole_ok BoxTrial.VBox11888.node_checks BoxTrial.VBox11888.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11888
/-- archive line 11888: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11888 : BoxMarginAt BoxTrial.VBox11888.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11888.whole_ok BoxTrial.VBox11888.node_checks (by decide +kernel)
theorem marginK_11888 : BoxMarginAt BoxTrial.VBox11888.target (floorOfK 4000 11888 BoxTrial.VBox11888.target) :=
  boxMarginAt_mono marginAt_11888 (by decide +kernel)
open private BoxTrial.VBox11889.whole_ok BoxTrial.VBox11889.node_checks BoxTrial.VBox11889.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11889
/-- archive line 11889: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11889 : BoxMarginAt BoxTrial.VBox11889.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11889.whole_ok BoxTrial.VBox11889.node_checks (by decide +kernel)
theorem marginK_11889 : BoxMarginAt BoxTrial.VBox11889.target (floorOfK 4000 11889 BoxTrial.VBox11889.target) :=
  boxMarginAt_mono marginAt_11889 (by decide +kernel)
open private BoxTrial.VBox11892.whole_ok BoxTrial.VBox11892.node_checks BoxTrial.VBox11892.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11892
/-- archive line 11892: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11892 : BoxMarginAt BoxTrial.VBox11892.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11892.whole_ok BoxTrial.VBox11892.node_checks (by decide +kernel)
theorem marginK_11892 : BoxMarginAt BoxTrial.VBox11892.target (floorOfK 4000 11892 BoxTrial.VBox11892.target) :=
  boxMarginAt_mono marginAt_11892 (by decide +kernel)
open private BoxTrial.VBox11893.whole_ok BoxTrial.VBox11893.node_checks BoxTrial.VBox11893.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11893
/-- archive line 11893: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11893 : BoxMarginAt BoxTrial.VBox11893.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11893.whole_ok BoxTrial.VBox11893.node_checks (by decide +kernel)
theorem marginK_11893 : BoxMarginAt BoxTrial.VBox11893.target (floorOfK 4000 11893 BoxTrial.VBox11893.target) :=
  boxMarginAt_mono marginAt_11893 (by decide +kernel)
open private BoxTrial.VBox11895.whole_ok BoxTrial.VBox11895.node_checks BoxTrial.VBox11895.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11895
/-- archive line 11895: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11895 : BoxMarginAt BoxTrial.VBox11895.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11895.whole_ok BoxTrial.VBox11895.node_checks (by decide +kernel)
theorem marginK_11895 : BoxMarginAt BoxTrial.VBox11895.target (floorOfK 4000 11895 BoxTrial.VBox11895.target) :=
  boxMarginAt_mono marginAt_11895 (by decide +kernel)
open private BoxTrial.VBox11896.whole_ok BoxTrial.VBox11896.node_checks BoxTrial.VBox11896.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11896
/-- archive line 11896: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11896 : BoxMarginAt BoxTrial.VBox11896.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11896.whole_ok BoxTrial.VBox11896.node_checks (by decide +kernel)
theorem marginK_11896 : BoxMarginAt BoxTrial.VBox11896.target (floorOfK 4000 11896 BoxTrial.VBox11896.target) :=
  boxMarginAt_mono marginAt_11896 (by decide +kernel)
open private BoxTrial.VBox11903.whole_ok BoxTrial.VBox11903.node_checks BoxTrial.VBox11903.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11903
/-- archive line 11903: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11903 : BoxMarginAt BoxTrial.VBox11903.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox11903.whole_ok BoxTrial.VBox11903.node_checks (by decide +kernel)
theorem marginK_11903 : BoxMarginAt BoxTrial.VBox11903.target (floorOfK 4000 11903 BoxTrial.VBox11903.target) :=
  boxMarginAt_mono marginAt_11903 (by decide +kernel)
open private BoxTrial.VBox11904.whole_ok BoxTrial.VBox11904.node_checks BoxTrial.VBox11904.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11904
/-- archive line 11904: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11904 : BoxMarginAt BoxTrial.VBox11904.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11904.whole_ok BoxTrial.VBox11904.node_checks (by decide +kernel)
theorem marginK_11904 : BoxMarginAt BoxTrial.VBox11904.target (floorOfK 4000 11904 BoxTrial.VBox11904.target) :=
  boxMarginAt_mono marginAt_11904 (by decide +kernel)
open private BoxTrial.VBox11906.whole_ok BoxTrial.VBox11906.node_checks BoxTrial.VBox11906.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11906
/-- archive line 11906: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11906 : BoxMarginAt BoxTrial.VBox11906.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11906.whole_ok BoxTrial.VBox11906.node_checks (by decide +kernel)
theorem marginK_11906 : BoxMarginAt BoxTrial.VBox11906.target (floorOfK 4000 11906 BoxTrial.VBox11906.target) :=
  boxMarginAt_mono marginAt_11906 (by decide +kernel)
open private BoxTrial.VBox11907.whole_ok BoxTrial.VBox11907.node_checks BoxTrial.VBox11907.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11907
/-- archive line 11907: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11907 : BoxMarginAt BoxTrial.VBox11907.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11907.whole_ok BoxTrial.VBox11907.node_checks (by decide +kernel)
theorem marginK_11907 : BoxMarginAt BoxTrial.VBox11907.target (floorOfK 4000 11907 BoxTrial.VBox11907.target) :=
  boxMarginAt_mono marginAt_11907 (by decide +kernel)
open private BoxTrial.VBox11910.whole_ok BoxTrial.VBox11910.node_checks BoxTrial.VBox11910.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11910
/-- archive line 11910: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11910 : BoxMarginAt BoxTrial.VBox11910.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11910.whole_ok BoxTrial.VBox11910.node_checks (by decide +kernel)
theorem marginK_11910 : BoxMarginAt BoxTrial.VBox11910.target (floorOfK 4000 11910 BoxTrial.VBox11910.target) :=
  boxMarginAt_mono marginAt_11910 (by decide +kernel)
open private BoxTrial.VBox11911.whole_ok BoxTrial.VBox11911.node_checks BoxTrial.VBox11911.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11911
/-- archive line 11911: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11911 : BoxMarginAt BoxTrial.VBox11911.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox11911.whole_ok BoxTrial.VBox11911.node_checks (by decide +kernel)
theorem marginK_11911 : BoxMarginAt BoxTrial.VBox11911.target (floorOfK 4000 11911 BoxTrial.VBox11911.target) :=
  boxMarginAt_mono marginAt_11911 (by decide +kernel)
open private BoxTrial.VBox11913.whole_ok BoxTrial.VBox11913.node_checks BoxTrial.VBox11913.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11913
/-- archive line 11913: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11913 : BoxMarginAt BoxTrial.VBox11913.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11913.whole_ok BoxTrial.VBox11913.node_checks (by decide +kernel)
theorem marginK_11913 : BoxMarginAt BoxTrial.VBox11913.target (floorOfK 4000 11913 BoxTrial.VBox11913.target) :=
  boxMarginAt_mono marginAt_11913 (by decide +kernel)
open private BoxTrial.VBox11914.whole_ok BoxTrial.VBox11914.node_checks BoxTrial.VBox11914.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11914
/-- archive line 11914: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11914 : BoxMarginAt BoxTrial.VBox11914.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox11914.whole_ok BoxTrial.VBox11914.node_checks (by decide +kernel)
theorem marginK_11914 : BoxMarginAt BoxTrial.VBox11914.target (floorOfK 4000 11914 BoxTrial.VBox11914.target) :=
  boxMarginAt_mono marginAt_11914 (by decide +kernel)
open private BoxTrial.VBox11918.whole_ok BoxTrial.VBox11918.node_checks BoxTrial.VBox11918.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11918
/-- archive line 11918: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11918 : BoxMarginAt BoxTrial.VBox11918.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11918.whole_ok BoxTrial.VBox11918.node_checks (by decide +kernel)
theorem marginK_11918 : BoxMarginAt BoxTrial.VBox11918.target (floorOfK 4000 11918 BoxTrial.VBox11918.target) :=
  boxMarginAt_mono marginAt_11918 (by decide +kernel)
open private BoxTrial.VBox11919.whole_ok BoxTrial.VBox11919.node_checks BoxTrial.VBox11919.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11919
/-- archive line 11919: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11919 : BoxMarginAt BoxTrial.VBox11919.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11919.whole_ok BoxTrial.VBox11919.node_checks (by decide +kernel)
theorem marginK_11919 : BoxMarginAt BoxTrial.VBox11919.target (floorOfK 4000 11919 BoxTrial.VBox11919.target) :=
  boxMarginAt_mono marginAt_11919 (by decide +kernel)
open private BoxTrial.VBox11921.whole_ok BoxTrial.VBox11921.node_checks BoxTrial.VBox11921.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11921
/-- archive line 11921: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11921 : BoxMarginAt BoxTrial.VBox11921.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11921.whole_ok BoxTrial.VBox11921.node_checks (by decide +kernel)
theorem marginK_11921 : BoxMarginAt BoxTrial.VBox11921.target (floorOfK 4000 11921 BoxTrial.VBox11921.target) :=
  boxMarginAt_mono marginAt_11921 (by decide +kernel)
open private BoxTrial.VBox11923.whole_ok BoxTrial.VBox11923.node_checks BoxTrial.VBox11923.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11923
/-- archive line 11923: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11923 : BoxMarginAt BoxTrial.VBox11923.target (77/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11923.whole_ok BoxTrial.VBox11923.node_checks (by decide +kernel)
theorem marginK_11923 : BoxMarginAt BoxTrial.VBox11923.target (floorOfK 4000 11923 BoxTrial.VBox11923.target) :=
  boxMarginAt_mono marginAt_11923 (by decide +kernel)
open private BoxTrial.VBox11924.whole_ok BoxTrial.VBox11924.node_checks BoxTrial.VBox11924.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11924
/-- archive line 11924: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11924 : BoxMarginAt BoxTrial.VBox11924.target (81/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11924.whole_ok BoxTrial.VBox11924.node_checks (by decide +kernel)
theorem marginK_11924 : BoxMarginAt BoxTrial.VBox11924.target (floorOfK 4000 11924 BoxTrial.VBox11924.target) :=
  boxMarginAt_mono marginAt_11924 (by decide +kernel)
open private BoxTrial.VBox11927.whole_ok BoxTrial.VBox11927.node_checks BoxTrial.VBox11927.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11927
/-- archive line 11927: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11927 : BoxMarginAt BoxTrial.VBox11927.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11927.whole_ok BoxTrial.VBox11927.node_checks (by decide +kernel)
theorem marginK_11927 : BoxMarginAt BoxTrial.VBox11927.target (floorOfK 4000 11927 BoxTrial.VBox11927.target) :=
  boxMarginAt_mono marginAt_11927 (by decide +kernel)
open private BoxTrial.VBox11928.whole_ok BoxTrial.VBox11928.node_checks BoxTrial.VBox11928.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11928
/-- archive line 11928: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11928 : BoxMarginAt BoxTrial.VBox11928.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11928.whole_ok BoxTrial.VBox11928.node_checks (by decide +kernel)
theorem marginK_11928 : BoxMarginAt BoxTrial.VBox11928.target (floorOfK 4000 11928 BoxTrial.VBox11928.target) :=
  boxMarginAt_mono marginAt_11928 (by decide +kernel)
open private BoxTrial.VBox11930.whole_ok BoxTrial.VBox11930.node_checks BoxTrial.VBox11930.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11930
/-- archive line 11930: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11930 : BoxMarginAt BoxTrial.VBox11930.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11930.whole_ok BoxTrial.VBox11930.node_checks (by decide +kernel)
theorem marginK_11930 : BoxMarginAt BoxTrial.VBox11930.target (floorOfK 4000 11930 BoxTrial.VBox11930.target) :=
  boxMarginAt_mono marginAt_11930 (by decide +kernel)
open private BoxTrial.VBox11932.whole_ok BoxTrial.VBox11932.node_checks BoxTrial.VBox11932.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11932
/-- archive line 11932: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11932 : BoxMarginAt BoxTrial.VBox11932.target (11/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11932.whole_ok BoxTrial.VBox11932.node_checks (by decide +kernel)
theorem marginK_11932 : BoxMarginAt BoxTrial.VBox11932.target (floorOfK 4000 11932 BoxTrial.VBox11932.target) :=
  boxMarginAt_mono marginAt_11932 (by decide +kernel)
open private BoxTrial.VBox11933.whole_ok BoxTrial.VBox11933.node_checks BoxTrial.VBox11933.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11933
/-- archive line 11933: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11933 : BoxMarginAt BoxTrial.VBox11933.target (97/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11933.whole_ok BoxTrial.VBox11933.node_checks (by decide +kernel)
theorem marginK_11933 : BoxMarginAt BoxTrial.VBox11933.target (floorOfK 4000 11933 BoxTrial.VBox11933.target) :=
  boxMarginAt_mono marginAt_11933 (by decide +kernel)
open private BoxTrial.VBox11938.whole_ok BoxTrial.VBox11938.node_checks BoxTrial.VBox11938.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11938
/-- archive line 11938: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11938 : BoxMarginAt BoxTrial.VBox11938.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11938.whole_ok BoxTrial.VBox11938.node_checks (by decide +kernel)
theorem marginK_11938 : BoxMarginAt BoxTrial.VBox11938.target (floorOfK 4000 11938 BoxTrial.VBox11938.target) :=
  boxMarginAt_mono marginAt_11938 (by decide +kernel)
open private BoxTrial.VBox11939.whole_ok BoxTrial.VBox11939.node_checks BoxTrial.VBox11939.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11939
/-- archive line 11939: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11939 : BoxMarginAt BoxTrial.VBox11939.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11939.whole_ok BoxTrial.VBox11939.node_checks (by decide +kernel)
theorem marginK_11939 : BoxMarginAt BoxTrial.VBox11939.target (floorOfK 4000 11939 BoxTrial.VBox11939.target) :=
  boxMarginAt_mono marginAt_11939 (by decide +kernel)
open private BoxTrial.VBox11941.whole_ok BoxTrial.VBox11941.node_checks BoxTrial.VBox11941.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11941
/-- archive line 11941: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11941 : BoxMarginAt BoxTrial.VBox11941.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11941.whole_ok BoxTrial.VBox11941.node_checks (by decide +kernel)
theorem marginK_11941 : BoxMarginAt BoxTrial.VBox11941.target (floorOfK 4000 11941 BoxTrial.VBox11941.target) :=
  boxMarginAt_mono marginAt_11941 (by decide +kernel)
open private BoxTrial.VBox11942.whole_ok BoxTrial.VBox11942.node_checks BoxTrial.VBox11942.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11942
/-- archive line 11942: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11942 : BoxMarginAt BoxTrial.VBox11942.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11942.whole_ok BoxTrial.VBox11942.node_checks (by decide +kernel)
theorem marginK_11942 : BoxMarginAt BoxTrial.VBox11942.target (floorOfK 4000 11942 BoxTrial.VBox11942.target) :=
  boxMarginAt_mono marginAt_11942 (by decide +kernel)
open private BoxTrial.VBox11945.whole_ok BoxTrial.VBox11945.node_checks BoxTrial.VBox11945.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11945
/-- archive line 11945: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11945 : BoxMarginAt BoxTrial.VBox11945.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11945.whole_ok BoxTrial.VBox11945.node_checks (by decide +kernel)
theorem marginK_11945 : BoxMarginAt BoxTrial.VBox11945.target (floorOfK 4000 11945 BoxTrial.VBox11945.target) :=
  boxMarginAt_mono marginAt_11945 (by decide +kernel)
open private BoxTrial.VBox11946.whole_ok BoxTrial.VBox11946.node_checks BoxTrial.VBox11946.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11946
/-- archive line 11946: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11946 : BoxMarginAt BoxTrial.VBox11946.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11946.whole_ok BoxTrial.VBox11946.node_checks (by decide +kernel)
theorem marginK_11946 : BoxMarginAt BoxTrial.VBox11946.target (floorOfK 4000 11946 BoxTrial.VBox11946.target) :=
  boxMarginAt_mono marginAt_11946 (by decide +kernel)
open private BoxTrial.VBox11948.whole_ok BoxTrial.VBox11948.node_checks BoxTrial.VBox11948.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11948
/-- archive line 11948: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11948 : BoxMarginAt BoxTrial.VBox11948.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11948.whole_ok BoxTrial.VBox11948.node_checks (by decide +kernel)
theorem marginK_11948 : BoxMarginAt BoxTrial.VBox11948.target (floorOfK 4000 11948 BoxTrial.VBox11948.target) :=
  boxMarginAt_mono marginAt_11948 (by decide +kernel)
open private BoxTrial.VBox11950.whole_ok BoxTrial.VBox11950.node_checks BoxTrial.VBox11950.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11950
/-- archive line 11950: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11950 : BoxMarginAt BoxTrial.VBox11950.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11950.whole_ok BoxTrial.VBox11950.node_checks (by decide +kernel)
theorem marginK_11950 : BoxMarginAt BoxTrial.VBox11950.target (floorOfK 4000 11950 BoxTrial.VBox11950.target) :=
  boxMarginAt_mono marginAt_11950 (by decide +kernel)
open private BoxTrial.VBox11951.whole_ok BoxTrial.VBox11951.node_checks BoxTrial.VBox11951.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11951
/-- archive line 11951: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11951 : BoxMarginAt BoxTrial.VBox11951.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11951.whole_ok BoxTrial.VBox11951.node_checks (by decide +kernel)
theorem marginK_11951 : BoxMarginAt BoxTrial.VBox11951.target (floorOfK 4000 11951 BoxTrial.VBox11951.target) :=
  boxMarginAt_mono marginAt_11951 (by decide +kernel)
open private BoxTrial.VBox11956.whole_ok BoxTrial.VBox11956.node_checks BoxTrial.VBox11956.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11956
/-- archive line 11956: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11956 : BoxMarginAt BoxTrial.VBox11956.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11956.whole_ok BoxTrial.VBox11956.node_checks (by decide +kernel)
theorem marginK_11956 : BoxMarginAt BoxTrial.VBox11956.target (floorOfK 4000 11956 BoxTrial.VBox11956.target) :=
  boxMarginAt_mono marginAt_11956 (by decide +kernel)
open private BoxTrial.VBox11957.whole_ok BoxTrial.VBox11957.node_checks BoxTrial.VBox11957.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11957
/-- archive line 11957: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11957 : BoxMarginAt BoxTrial.VBox11957.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11957.whole_ok BoxTrial.VBox11957.node_checks (by decide +kernel)
theorem marginK_11957 : BoxMarginAt BoxTrial.VBox11957.target (floorOfK 4000 11957 BoxTrial.VBox11957.target) :=
  boxMarginAt_mono marginAt_11957 (by decide +kernel)
open private BoxTrial.VBox11960.whole_ok BoxTrial.VBox11960.node_checks BoxTrial.VBox11960.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11960
/-- archive line 11960: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11960 : BoxMarginAt BoxTrial.VBox11960.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11960.whole_ok BoxTrial.VBox11960.node_checks (by decide +kernel)
theorem marginK_11960 : BoxMarginAt BoxTrial.VBox11960.target (floorOfK 4000 11960 BoxTrial.VBox11960.target) :=
  boxMarginAt_mono marginAt_11960 (by decide +kernel)
open private BoxTrial.VBox11961.whole_ok BoxTrial.VBox11961.node_checks BoxTrial.VBox11961.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11961
/-- archive line 11961: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11961 : BoxMarginAt BoxTrial.VBox11961.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11961.whole_ok BoxTrial.VBox11961.node_checks (by decide +kernel)
theorem marginK_11961 : BoxMarginAt BoxTrial.VBox11961.target (floorOfK 4000 11961 BoxTrial.VBox11961.target) :=
  boxMarginAt_mono marginAt_11961 (by decide +kernel)
open private BoxTrial.VBox11963.whole_ok BoxTrial.VBox11963.node_checks BoxTrial.VBox11963.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11963
/-- archive line 11963: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11963 : BoxMarginAt BoxTrial.VBox11963.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11963.whole_ok BoxTrial.VBox11963.node_checks (by decide +kernel)
theorem marginK_11963 : BoxMarginAt BoxTrial.VBox11963.target (floorOfK 4000 11963 BoxTrial.VBox11963.target) :=
  boxMarginAt_mono marginAt_11963 (by decide +kernel)
open private BoxTrial.VBox11964.whole_ok BoxTrial.VBox11964.node_checks BoxTrial.VBox11964.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11964
/-- archive line 11964: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11964 : BoxMarginAt BoxTrial.VBox11964.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11964.whole_ok BoxTrial.VBox11964.node_checks (by decide +kernel)
theorem marginK_11964 : BoxMarginAt BoxTrial.VBox11964.target (floorOfK 4000 11964 BoxTrial.VBox11964.target) :=
  boxMarginAt_mono marginAt_11964 (by decide +kernel)
open private BoxTrial.VBox11968.whole_ok BoxTrial.VBox11968.node_checks BoxTrial.VBox11968.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11968
/-- archive line 11968: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11968 : BoxMarginAt BoxTrial.VBox11968.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11968.whole_ok BoxTrial.VBox11968.node_checks (by decide +kernel)
theorem marginK_11968 : BoxMarginAt BoxTrial.VBox11968.target (floorOfK 4000 11968 BoxTrial.VBox11968.target) :=
  boxMarginAt_mono marginAt_11968 (by decide +kernel)
open private BoxTrial.VBox11969.whole_ok BoxTrial.VBox11969.node_checks BoxTrial.VBox11969.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11969
/-- archive line 11969: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11969 : BoxMarginAt BoxTrial.VBox11969.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11969.whole_ok BoxTrial.VBox11969.node_checks (by decide +kernel)
theorem marginK_11969 : BoxMarginAt BoxTrial.VBox11969.target (floorOfK 4000 11969 BoxTrial.VBox11969.target) :=
  boxMarginAt_mono marginAt_11969 (by decide +kernel)
open private BoxTrial.VBox11971.whole_ok BoxTrial.VBox11971.node_checks BoxTrial.VBox11971.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11971
/-- archive line 11971: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11971 : BoxMarginAt BoxTrial.VBox11971.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11971.whole_ok BoxTrial.VBox11971.node_checks (by decide +kernel)
theorem marginK_11971 : BoxMarginAt BoxTrial.VBox11971.target (floorOfK 4000 11971 BoxTrial.VBox11971.target) :=
  boxMarginAt_mono marginAt_11971 (by decide +kernel)
open private BoxTrial.VBox11972.whole_ok BoxTrial.VBox11972.node_checks BoxTrial.VBox11972.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11972
/-- archive line 11972: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11972 : BoxMarginAt BoxTrial.VBox11972.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11972.whole_ok BoxTrial.VBox11972.node_checks (by decide +kernel)
theorem marginK_11972 : BoxMarginAt BoxTrial.VBox11972.target (floorOfK 4000 11972 BoxTrial.VBox11972.target) :=
  boxMarginAt_mono marginAt_11972 (by decide +kernel)
open private BoxTrial.VBox11975.whole_ok BoxTrial.VBox11975.node_checks BoxTrial.VBox11975.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11975
/-- archive line 11975: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11975 : BoxMarginAt BoxTrial.VBox11975.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11975.whole_ok BoxTrial.VBox11975.node_checks (by decide +kernel)
theorem marginK_11975 : BoxMarginAt BoxTrial.VBox11975.target (floorOfK 4000 11975 BoxTrial.VBox11975.target) :=
  boxMarginAt_mono marginAt_11975 (by decide +kernel)
open private BoxTrial.VBox11976.whole_ok BoxTrial.VBox11976.node_checks BoxTrial.VBox11976.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11976
/-- archive line 11976: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11976 : BoxMarginAt BoxTrial.VBox11976.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11976.whole_ok BoxTrial.VBox11976.node_checks (by decide +kernel)
theorem marginK_11976 : BoxMarginAt BoxTrial.VBox11976.target (floorOfK 4000 11976 BoxTrial.VBox11976.target) :=
  boxMarginAt_mono marginAt_11976 (by decide +kernel)
end BoxTrial.VAt_c080
