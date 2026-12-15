import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8837
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8841
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8842
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8844
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8858
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8870
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8871
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8874
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8875
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8877
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8878
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8882
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8883
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8885
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8886
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8889
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8890
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8892
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8893
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8897
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8898
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8901
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8902
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8904
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8905
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8909
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8910
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8912
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8913
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8916
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8917
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8919
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8920
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8926
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8929
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8930
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8935
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8938
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8945
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8949
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8957
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8958
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8960
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8961
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8965
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8973
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8984
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8985
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8987
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8988
namespace BoxTrial.VAt_c064
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox8837.whole_ok BoxTrial.VBox8837.node_checks BoxTrial.VBox8837.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8837
/-- archive line 8837: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8837 : BoxMarginAt BoxTrial.VBox8837.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8837.whole_ok BoxTrial.VBox8837.node_checks (by decide +kernel)
theorem marginK_8837 : BoxMarginAt BoxTrial.VBox8837.target (floorOfK 4000 8837 BoxTrial.VBox8837.target) :=
  boxMarginAt_mono marginAt_8837 (by decide +kernel)
open private BoxTrial.VBox8841.whole_ok BoxTrial.VBox8841.node_checks BoxTrial.VBox8841.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8841
/-- archive line 8841: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8841 : BoxMarginAt BoxTrial.VBox8841.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8841.whole_ok BoxTrial.VBox8841.node_checks (by decide +kernel)
theorem marginK_8841 : BoxMarginAt BoxTrial.VBox8841.target (floorOfK 4000 8841 BoxTrial.VBox8841.target) :=
  boxMarginAt_mono marginAt_8841 (by decide +kernel)
open private BoxTrial.VBox8842.whole_ok BoxTrial.VBox8842.node_checks BoxTrial.VBox8842.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8842
/-- archive line 8842: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8842 : BoxMarginAt BoxTrial.VBox8842.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8842.whole_ok BoxTrial.VBox8842.node_checks (by decide +kernel)
theorem marginK_8842 : BoxMarginAt BoxTrial.VBox8842.target (floorOfK 4000 8842 BoxTrial.VBox8842.target) :=
  boxMarginAt_mono marginAt_8842 (by decide +kernel)
open private BoxTrial.VBox8844.whole_ok BoxTrial.VBox8844.node_checks BoxTrial.VBox8844.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8844
/-- archive line 8844: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8844 : BoxMarginAt BoxTrial.VBox8844.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8844.whole_ok BoxTrial.VBox8844.node_checks (by decide +kernel)
theorem marginK_8844 : BoxMarginAt BoxTrial.VBox8844.target (floorOfK 4000 8844 BoxTrial.VBox8844.target) :=
  boxMarginAt_mono marginAt_8844 (by decide +kernel)
open private BoxTrial.VBox8858.whole_ok BoxTrial.VBox8858.node_checks BoxTrial.VBox8858.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8858
/-- archive line 8858: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8858 : BoxMarginAt BoxTrial.VBox8858.target (1/156250 : ℚ) :=
  valueMarginAt BoxTrial.VBox8858.whole_ok BoxTrial.VBox8858.node_checks (by decide +kernel)
theorem marginK_8858 : BoxMarginAt BoxTrial.VBox8858.target (floorOfK 4000 8858 BoxTrial.VBox8858.target) :=
  boxMarginAt_mono marginAt_8858 (by decide +kernel)
open private BoxTrial.VBox8870.whole_ok BoxTrial.VBox8870.node_checks BoxTrial.VBox8870.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8870
/-- archive line 8870: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8870 : BoxMarginAt BoxTrial.VBox8870.target (23/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8870.whole_ok BoxTrial.VBox8870.node_checks (by decide +kernel)
theorem marginK_8870 : BoxMarginAt BoxTrial.VBox8870.target (floorOfK 4000 8870 BoxTrial.VBox8870.target) :=
  boxMarginAt_mono marginAt_8870 (by decide +kernel)
open private BoxTrial.VBox8871.whole_ok BoxTrial.VBox8871.node_checks BoxTrial.VBox8871.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8871
/-- archive line 8871: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8871 : BoxMarginAt BoxTrial.VBox8871.target (27/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8871.whole_ok BoxTrial.VBox8871.node_checks (by decide +kernel)
theorem marginK_8871 : BoxMarginAt BoxTrial.VBox8871.target (floorOfK 4000 8871 BoxTrial.VBox8871.target) :=
  boxMarginAt_mono marginAt_8871 (by decide +kernel)
open private BoxTrial.VBox8874.whole_ok BoxTrial.VBox8874.node_checks BoxTrial.VBox8874.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8874
/-- archive line 8874: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8874 : BoxMarginAt BoxTrial.VBox8874.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8874.whole_ok BoxTrial.VBox8874.node_checks (by decide +kernel)
theorem marginK_8874 : BoxMarginAt BoxTrial.VBox8874.target (floorOfK 4000 8874 BoxTrial.VBox8874.target) :=
  boxMarginAt_mono marginAt_8874 (by decide +kernel)
open private BoxTrial.VBox8875.whole_ok BoxTrial.VBox8875.node_checks BoxTrial.VBox8875.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8875
/-- archive line 8875: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8875 : BoxMarginAt BoxTrial.VBox8875.target (17/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8875.whole_ok BoxTrial.VBox8875.node_checks (by decide +kernel)
theorem marginK_8875 : BoxMarginAt BoxTrial.VBox8875.target (floorOfK 4000 8875 BoxTrial.VBox8875.target) :=
  boxMarginAt_mono marginAt_8875 (by decide +kernel)
open private BoxTrial.VBox8877.whole_ok BoxTrial.VBox8877.node_checks BoxTrial.VBox8877.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8877
/-- archive line 8877: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8877 : BoxMarginAt BoxTrial.VBox8877.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8877.whole_ok BoxTrial.VBox8877.node_checks (by decide +kernel)
theorem marginK_8877 : BoxMarginAt BoxTrial.VBox8877.target (floorOfK 4000 8877 BoxTrial.VBox8877.target) :=
  boxMarginAt_mono marginAt_8877 (by decide +kernel)
open private BoxTrial.VBox8878.whole_ok BoxTrial.VBox8878.node_checks BoxTrial.VBox8878.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8878
/-- archive line 8878: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8878 : BoxMarginAt BoxTrial.VBox8878.target (1/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox8878.whole_ok BoxTrial.VBox8878.node_checks (by decide +kernel)
theorem marginK_8878 : BoxMarginAt BoxTrial.VBox8878.target (floorOfK 4000 8878 BoxTrial.VBox8878.target) :=
  boxMarginAt_mono marginAt_8878 (by decide +kernel)
open private BoxTrial.VBox8882.whole_ok BoxTrial.VBox8882.node_checks BoxTrial.VBox8882.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8882
/-- archive line 8882: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8882 : BoxMarginAt BoxTrial.VBox8882.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8882.whole_ok BoxTrial.VBox8882.node_checks (by decide +kernel)
theorem marginK_8882 : BoxMarginAt BoxTrial.VBox8882.target (floorOfK 4000 8882 BoxTrial.VBox8882.target) :=
  boxMarginAt_mono marginAt_8882 (by decide +kernel)
open private BoxTrial.VBox8883.whole_ok BoxTrial.VBox8883.node_checks BoxTrial.VBox8883.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8883
/-- archive line 8883: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8883 : BoxMarginAt BoxTrial.VBox8883.target (41/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8883.whole_ok BoxTrial.VBox8883.node_checks (by decide +kernel)
theorem marginK_8883 : BoxMarginAt BoxTrial.VBox8883.target (floorOfK 4000 8883 BoxTrial.VBox8883.target) :=
  boxMarginAt_mono marginAt_8883 (by decide +kernel)
open private BoxTrial.VBox8885.whole_ok BoxTrial.VBox8885.node_checks BoxTrial.VBox8885.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8885
/-- archive line 8885: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8885 : BoxMarginAt BoxTrial.VBox8885.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8885.whole_ok BoxTrial.VBox8885.node_checks (by decide +kernel)
theorem marginK_8885 : BoxMarginAt BoxTrial.VBox8885.target (floorOfK 4000 8885 BoxTrial.VBox8885.target) :=
  boxMarginAt_mono marginAt_8885 (by decide +kernel)
open private BoxTrial.VBox8886.whole_ok BoxTrial.VBox8886.node_checks BoxTrial.VBox8886.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8886
/-- archive line 8886: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8886 : BoxMarginAt BoxTrial.VBox8886.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8886.whole_ok BoxTrial.VBox8886.node_checks (by decide +kernel)
theorem marginK_8886 : BoxMarginAt BoxTrial.VBox8886.target (floorOfK 4000 8886 BoxTrial.VBox8886.target) :=
  boxMarginAt_mono marginAt_8886 (by decide +kernel)
open private BoxTrial.VBox8889.whole_ok BoxTrial.VBox8889.node_checks BoxTrial.VBox8889.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8889
/-- archive line 8889: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8889 : BoxMarginAt BoxTrial.VBox8889.target (7/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8889.whole_ok BoxTrial.VBox8889.node_checks (by decide +kernel)
theorem marginK_8889 : BoxMarginAt BoxTrial.VBox8889.target (floorOfK 4000 8889 BoxTrial.VBox8889.target) :=
  boxMarginAt_mono marginAt_8889 (by decide +kernel)
open private BoxTrial.VBox8890.whole_ok BoxTrial.VBox8890.node_checks BoxTrial.VBox8890.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8890
/-- archive line 8890: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8890 : BoxMarginAt BoxTrial.VBox8890.target (3/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8890.whole_ok BoxTrial.VBox8890.node_checks (by decide +kernel)
theorem marginK_8890 : BoxMarginAt BoxTrial.VBox8890.target (floorOfK 4000 8890 BoxTrial.VBox8890.target) :=
  boxMarginAt_mono marginAt_8890 (by decide +kernel)
open private BoxTrial.VBox8892.whole_ok BoxTrial.VBox8892.node_checks BoxTrial.VBox8892.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8892
/-- archive line 8892: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8892 : BoxMarginAt BoxTrial.VBox8892.target (51/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8892.whole_ok BoxTrial.VBox8892.node_checks (by decide +kernel)
theorem marginK_8892 : BoxMarginAt BoxTrial.VBox8892.target (floorOfK 4000 8892 BoxTrial.VBox8892.target) :=
  boxMarginAt_mono marginAt_8892 (by decide +kernel)
open private BoxTrial.VBox8893.whole_ok BoxTrial.VBox8893.node_checks BoxTrial.VBox8893.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8893
/-- archive line 8893: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8893 : BoxMarginAt BoxTrial.VBox8893.target (17/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8893.whole_ok BoxTrial.VBox8893.node_checks (by decide +kernel)
theorem marginK_8893 : BoxMarginAt BoxTrial.VBox8893.target (floorOfK 4000 8893 BoxTrial.VBox8893.target) :=
  boxMarginAt_mono marginAt_8893 (by decide +kernel)
open private BoxTrial.VBox8897.whole_ok BoxTrial.VBox8897.node_checks BoxTrial.VBox8897.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8897
/-- archive line 8897: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8897 : BoxMarginAt BoxTrial.VBox8897.target (1/15625 : ℚ) :=
  valueMarginAt BoxTrial.VBox8897.whole_ok BoxTrial.VBox8897.node_checks (by decide +kernel)
theorem marginK_8897 : BoxMarginAt BoxTrial.VBox8897.target (floorOfK 4000 8897 BoxTrial.VBox8897.target) :=
  boxMarginAt_mono marginAt_8897 (by decide +kernel)
open private BoxTrial.VBox8898.whole_ok BoxTrial.VBox8898.node_checks BoxTrial.VBox8898.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8898
/-- archive line 8898: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8898 : BoxMarginAt BoxTrial.VBox8898.target (77/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8898.whole_ok BoxTrial.VBox8898.node_checks (by decide +kernel)
theorem marginK_8898 : BoxMarginAt BoxTrial.VBox8898.target (floorOfK 4000 8898 BoxTrial.VBox8898.target) :=
  boxMarginAt_mono marginAt_8898 (by decide +kernel)
open private BoxTrial.VBox8901.whole_ok BoxTrial.VBox8901.node_checks BoxTrial.VBox8901.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8901
/-- archive line 8901: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8901 : BoxMarginAt BoxTrial.VBox8901.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8901.whole_ok BoxTrial.VBox8901.node_checks (by decide +kernel)
theorem marginK_8901 : BoxMarginAt BoxTrial.VBox8901.target (floorOfK 4000 8901 BoxTrial.VBox8901.target) :=
  boxMarginAt_mono marginAt_8901 (by decide +kernel)
open private BoxTrial.VBox8902.whole_ok BoxTrial.VBox8902.node_checks BoxTrial.VBox8902.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8902
/-- archive line 8902: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8902 : BoxMarginAt BoxTrial.VBox8902.target (91/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8902.whole_ok BoxTrial.VBox8902.node_checks (by decide +kernel)
theorem marginK_8902 : BoxMarginAt BoxTrial.VBox8902.target (floorOfK 4000 8902 BoxTrial.VBox8902.target) :=
  boxMarginAt_mono marginAt_8902 (by decide +kernel)
open private BoxTrial.VBox8904.whole_ok BoxTrial.VBox8904.node_checks BoxTrial.VBox8904.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8904
/-- archive line 8904: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8904 : BoxMarginAt BoxTrial.VBox8904.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8904.whole_ok BoxTrial.VBox8904.node_checks (by decide +kernel)
theorem marginK_8904 : BoxMarginAt BoxTrial.VBox8904.target (floorOfK 4000 8904 BoxTrial.VBox8904.target) :=
  boxMarginAt_mono marginAt_8904 (by decide +kernel)
open private BoxTrial.VBox8905.whole_ok BoxTrial.VBox8905.node_checks BoxTrial.VBox8905.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8905
/-- archive line 8905: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8905 : BoxMarginAt BoxTrial.VBox8905.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8905.whole_ok BoxTrial.VBox8905.node_checks (by decide +kernel)
theorem marginK_8905 : BoxMarginAt BoxTrial.VBox8905.target (floorOfK 4000 8905 BoxTrial.VBox8905.target) :=
  boxMarginAt_mono marginAt_8905 (by decide +kernel)
open private BoxTrial.VBox8909.whole_ok BoxTrial.VBox8909.node_checks BoxTrial.VBox8909.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8909
/-- archive line 8909: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8909 : BoxMarginAt BoxTrial.VBox8909.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8909.whole_ok BoxTrial.VBox8909.node_checks (by decide +kernel)
theorem marginK_8909 : BoxMarginAt BoxTrial.VBox8909.target (floorOfK 4000 8909 BoxTrial.VBox8909.target) :=
  boxMarginAt_mono marginAt_8909 (by decide +kernel)
open private BoxTrial.VBox8910.whole_ok BoxTrial.VBox8910.node_checks BoxTrial.VBox8910.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8910
/-- archive line 8910: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8910 : BoxMarginAt BoxTrial.VBox8910.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8910.whole_ok BoxTrial.VBox8910.node_checks (by decide +kernel)
theorem marginK_8910 : BoxMarginAt BoxTrial.VBox8910.target (floorOfK 4000 8910 BoxTrial.VBox8910.target) :=
  boxMarginAt_mono marginAt_8910 (by decide +kernel)
open private BoxTrial.VBox8912.whole_ok BoxTrial.VBox8912.node_checks BoxTrial.VBox8912.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8912
/-- archive line 8912: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8912 : BoxMarginAt BoxTrial.VBox8912.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8912.whole_ok BoxTrial.VBox8912.node_checks (by decide +kernel)
theorem marginK_8912 : BoxMarginAt BoxTrial.VBox8912.target (floorOfK 4000 8912 BoxTrial.VBox8912.target) :=
  boxMarginAt_mono marginAt_8912 (by decide +kernel)
open private BoxTrial.VBox8913.whole_ok BoxTrial.VBox8913.node_checks BoxTrial.VBox8913.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8913
/-- archive line 8913: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8913 : BoxMarginAt BoxTrial.VBox8913.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8913.whole_ok BoxTrial.VBox8913.node_checks (by decide +kernel)
theorem marginK_8913 : BoxMarginAt BoxTrial.VBox8913.target (floorOfK 4000 8913 BoxTrial.VBox8913.target) :=
  boxMarginAt_mono marginAt_8913 (by decide +kernel)
open private BoxTrial.VBox8916.whole_ok BoxTrial.VBox8916.node_checks BoxTrial.VBox8916.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8916
/-- archive line 8916: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8916 : BoxMarginAt BoxTrial.VBox8916.target (17/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8916.whole_ok BoxTrial.VBox8916.node_checks (by decide +kernel)
theorem marginK_8916 : BoxMarginAt BoxTrial.VBox8916.target (floorOfK 4000 8916 BoxTrial.VBox8916.target) :=
  boxMarginAt_mono marginAt_8916 (by decide +kernel)
open private BoxTrial.VBox8917.whole_ok BoxTrial.VBox8917.node_checks BoxTrial.VBox8917.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8917
/-- archive line 8917: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8917 : BoxMarginAt BoxTrial.VBox8917.target (57/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8917.whole_ok BoxTrial.VBox8917.node_checks (by decide +kernel)
theorem marginK_8917 : BoxMarginAt BoxTrial.VBox8917.target (floorOfK 4000 8917 BoxTrial.VBox8917.target) :=
  boxMarginAt_mono marginAt_8917 (by decide +kernel)
open private BoxTrial.VBox8919.whole_ok BoxTrial.VBox8919.node_checks BoxTrial.VBox8919.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8919
/-- archive line 8919: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8919 : BoxMarginAt BoxTrial.VBox8919.target (43/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8919.whole_ok BoxTrial.VBox8919.node_checks (by decide +kernel)
theorem marginK_8919 : BoxMarginAt BoxTrial.VBox8919.target (floorOfK 4000 8919 BoxTrial.VBox8919.target) :=
  boxMarginAt_mono marginAt_8919 (by decide +kernel)
open private BoxTrial.VBox8920.whole_ok BoxTrial.VBox8920.node_checks BoxTrial.VBox8920.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8920
/-- archive line 8920: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8920 : BoxMarginAt BoxTrial.VBox8920.target (79/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8920.whole_ok BoxTrial.VBox8920.node_checks (by decide +kernel)
theorem marginK_8920 : BoxMarginAt BoxTrial.VBox8920.target (floorOfK 4000 8920 BoxTrial.VBox8920.target) :=
  boxMarginAt_mono marginAt_8920 (by decide +kernel)
open private BoxTrial.VBox8926.whole_ok BoxTrial.VBox8926.node_checks BoxTrial.VBox8926.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8926
/-- archive line 8926: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8926 : BoxMarginAt BoxTrial.VBox8926.target (17/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8926.whole_ok BoxTrial.VBox8926.node_checks (by decide +kernel)
theorem marginK_8926 : BoxMarginAt BoxTrial.VBox8926.target (floorOfK 4000 8926 BoxTrial.VBox8926.target) :=
  boxMarginAt_mono marginAt_8926 (by decide +kernel)
open private BoxTrial.VBox8929.whole_ok BoxTrial.VBox8929.node_checks BoxTrial.VBox8929.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8929
/-- archive line 8929: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8929 : BoxMarginAt BoxTrial.VBox8929.target (19/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8929.whole_ok BoxTrial.VBox8929.node_checks (by decide +kernel)
theorem marginK_8929 : BoxMarginAt BoxTrial.VBox8929.target (floorOfK 4000 8929 BoxTrial.VBox8929.target) :=
  boxMarginAt_mono marginAt_8929 (by decide +kernel)
open private BoxTrial.VBox8930.whole_ok BoxTrial.VBox8930.node_checks BoxTrial.VBox8930.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8930
/-- archive line 8930: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8930 : BoxMarginAt BoxTrial.VBox8930.target (9/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8930.whole_ok BoxTrial.VBox8930.node_checks (by decide +kernel)
theorem marginK_8930 : BoxMarginAt BoxTrial.VBox8930.target (floorOfK 4000 8930 BoxTrial.VBox8930.target) :=
  boxMarginAt_mono marginAt_8930 (by decide +kernel)
open private BoxTrial.VBox8935.whole_ok BoxTrial.VBox8935.node_checks BoxTrial.VBox8935.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8935
/-- archive line 8935: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8935 : BoxMarginAt BoxTrial.VBox8935.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8935.whole_ok BoxTrial.VBox8935.node_checks (by decide +kernel)
theorem marginK_8935 : BoxMarginAt BoxTrial.VBox8935.target (floorOfK 4000 8935 BoxTrial.VBox8935.target) :=
  boxMarginAt_mono marginAt_8935 (by decide +kernel)
open private BoxTrial.VBox8938.whole_ok BoxTrial.VBox8938.node_checks BoxTrial.VBox8938.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8938
/-- archive line 8938: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8938 : BoxMarginAt BoxTrial.VBox8938.target (3/2000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8938.whole_ok BoxTrial.VBox8938.node_checks (by decide +kernel)
theorem marginK_8938 : BoxMarginAt BoxTrial.VBox8938.target (floorOfK 4000 8938 BoxTrial.VBox8938.target) :=
  boxMarginAt_mono marginAt_8938 (by decide +kernel)
open private BoxTrial.VBox8945.whole_ok BoxTrial.VBox8945.node_checks BoxTrial.VBox8945.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8945
/-- archive line 8945: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8945 : BoxMarginAt BoxTrial.VBox8945.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8945.whole_ok BoxTrial.VBox8945.node_checks (by decide +kernel)
theorem marginK_8945 : BoxMarginAt BoxTrial.VBox8945.target (floorOfK 4000 8945 BoxTrial.VBox8945.target) :=
  boxMarginAt_mono marginAt_8945 (by decide +kernel)
open private BoxTrial.VBox8949.whole_ok BoxTrial.VBox8949.node_checks BoxTrial.VBox8949.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8949
/-- archive line 8949: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8949 : BoxMarginAt BoxTrial.VBox8949.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8949.whole_ok BoxTrial.VBox8949.node_checks (by decide +kernel)
theorem marginK_8949 : BoxMarginAt BoxTrial.VBox8949.target (floorOfK 4000 8949 BoxTrial.VBox8949.target) :=
  boxMarginAt_mono marginAt_8949 (by decide +kernel)
open private BoxTrial.VBox8957.whole_ok BoxTrial.VBox8957.node_checks BoxTrial.VBox8957.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8957
/-- archive line 8957: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8957 : BoxMarginAt BoxTrial.VBox8957.target (11/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8957.whole_ok BoxTrial.VBox8957.node_checks (by decide +kernel)
theorem marginK_8957 : BoxMarginAt BoxTrial.VBox8957.target (floorOfK 4000 8957 BoxTrial.VBox8957.target) :=
  boxMarginAt_mono marginAt_8957 (by decide +kernel)
open private BoxTrial.VBox8958.whole_ok BoxTrial.VBox8958.node_checks BoxTrial.VBox8958.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8958
/-- archive line 8958: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8958 : BoxMarginAt BoxTrial.VBox8958.target (39/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8958.whole_ok BoxTrial.VBox8958.node_checks (by decide +kernel)
theorem marginK_8958 : BoxMarginAt BoxTrial.VBox8958.target (floorOfK 4000 8958 BoxTrial.VBox8958.target) :=
  boxMarginAt_mono marginAt_8958 (by decide +kernel)
open private BoxTrial.VBox8960.whole_ok BoxTrial.VBox8960.node_checks BoxTrial.VBox8960.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8960
/-- archive line 8960: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8960 : BoxMarginAt BoxTrial.VBox8960.target (33/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8960.whole_ok BoxTrial.VBox8960.node_checks (by decide +kernel)
theorem marginK_8960 : BoxMarginAt BoxTrial.VBox8960.target (floorOfK 4000 8960 BoxTrial.VBox8960.target) :=
  boxMarginAt_mono marginAt_8960 (by decide +kernel)
open private BoxTrial.VBox8961.whole_ok BoxTrial.VBox8961.node_checks BoxTrial.VBox8961.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8961
/-- archive line 8961: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8961 : BoxMarginAt BoxTrial.VBox8961.target (53/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8961.whole_ok BoxTrial.VBox8961.node_checks (by decide +kernel)
theorem marginK_8961 : BoxMarginAt BoxTrial.VBox8961.target (floorOfK 4000 8961 BoxTrial.VBox8961.target) :=
  boxMarginAt_mono marginAt_8961 (by decide +kernel)
open private BoxTrial.VBox8965.whole_ok BoxTrial.VBox8965.node_checks BoxTrial.VBox8965.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8965
/-- archive line 8965: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8965 : BoxMarginAt BoxTrial.VBox8965.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8965.whole_ok BoxTrial.VBox8965.node_checks (by decide +kernel)
theorem marginK_8965 : BoxMarginAt BoxTrial.VBox8965.target (floorOfK 4000 8965 BoxTrial.VBox8965.target) :=
  boxMarginAt_mono marginAt_8965 (by decide +kernel)
open private BoxTrial.VBox8973.whole_ok BoxTrial.VBox8973.node_checks BoxTrial.VBox8973.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8973
/-- archive line 8973: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8973 : BoxMarginAt BoxTrial.VBox8973.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8973.whole_ok BoxTrial.VBox8973.node_checks (by decide +kernel)
theorem marginK_8973 : BoxMarginAt BoxTrial.VBox8973.target (floorOfK 4000 8973 BoxTrial.VBox8973.target) :=
  boxMarginAt_mono marginAt_8973 (by decide +kernel)
open private BoxTrial.VBox8984.whole_ok BoxTrial.VBox8984.node_checks BoxTrial.VBox8984.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8984
/-- archive line 8984: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8984 : BoxMarginAt BoxTrial.VBox8984.target (3/40000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8984.whole_ok BoxTrial.VBox8984.node_checks (by decide +kernel)
theorem marginK_8984 : BoxMarginAt BoxTrial.VBox8984.target (floorOfK 4000 8984 BoxTrial.VBox8984.target) :=
  boxMarginAt_mono marginAt_8984 (by decide +kernel)
open private BoxTrial.VBox8985.whole_ok BoxTrial.VBox8985.node_checks BoxTrial.VBox8985.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8985
/-- archive line 8985: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8985 : BoxMarginAt BoxTrial.VBox8985.target (81/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8985.whole_ok BoxTrial.VBox8985.node_checks (by decide +kernel)
theorem marginK_8985 : BoxMarginAt BoxTrial.VBox8985.target (floorOfK 4000 8985 BoxTrial.VBox8985.target) :=
  boxMarginAt_mono marginAt_8985 (by decide +kernel)
open private BoxTrial.VBox8987.whole_ok BoxTrial.VBox8987.node_checks BoxTrial.VBox8987.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8987
/-- archive line 8987: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8987 : BoxMarginAt BoxTrial.VBox8987.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8987.whole_ok BoxTrial.VBox8987.node_checks (by decide +kernel)
theorem marginK_8987 : BoxMarginAt BoxTrial.VBox8987.target (floorOfK 4000 8987 BoxTrial.VBox8987.target) :=
  boxMarginAt_mono marginAt_8987 (by decide +kernel)
open private BoxTrial.VBox8988.whole_ok BoxTrial.VBox8988.node_checks BoxTrial.VBox8988.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8988
/-- archive line 8988: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8988 : BoxMarginAt BoxTrial.VBox8988.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8988.whole_ok BoxTrial.VBox8988.node_checks (by decide +kernel)
theorem marginK_8988 : BoxMarginAt BoxTrial.VBox8988.target (floorOfK 4000 8988 BoxTrial.VBox8988.target) :=
  boxMarginAt_mono marginAt_8988 (by decide +kernel)
end BoxTrial.VAt_c064
