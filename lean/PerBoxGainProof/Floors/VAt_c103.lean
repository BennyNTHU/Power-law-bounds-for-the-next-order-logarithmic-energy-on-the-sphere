import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16867
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16868
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16870
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16871
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16875
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16876
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16878
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16882
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16889
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16890
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16892
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16893
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16896
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16898
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16901
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16903
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16909
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16910
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16912
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16916
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16917
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16919
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16928
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16929
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16931
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16935
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16948
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16949
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16951
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16955
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16972
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16976
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16977
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16981
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16985
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16986
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16992
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16993
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16995
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16996
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16999
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17001
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17002
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17004
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17005
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17009
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17010
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17012
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17013
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17016
namespace BoxTrial.VAt_c103
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox16867.whole_ok BoxTrial.VBox16867.node_checks BoxTrial.VBox16867.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16867
/-- archive line 16867: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16867 : BoxMarginAt BoxTrial.VBox16867.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16867.whole_ok BoxTrial.VBox16867.node_checks (by decide +kernel)
theorem marginK_16867 : BoxMarginAt BoxTrial.VBox16867.target (floorOfK 4000 16867 BoxTrial.VBox16867.target) :=
  boxMarginAt_mono marginAt_16867 (by decide +kernel)
open private BoxTrial.VBox16868.whole_ok BoxTrial.VBox16868.node_checks BoxTrial.VBox16868.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16868
/-- archive line 16868: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16868 : BoxMarginAt BoxTrial.VBox16868.target (3/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16868.whole_ok BoxTrial.VBox16868.node_checks (by decide +kernel)
theorem marginK_16868 : BoxMarginAt BoxTrial.VBox16868.target (floorOfK 4000 16868 BoxTrial.VBox16868.target) :=
  boxMarginAt_mono marginAt_16868 (by decide +kernel)
open private BoxTrial.VBox16870.whole_ok BoxTrial.VBox16870.node_checks BoxTrial.VBox16870.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16870
/-- archive line 16870: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16870 : BoxMarginAt BoxTrial.VBox16870.target (43/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16870.whole_ok BoxTrial.VBox16870.node_checks (by decide +kernel)
theorem marginK_16870 : BoxMarginAt BoxTrial.VBox16870.target (floorOfK 4000 16870 BoxTrial.VBox16870.target) :=
  boxMarginAt_mono marginAt_16870 (by decide +kernel)
open private BoxTrial.VBox16871.whole_ok BoxTrial.VBox16871.node_checks BoxTrial.VBox16871.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16871
/-- archive line 16871: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16871 : BoxMarginAt BoxTrial.VBox16871.target (79/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16871.whole_ok BoxTrial.VBox16871.node_checks (by decide +kernel)
theorem marginK_16871 : BoxMarginAt BoxTrial.VBox16871.target (floorOfK 4000 16871 BoxTrial.VBox16871.target) :=
  boxMarginAt_mono marginAt_16871 (by decide +kernel)
open private BoxTrial.VBox16875.whole_ok BoxTrial.VBox16875.node_checks BoxTrial.VBox16875.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16875
/-- archive line 16875: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16875 : BoxMarginAt BoxTrial.VBox16875.target (43/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16875.whole_ok BoxTrial.VBox16875.node_checks (by decide +kernel)
theorem marginK_16875 : BoxMarginAt BoxTrial.VBox16875.target (floorOfK 4000 16875 BoxTrial.VBox16875.target) :=
  boxMarginAt_mono marginAt_16875 (by decide +kernel)
open private BoxTrial.VBox16876.whole_ok BoxTrial.VBox16876.node_checks BoxTrial.VBox16876.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16876
/-- archive line 16876: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16876 : BoxMarginAt BoxTrial.VBox16876.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16876.whole_ok BoxTrial.VBox16876.node_checks (by decide +kernel)
theorem marginK_16876 : BoxMarginAt BoxTrial.VBox16876.target (floorOfK 4000 16876 BoxTrial.VBox16876.target) :=
  boxMarginAt_mono marginAt_16876 (by decide +kernel)
open private BoxTrial.VBox16878.whole_ok BoxTrial.VBox16878.node_checks BoxTrial.VBox16878.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16878
/-- archive line 16878: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16878 : BoxMarginAt BoxTrial.VBox16878.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16878.whole_ok BoxTrial.VBox16878.node_checks (by decide +kernel)
theorem marginK_16878 : BoxMarginAt BoxTrial.VBox16878.target (floorOfK 4000 16878 BoxTrial.VBox16878.target) :=
  boxMarginAt_mono marginAt_16878 (by decide +kernel)
open private BoxTrial.VBox16882.whole_ok BoxTrial.VBox16882.node_checks BoxTrial.VBox16882.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16882
/-- archive line 16882: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16882 : BoxMarginAt BoxTrial.VBox16882.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16882.whole_ok BoxTrial.VBox16882.node_checks (by decide +kernel)
theorem marginK_16882 : BoxMarginAt BoxTrial.VBox16882.target (floorOfK 4000 16882 BoxTrial.VBox16882.target) :=
  boxMarginAt_mono marginAt_16882 (by decide +kernel)
open private BoxTrial.VBox16889.whole_ok BoxTrial.VBox16889.node_checks BoxTrial.VBox16889.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16889
/-- archive line 16889: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16889 : BoxMarginAt BoxTrial.VBox16889.target (93/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16889.whole_ok BoxTrial.VBox16889.node_checks (by decide +kernel)
theorem marginK_16889 : BoxMarginAt BoxTrial.VBox16889.target (floorOfK 4000 16889 BoxTrial.VBox16889.target) :=
  boxMarginAt_mono marginAt_16889 (by decide +kernel)
open private BoxTrial.VBox16890.whole_ok BoxTrial.VBox16890.node_checks BoxTrial.VBox16890.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16890
/-- archive line 16890: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16890 : BoxMarginAt BoxTrial.VBox16890.target (3/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox16890.whole_ok BoxTrial.VBox16890.node_checks (by decide +kernel)
theorem marginK_16890 : BoxMarginAt BoxTrial.VBox16890.target (floorOfK 4000 16890 BoxTrial.VBox16890.target) :=
  boxMarginAt_mono marginAt_16890 (by decide +kernel)
open private BoxTrial.VBox16892.whole_ok BoxTrial.VBox16892.node_checks BoxTrial.VBox16892.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16892
/-- archive line 16892: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16892 : BoxMarginAt BoxTrial.VBox16892.target (3/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox16892.whole_ok BoxTrial.VBox16892.node_checks (by decide +kernel)
theorem marginK_16892 : BoxMarginAt BoxTrial.VBox16892.target (floorOfK 4000 16892 BoxTrial.VBox16892.target) :=
  boxMarginAt_mono marginAt_16892 (by decide +kernel)
open private BoxTrial.VBox16893.whole_ok BoxTrial.VBox16893.node_checks BoxTrial.VBox16893.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16893
/-- archive line 16893: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16893 : BoxMarginAt BoxTrial.VBox16893.target (49/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16893.whole_ok BoxTrial.VBox16893.node_checks (by decide +kernel)
theorem marginK_16893 : BoxMarginAt BoxTrial.VBox16893.target (floorOfK 4000 16893 BoxTrial.VBox16893.target) :=
  boxMarginAt_mono marginAt_16893 (by decide +kernel)
open private BoxTrial.VBox16896.whole_ok BoxTrial.VBox16896.node_checks BoxTrial.VBox16896.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16896
/-- archive line 16896: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16896 : BoxMarginAt BoxTrial.VBox16896.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16896.whole_ok BoxTrial.VBox16896.node_checks (by decide +kernel)
theorem marginK_16896 : BoxMarginAt BoxTrial.VBox16896.target (floorOfK 4000 16896 BoxTrial.VBox16896.target) :=
  boxMarginAt_mono marginAt_16896 (by decide +kernel)
open private BoxTrial.VBox16898.whole_ok BoxTrial.VBox16898.node_checks BoxTrial.VBox16898.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16898
/-- archive line 16898: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16898 : BoxMarginAt BoxTrial.VBox16898.target (99/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16898.whole_ok BoxTrial.VBox16898.node_checks (by decide +kernel)
theorem marginK_16898 : BoxMarginAt BoxTrial.VBox16898.target (floorOfK 4000 16898 BoxTrial.VBox16898.target) :=
  boxMarginAt_mono marginAt_16898 (by decide +kernel)
open private BoxTrial.VBox16901.whole_ok BoxTrial.VBox16901.node_checks BoxTrial.VBox16901.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16901
/-- archive line 16901: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16901 : BoxMarginAt BoxTrial.VBox16901.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16901.whole_ok BoxTrial.VBox16901.node_checks (by decide +kernel)
theorem marginK_16901 : BoxMarginAt BoxTrial.VBox16901.target (floorOfK 4000 16901 BoxTrial.VBox16901.target) :=
  boxMarginAt_mono marginAt_16901 (by decide +kernel)
open private BoxTrial.VBox16903.whole_ok BoxTrial.VBox16903.node_checks BoxTrial.VBox16903.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16903
/-- archive line 16903: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16903 : BoxMarginAt BoxTrial.VBox16903.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16903.whole_ok BoxTrial.VBox16903.node_checks (by decide +kernel)
theorem marginK_16903 : BoxMarginAt BoxTrial.VBox16903.target (floorOfK 4000 16903 BoxTrial.VBox16903.target) :=
  boxMarginAt_mono marginAt_16903 (by decide +kernel)
open private BoxTrial.VBox16909.whole_ok BoxTrial.VBox16909.node_checks BoxTrial.VBox16909.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16909
/-- archive line 16909: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16909 : BoxMarginAt BoxTrial.VBox16909.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16909.whole_ok BoxTrial.VBox16909.node_checks (by decide +kernel)
theorem marginK_16909 : BoxMarginAt BoxTrial.VBox16909.target (floorOfK 4000 16909 BoxTrial.VBox16909.target) :=
  boxMarginAt_mono marginAt_16909 (by decide +kernel)
open private BoxTrial.VBox16910.whole_ok BoxTrial.VBox16910.node_checks BoxTrial.VBox16910.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16910
/-- archive line 16910: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16910 : BoxMarginAt BoxTrial.VBox16910.target (79/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16910.whole_ok BoxTrial.VBox16910.node_checks (by decide +kernel)
theorem marginK_16910 : BoxMarginAt BoxTrial.VBox16910.target (floorOfK 4000 16910 BoxTrial.VBox16910.target) :=
  boxMarginAt_mono marginAt_16910 (by decide +kernel)
open private BoxTrial.VBox16912.whole_ok BoxTrial.VBox16912.node_checks BoxTrial.VBox16912.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16912
/-- archive line 16912: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16912 : BoxMarginAt BoxTrial.VBox16912.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16912.whole_ok BoxTrial.VBox16912.node_checks (by decide +kernel)
theorem marginK_16912 : BoxMarginAt BoxTrial.VBox16912.target (floorOfK 4000 16912 BoxTrial.VBox16912.target) :=
  boxMarginAt_mono marginAt_16912 (by decide +kernel)
open private BoxTrial.VBox16916.whole_ok BoxTrial.VBox16916.node_checks BoxTrial.VBox16916.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16916
/-- archive line 16916: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16916 : BoxMarginAt BoxTrial.VBox16916.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16916.whole_ok BoxTrial.VBox16916.node_checks (by decide +kernel)
theorem marginK_16916 : BoxMarginAt BoxTrial.VBox16916.target (floorOfK 4000 16916 BoxTrial.VBox16916.target) :=
  boxMarginAt_mono marginAt_16916 (by decide +kernel)
open private BoxTrial.VBox16917.whole_ok BoxTrial.VBox16917.node_checks BoxTrial.VBox16917.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16917
/-- archive line 16917: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16917 : BoxMarginAt BoxTrial.VBox16917.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16917.whole_ok BoxTrial.VBox16917.node_checks (by decide +kernel)
theorem marginK_16917 : BoxMarginAt BoxTrial.VBox16917.target (floorOfK 4000 16917 BoxTrial.VBox16917.target) :=
  boxMarginAt_mono marginAt_16917 (by decide +kernel)
open private BoxTrial.VBox16919.whole_ok BoxTrial.VBox16919.node_checks BoxTrial.VBox16919.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16919
/-- archive line 16919: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16919 : BoxMarginAt BoxTrial.VBox16919.target (93/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16919.whole_ok BoxTrial.VBox16919.node_checks (by decide +kernel)
theorem marginK_16919 : BoxMarginAt BoxTrial.VBox16919.target (floorOfK 4000 16919 BoxTrial.VBox16919.target) :=
  boxMarginAt_mono marginAt_16919 (by decide +kernel)
open private BoxTrial.VBox16928.whole_ok BoxTrial.VBox16928.node_checks BoxTrial.VBox16928.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16928
/-- archive line 16928: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16928 : BoxMarginAt BoxTrial.VBox16928.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16928.whole_ok BoxTrial.VBox16928.node_checks (by decide +kernel)
theorem marginK_16928 : BoxMarginAt BoxTrial.VBox16928.target (floorOfK 4000 16928 BoxTrial.VBox16928.target) :=
  boxMarginAt_mono marginAt_16928 (by decide +kernel)
open private BoxTrial.VBox16929.whole_ok BoxTrial.VBox16929.node_checks BoxTrial.VBox16929.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16929
/-- archive line 16929: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16929 : BoxMarginAt BoxTrial.VBox16929.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16929.whole_ok BoxTrial.VBox16929.node_checks (by decide +kernel)
theorem marginK_16929 : BoxMarginAt BoxTrial.VBox16929.target (floorOfK 4000 16929 BoxTrial.VBox16929.target) :=
  boxMarginAt_mono marginAt_16929 (by decide +kernel)
open private BoxTrial.VBox16931.whole_ok BoxTrial.VBox16931.node_checks BoxTrial.VBox16931.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16931
/-- archive line 16931: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16931 : BoxMarginAt BoxTrial.VBox16931.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16931.whole_ok BoxTrial.VBox16931.node_checks (by decide +kernel)
theorem marginK_16931 : BoxMarginAt BoxTrial.VBox16931.target (floorOfK 4000 16931 BoxTrial.VBox16931.target) :=
  boxMarginAt_mono marginAt_16931 (by decide +kernel)
open private BoxTrial.VBox16935.whole_ok BoxTrial.VBox16935.node_checks BoxTrial.VBox16935.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16935
/-- archive line 16935: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16935 : BoxMarginAt BoxTrial.VBox16935.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16935.whole_ok BoxTrial.VBox16935.node_checks (by decide +kernel)
theorem marginK_16935 : BoxMarginAt BoxTrial.VBox16935.target (floorOfK 4000 16935 BoxTrial.VBox16935.target) :=
  boxMarginAt_mono marginAt_16935 (by decide +kernel)
open private BoxTrial.VBox16948.whole_ok BoxTrial.VBox16948.node_checks BoxTrial.VBox16948.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16948
/-- archive line 16948: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16948 : BoxMarginAt BoxTrial.VBox16948.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16948.whole_ok BoxTrial.VBox16948.node_checks (by decide +kernel)
theorem marginK_16948 : BoxMarginAt BoxTrial.VBox16948.target (floorOfK 4000 16948 BoxTrial.VBox16948.target) :=
  boxMarginAt_mono marginAt_16948 (by decide +kernel)
open private BoxTrial.VBox16949.whole_ok BoxTrial.VBox16949.node_checks BoxTrial.VBox16949.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16949
/-- archive line 16949: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16949 : BoxMarginAt BoxTrial.VBox16949.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16949.whole_ok BoxTrial.VBox16949.node_checks (by decide +kernel)
theorem marginK_16949 : BoxMarginAt BoxTrial.VBox16949.target (floorOfK 4000 16949 BoxTrial.VBox16949.target) :=
  boxMarginAt_mono marginAt_16949 (by decide +kernel)
open private BoxTrial.VBox16951.whole_ok BoxTrial.VBox16951.node_checks BoxTrial.VBox16951.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16951
/-- archive line 16951: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16951 : BoxMarginAt BoxTrial.VBox16951.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16951.whole_ok BoxTrial.VBox16951.node_checks (by decide +kernel)
theorem marginK_16951 : BoxMarginAt BoxTrial.VBox16951.target (floorOfK 4000 16951 BoxTrial.VBox16951.target) :=
  boxMarginAt_mono marginAt_16951 (by decide +kernel)
open private BoxTrial.VBox16955.whole_ok BoxTrial.VBox16955.node_checks BoxTrial.VBox16955.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16955
/-- archive line 16955: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16955 : BoxMarginAt BoxTrial.VBox16955.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16955.whole_ok BoxTrial.VBox16955.node_checks (by decide +kernel)
theorem marginK_16955 : BoxMarginAt BoxTrial.VBox16955.target (floorOfK 4000 16955 BoxTrial.VBox16955.target) :=
  boxMarginAt_mono marginAt_16955 (by decide +kernel)
open private BoxTrial.VBox16972.whole_ok BoxTrial.VBox16972.node_checks BoxTrial.VBox16972.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16972
/-- archive line 16972: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16972 : BoxMarginAt BoxTrial.VBox16972.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16972.whole_ok BoxTrial.VBox16972.node_checks (by decide +kernel)
theorem marginK_16972 : BoxMarginAt BoxTrial.VBox16972.target (floorOfK 4000 16972 BoxTrial.VBox16972.target) :=
  boxMarginAt_mono marginAt_16972 (by decide +kernel)
open private BoxTrial.VBox16976.whole_ok BoxTrial.VBox16976.node_checks BoxTrial.VBox16976.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16976
/-- archive line 16976: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16976 : BoxMarginAt BoxTrial.VBox16976.target (3/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16976.whole_ok BoxTrial.VBox16976.node_checks (by decide +kernel)
theorem marginK_16976 : BoxMarginAt BoxTrial.VBox16976.target (floorOfK 4000 16976 BoxTrial.VBox16976.target) :=
  boxMarginAt_mono marginAt_16976 (by decide +kernel)
open private BoxTrial.VBox16977.whole_ok BoxTrial.VBox16977.node_checks BoxTrial.VBox16977.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16977
/-- archive line 16977: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16977 : BoxMarginAt BoxTrial.VBox16977.target (79/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16977.whole_ok BoxTrial.VBox16977.node_checks (by decide +kernel)
theorem marginK_16977 : BoxMarginAt BoxTrial.VBox16977.target (floorOfK 4000 16977 BoxTrial.VBox16977.target) :=
  boxMarginAt_mono marginAt_16977 (by decide +kernel)
open private BoxTrial.VBox16981.whole_ok BoxTrial.VBox16981.node_checks BoxTrial.VBox16981.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16981
/-- archive line 16981: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16981 : BoxMarginAt BoxTrial.VBox16981.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16981.whole_ok BoxTrial.VBox16981.node_checks (by decide +kernel)
theorem marginK_16981 : BoxMarginAt BoxTrial.VBox16981.target (floorOfK 4000 16981 BoxTrial.VBox16981.target) :=
  boxMarginAt_mono marginAt_16981 (by decide +kernel)
open private BoxTrial.VBox16985.whole_ok BoxTrial.VBox16985.node_checks BoxTrial.VBox16985.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16985
/-- archive line 16985: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16985 : BoxMarginAt BoxTrial.VBox16985.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16985.whole_ok BoxTrial.VBox16985.node_checks (by decide +kernel)
theorem marginK_16985 : BoxMarginAt BoxTrial.VBox16985.target (floorOfK 4000 16985 BoxTrial.VBox16985.target) :=
  boxMarginAt_mono marginAt_16985 (by decide +kernel)
open private BoxTrial.VBox16986.whole_ok BoxTrial.VBox16986.node_checks BoxTrial.VBox16986.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16986
/-- archive line 16986: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16986 : BoxMarginAt BoxTrial.VBox16986.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16986.whole_ok BoxTrial.VBox16986.node_checks (by decide +kernel)
theorem marginK_16986 : BoxMarginAt BoxTrial.VBox16986.target (floorOfK 4000 16986 BoxTrial.VBox16986.target) :=
  boxMarginAt_mono marginAt_16986 (by decide +kernel)
open private BoxTrial.VBox16992.whole_ok BoxTrial.VBox16992.node_checks BoxTrial.VBox16992.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16992
/-- archive line 16992: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16992 : BoxMarginAt BoxTrial.VBox16992.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16992.whole_ok BoxTrial.VBox16992.node_checks (by decide +kernel)
theorem marginK_16992 : BoxMarginAt BoxTrial.VBox16992.target (floorOfK 4000 16992 BoxTrial.VBox16992.target) :=
  boxMarginAt_mono marginAt_16992 (by decide +kernel)
open private BoxTrial.VBox16993.whole_ok BoxTrial.VBox16993.node_checks BoxTrial.VBox16993.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16993
/-- archive line 16993: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16993 : BoxMarginAt BoxTrial.VBox16993.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16993.whole_ok BoxTrial.VBox16993.node_checks (by decide +kernel)
theorem marginK_16993 : BoxMarginAt BoxTrial.VBox16993.target (floorOfK 4000 16993 BoxTrial.VBox16993.target) :=
  boxMarginAt_mono marginAt_16993 (by decide +kernel)
open private BoxTrial.VBox16995.whole_ok BoxTrial.VBox16995.node_checks BoxTrial.VBox16995.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16995
/-- archive line 16995: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16995 : BoxMarginAt BoxTrial.VBox16995.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox16995.whole_ok BoxTrial.VBox16995.node_checks (by decide +kernel)
theorem marginK_16995 : BoxMarginAt BoxTrial.VBox16995.target (floorOfK 4000 16995 BoxTrial.VBox16995.target) :=
  boxMarginAt_mono marginAt_16995 (by decide +kernel)
open private BoxTrial.VBox16996.whole_ok BoxTrial.VBox16996.node_checks BoxTrial.VBox16996.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16996
/-- archive line 16996: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16996 : BoxMarginAt BoxTrial.VBox16996.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox16996.whole_ok BoxTrial.VBox16996.node_checks (by decide +kernel)
theorem marginK_16996 : BoxMarginAt BoxTrial.VBox16996.target (floorOfK 4000 16996 BoxTrial.VBox16996.target) :=
  boxMarginAt_mono marginAt_16996 (by decide +kernel)
open private BoxTrial.VBox16999.whole_ok BoxTrial.VBox16999.node_checks BoxTrial.VBox16999.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16999
/-- archive line 16999: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16999 : BoxMarginAt BoxTrial.VBox16999.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16999.whole_ok BoxTrial.VBox16999.node_checks (by decide +kernel)
theorem marginK_16999 : BoxMarginAt BoxTrial.VBox16999.target (floorOfK 4000 16999 BoxTrial.VBox16999.target) :=
  boxMarginAt_mono marginAt_16999 (by decide +kernel)
open private BoxTrial.VBox17001.whole_ok BoxTrial.VBox17001.node_checks BoxTrial.VBox17001.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17001
/-- archive line 17001: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17001 : BoxMarginAt BoxTrial.VBox17001.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17001.whole_ok BoxTrial.VBox17001.node_checks (by decide +kernel)
theorem marginK_17001 : BoxMarginAt BoxTrial.VBox17001.target (floorOfK 4000 17001 BoxTrial.VBox17001.target) :=
  boxMarginAt_mono marginAt_17001 (by decide +kernel)
open private BoxTrial.VBox17002.whole_ok BoxTrial.VBox17002.node_checks BoxTrial.VBox17002.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17002
/-- archive line 17002: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17002 : BoxMarginAt BoxTrial.VBox17002.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17002.whole_ok BoxTrial.VBox17002.node_checks (by decide +kernel)
theorem marginK_17002 : BoxMarginAt BoxTrial.VBox17002.target (floorOfK 4000 17002 BoxTrial.VBox17002.target) :=
  boxMarginAt_mono marginAt_17002 (by decide +kernel)
open private BoxTrial.VBox17004.whole_ok BoxTrial.VBox17004.node_checks BoxTrial.VBox17004.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17004
/-- archive line 17004: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17004 : BoxMarginAt BoxTrial.VBox17004.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17004.whole_ok BoxTrial.VBox17004.node_checks (by decide +kernel)
theorem marginK_17004 : BoxMarginAt BoxTrial.VBox17004.target (floorOfK 4000 17004 BoxTrial.VBox17004.target) :=
  boxMarginAt_mono marginAt_17004 (by decide +kernel)
open private BoxTrial.VBox17005.whole_ok BoxTrial.VBox17005.node_checks BoxTrial.VBox17005.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17005
/-- archive line 17005: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17005 : BoxMarginAt BoxTrial.VBox17005.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17005.whole_ok BoxTrial.VBox17005.node_checks (by decide +kernel)
theorem marginK_17005 : BoxMarginAt BoxTrial.VBox17005.target (floorOfK 4000 17005 BoxTrial.VBox17005.target) :=
  boxMarginAt_mono marginAt_17005 (by decide +kernel)
open private BoxTrial.VBox17009.whole_ok BoxTrial.VBox17009.node_checks BoxTrial.VBox17009.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17009
/-- archive line 17009: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17009 : BoxMarginAt BoxTrial.VBox17009.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17009.whole_ok BoxTrial.VBox17009.node_checks (by decide +kernel)
theorem marginK_17009 : BoxMarginAt BoxTrial.VBox17009.target (floorOfK 4000 17009 BoxTrial.VBox17009.target) :=
  boxMarginAt_mono marginAt_17009 (by decide +kernel)
open private BoxTrial.VBox17010.whole_ok BoxTrial.VBox17010.node_checks BoxTrial.VBox17010.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17010
/-- archive line 17010: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17010 : BoxMarginAt BoxTrial.VBox17010.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17010.whole_ok BoxTrial.VBox17010.node_checks (by decide +kernel)
theorem marginK_17010 : BoxMarginAt BoxTrial.VBox17010.target (floorOfK 4000 17010 BoxTrial.VBox17010.target) :=
  boxMarginAt_mono marginAt_17010 (by decide +kernel)
open private BoxTrial.VBox17012.whole_ok BoxTrial.VBox17012.node_checks BoxTrial.VBox17012.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17012
/-- archive line 17012: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17012 : BoxMarginAt BoxTrial.VBox17012.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17012.whole_ok BoxTrial.VBox17012.node_checks (by decide +kernel)
theorem marginK_17012 : BoxMarginAt BoxTrial.VBox17012.target (floorOfK 4000 17012 BoxTrial.VBox17012.target) :=
  boxMarginAt_mono marginAt_17012 (by decide +kernel)
open private BoxTrial.VBox17013.whole_ok BoxTrial.VBox17013.node_checks BoxTrial.VBox17013.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17013
/-- archive line 17013: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17013 : BoxMarginAt BoxTrial.VBox17013.target (33/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17013.whole_ok BoxTrial.VBox17013.node_checks (by decide +kernel)
theorem marginK_17013 : BoxMarginAt BoxTrial.VBox17013.target (floorOfK 4000 17013 BoxTrial.VBox17013.target) :=
  boxMarginAt_mono marginAt_17013 (by decide +kernel)
open private BoxTrial.VBox17016.whole_ok BoxTrial.VBox17016.node_checks BoxTrial.VBox17016.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17016
/-- archive line 17016: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17016 : BoxMarginAt BoxTrial.VBox17016.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17016.whole_ok BoxTrial.VBox17016.node_checks (by decide +kernel)
theorem marginK_17016 : BoxMarginAt BoxTrial.VBox17016.target (floorOfK 4000 17016 BoxTrial.VBox17016.target) :=
  boxMarginAt_mono marginAt_17016 (by decide +kernel)
end BoxTrial.VAt_c103
