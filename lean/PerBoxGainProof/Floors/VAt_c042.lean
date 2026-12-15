import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5847
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5851
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5868
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5869
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5872
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5873
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5875
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5876
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5880
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5881
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5883
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5884
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5887
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5888
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5890
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5891
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5895
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5897
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5898
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5901
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5902
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5904
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5905
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5909
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5910
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5912
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5913
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5916
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5918
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5919
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5921
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5923
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5924
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5930
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5932
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5933
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5936
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5937
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5939
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5940
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5944
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5945
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5947
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5948
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5951
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5952
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5954
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5955
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5960
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5961
namespace BoxTrial.VAt_c042
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox5847.whole_ok BoxTrial.VBox5847.node_checks BoxTrial.VBox5847.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5847
/-- archive line 5847: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5847 : BoxMarginAt BoxTrial.VBox5847.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5847.whole_ok BoxTrial.VBox5847.node_checks (by decide +kernel)
theorem marginK_5847 : BoxMarginAt BoxTrial.VBox5847.target (floorOfK 4000 5847 BoxTrial.VBox5847.target) :=
  boxMarginAt_mono marginAt_5847 (by decide +kernel)
open private BoxTrial.VBox5851.whole_ok BoxTrial.VBox5851.node_checks BoxTrial.VBox5851.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5851
/-- archive line 5851: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5851 : BoxMarginAt BoxTrial.VBox5851.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5851.whole_ok BoxTrial.VBox5851.node_checks (by decide +kernel)
theorem marginK_5851 : BoxMarginAt BoxTrial.VBox5851.target (floorOfK 4000 5851 BoxTrial.VBox5851.target) :=
  boxMarginAt_mono marginAt_5851 (by decide +kernel)
open private BoxTrial.VBox5868.whole_ok BoxTrial.VBox5868.node_checks BoxTrial.VBox5868.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5868
/-- archive line 5868: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5868 : BoxMarginAt BoxTrial.VBox5868.target (47/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5868.whole_ok BoxTrial.VBox5868.node_checks (by decide +kernel)
theorem marginK_5868 : BoxMarginAt BoxTrial.VBox5868.target (floorOfK 4000 5868 BoxTrial.VBox5868.target) :=
  boxMarginAt_mono marginAt_5868 (by decide +kernel)
open private BoxTrial.VBox5869.whole_ok BoxTrial.VBox5869.node_checks BoxTrial.VBox5869.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5869
/-- archive line 5869: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5869 : BoxMarginAt BoxTrial.VBox5869.target (79/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5869.whole_ok BoxTrial.VBox5869.node_checks (by decide +kernel)
theorem marginK_5869 : BoxMarginAt BoxTrial.VBox5869.target (floorOfK 4000 5869 BoxTrial.VBox5869.target) :=
  boxMarginAt_mono marginAt_5869 (by decide +kernel)
open private BoxTrial.VBox5872.whole_ok BoxTrial.VBox5872.node_checks BoxTrial.VBox5872.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5872
/-- archive line 5872: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5872 : BoxMarginAt BoxTrial.VBox5872.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox5872.whole_ok BoxTrial.VBox5872.node_checks (by decide +kernel)
theorem marginK_5872 : BoxMarginAt BoxTrial.VBox5872.target (floorOfK 4000 5872 BoxTrial.VBox5872.target) :=
  boxMarginAt_mono marginAt_5872 (by decide +kernel)
open private BoxTrial.VBox5873.whole_ok BoxTrial.VBox5873.node_checks BoxTrial.VBox5873.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5873
/-- archive line 5873: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5873 : BoxMarginAt BoxTrial.VBox5873.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox5873.whole_ok BoxTrial.VBox5873.node_checks (by decide +kernel)
theorem marginK_5873 : BoxMarginAt BoxTrial.VBox5873.target (floorOfK 4000 5873 BoxTrial.VBox5873.target) :=
  boxMarginAt_mono marginAt_5873 (by decide +kernel)
open private BoxTrial.VBox5875.whole_ok BoxTrial.VBox5875.node_checks BoxTrial.VBox5875.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5875
/-- archive line 5875: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5875 : BoxMarginAt BoxTrial.VBox5875.target (23/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5875.whole_ok BoxTrial.VBox5875.node_checks (by decide +kernel)
theorem marginK_5875 : BoxMarginAt BoxTrial.VBox5875.target (floorOfK 4000 5875 BoxTrial.VBox5875.target) :=
  boxMarginAt_mono marginAt_5875 (by decide +kernel)
open private BoxTrial.VBox5876.whole_ok BoxTrial.VBox5876.node_checks BoxTrial.VBox5876.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5876
/-- archive line 5876: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5876 : BoxMarginAt BoxTrial.VBox5876.target (43/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5876.whole_ok BoxTrial.VBox5876.node_checks (by decide +kernel)
theorem marginK_5876 : BoxMarginAt BoxTrial.VBox5876.target (floorOfK 4000 5876 BoxTrial.VBox5876.target) :=
  boxMarginAt_mono marginAt_5876 (by decide +kernel)
open private BoxTrial.VBox5880.whole_ok BoxTrial.VBox5880.node_checks BoxTrial.VBox5880.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5880
/-- archive line 5880: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5880 : BoxMarginAt BoxTrial.VBox5880.target (49/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5880.whole_ok BoxTrial.VBox5880.node_checks (by decide +kernel)
theorem marginK_5880 : BoxMarginAt BoxTrial.VBox5880.target (floorOfK 4000 5880 BoxTrial.VBox5880.target) :=
  boxMarginAt_mono marginAt_5880 (by decide +kernel)
open private BoxTrial.VBox5881.whole_ok BoxTrial.VBox5881.node_checks BoxTrial.VBox5881.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5881
/-- archive line 5881: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5881 : BoxMarginAt BoxTrial.VBox5881.target (97/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5881.whole_ok BoxTrial.VBox5881.node_checks (by decide +kernel)
theorem marginK_5881 : BoxMarginAt BoxTrial.VBox5881.target (floorOfK 4000 5881 BoxTrial.VBox5881.target) :=
  boxMarginAt_mono marginAt_5881 (by decide +kernel)
open private BoxTrial.VBox5883.whole_ok BoxTrial.VBox5883.node_checks BoxTrial.VBox5883.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5883
/-- archive line 5883: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5883 : BoxMarginAt BoxTrial.VBox5883.target (81/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5883.whole_ok BoxTrial.VBox5883.node_checks (by decide +kernel)
theorem marginK_5883 : BoxMarginAt BoxTrial.VBox5883.target (floorOfK 4000 5883 BoxTrial.VBox5883.target) :=
  boxMarginAt_mono marginAt_5883 (by decide +kernel)
open private BoxTrial.VBox5884.whole_ok BoxTrial.VBox5884.node_checks BoxTrial.VBox5884.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5884
/-- archive line 5884: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5884 : BoxMarginAt BoxTrial.VBox5884.target (81/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5884.whole_ok BoxTrial.VBox5884.node_checks (by decide +kernel)
theorem marginK_5884 : BoxMarginAt BoxTrial.VBox5884.target (floorOfK 4000 5884 BoxTrial.VBox5884.target) :=
  boxMarginAt_mono marginAt_5884 (by decide +kernel)
open private BoxTrial.VBox5887.whole_ok BoxTrial.VBox5887.node_checks BoxTrial.VBox5887.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5887
/-- archive line 5887: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5887 : BoxMarginAt BoxTrial.VBox5887.target (97/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5887.whole_ok BoxTrial.VBox5887.node_checks (by decide +kernel)
theorem marginK_5887 : BoxMarginAt BoxTrial.VBox5887.target (floorOfK 4000 5887 BoxTrial.VBox5887.target) :=
  boxMarginAt_mono marginAt_5887 (by decide +kernel)
open private BoxTrial.VBox5888.whole_ok BoxTrial.VBox5888.node_checks BoxTrial.VBox5888.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5888
/-- archive line 5888: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5888 : BoxMarginAt BoxTrial.VBox5888.target (97/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5888.whole_ok BoxTrial.VBox5888.node_checks (by decide +kernel)
theorem marginK_5888 : BoxMarginAt BoxTrial.VBox5888.target (floorOfK 4000 5888 BoxTrial.VBox5888.target) :=
  boxMarginAt_mono marginAt_5888 (by decide +kernel)
open private BoxTrial.VBox5890.whole_ok BoxTrial.VBox5890.node_checks BoxTrial.VBox5890.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5890
/-- archive line 5890: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5890 : BoxMarginAt BoxTrial.VBox5890.target (81/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5890.whole_ok BoxTrial.VBox5890.node_checks (by decide +kernel)
theorem marginK_5890 : BoxMarginAt BoxTrial.VBox5890.target (floorOfK 4000 5890 BoxTrial.VBox5890.target) :=
  boxMarginAt_mono marginAt_5890 (by decide +kernel)
open private BoxTrial.VBox5891.whole_ok BoxTrial.VBox5891.node_checks BoxTrial.VBox5891.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5891
/-- archive line 5891: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5891 : BoxMarginAt BoxTrial.VBox5891.target (81/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5891.whole_ok BoxTrial.VBox5891.node_checks (by decide +kernel)
theorem marginK_5891 : BoxMarginAt BoxTrial.VBox5891.target (floorOfK 4000 5891 BoxTrial.VBox5891.target) :=
  boxMarginAt_mono marginAt_5891 (by decide +kernel)
open private BoxTrial.VBox5895.whole_ok BoxTrial.VBox5895.node_checks BoxTrial.VBox5895.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5895
/-- archive line 5895: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5895 : BoxMarginAt BoxTrial.VBox5895.target (13/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5895.whole_ok BoxTrial.VBox5895.node_checks (by decide +kernel)
theorem marginK_5895 : BoxMarginAt BoxTrial.VBox5895.target (floorOfK 4000 5895 BoxTrial.VBox5895.target) :=
  boxMarginAt_mono marginAt_5895 (by decide +kernel)
open private BoxTrial.VBox5897.whole_ok BoxTrial.VBox5897.node_checks BoxTrial.VBox5897.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5897
/-- archive line 5897: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5897 : BoxMarginAt BoxTrial.VBox5897.target (17/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5897.whole_ok BoxTrial.VBox5897.node_checks (by decide +kernel)
theorem marginK_5897 : BoxMarginAt BoxTrial.VBox5897.target (floorOfK 4000 5897 BoxTrial.VBox5897.target) :=
  boxMarginAt_mono marginAt_5897 (by decide +kernel)
open private BoxTrial.VBox5898.whole_ok BoxTrial.VBox5898.node_checks BoxTrial.VBox5898.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5898
/-- archive line 5898: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5898 : BoxMarginAt BoxTrial.VBox5898.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5898.whole_ok BoxTrial.VBox5898.node_checks (by decide +kernel)
theorem marginK_5898 : BoxMarginAt BoxTrial.VBox5898.target (floorOfK 4000 5898 BoxTrial.VBox5898.target) :=
  boxMarginAt_mono marginAt_5898 (by decide +kernel)
open private BoxTrial.VBox5901.whole_ok BoxTrial.VBox5901.node_checks BoxTrial.VBox5901.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5901
/-- archive line 5901: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5901 : BoxMarginAt BoxTrial.VBox5901.target (77/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5901.whole_ok BoxTrial.VBox5901.node_checks (by decide +kernel)
theorem marginK_5901 : BoxMarginAt BoxTrial.VBox5901.target (floorOfK 4000 5901 BoxTrial.VBox5901.target) :=
  boxMarginAt_mono marginAt_5901 (by decide +kernel)
open private BoxTrial.VBox5902.whole_ok BoxTrial.VBox5902.node_checks BoxTrial.VBox5902.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5902
/-- archive line 5902: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5902 : BoxMarginAt BoxTrial.VBox5902.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5902.whole_ok BoxTrial.VBox5902.node_checks (by decide +kernel)
theorem marginK_5902 : BoxMarginAt BoxTrial.VBox5902.target (floorOfK 4000 5902 BoxTrial.VBox5902.target) :=
  boxMarginAt_mono marginAt_5902 (by decide +kernel)
open private BoxTrial.VBox5904.whole_ok BoxTrial.VBox5904.node_checks BoxTrial.VBox5904.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5904
/-- archive line 5904: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5904 : BoxMarginAt BoxTrial.VBox5904.target (13/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5904.whole_ok BoxTrial.VBox5904.node_checks (by decide +kernel)
theorem marginK_5904 : BoxMarginAt BoxTrial.VBox5904.target (floorOfK 4000 5904 BoxTrial.VBox5904.target) :=
  boxMarginAt_mono marginAt_5904 (by decide +kernel)
open private BoxTrial.VBox5905.whole_ok BoxTrial.VBox5905.node_checks BoxTrial.VBox5905.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5905
/-- archive line 5905: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5905 : BoxMarginAt BoxTrial.VBox5905.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5905.whole_ok BoxTrial.VBox5905.node_checks (by decide +kernel)
theorem marginK_5905 : BoxMarginAt BoxTrial.VBox5905.target (floorOfK 4000 5905 BoxTrial.VBox5905.target) :=
  boxMarginAt_mono marginAt_5905 (by decide +kernel)
open private BoxTrial.VBox5909.whole_ok BoxTrial.VBox5909.node_checks BoxTrial.VBox5909.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5909
/-- archive line 5909: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5909 : BoxMarginAt BoxTrial.VBox5909.target (33/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5909.whole_ok BoxTrial.VBox5909.node_checks (by decide +kernel)
theorem marginK_5909 : BoxMarginAt BoxTrial.VBox5909.target (floorOfK 4000 5909 BoxTrial.VBox5909.target) :=
  boxMarginAt_mono marginAt_5909 (by decide +kernel)
open private BoxTrial.VBox5910.whole_ok BoxTrial.VBox5910.node_checks BoxTrial.VBox5910.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5910
/-- archive line 5910: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5910 : BoxMarginAt BoxTrial.VBox5910.target (33/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5910.whole_ok BoxTrial.VBox5910.node_checks (by decide +kernel)
theorem marginK_5910 : BoxMarginAt BoxTrial.VBox5910.target (floorOfK 4000 5910 BoxTrial.VBox5910.target) :=
  boxMarginAt_mono marginAt_5910 (by decide +kernel)
open private BoxTrial.VBox5912.whole_ok BoxTrial.VBox5912.node_checks BoxTrial.VBox5912.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5912
/-- archive line 5912: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5912 : BoxMarginAt BoxTrial.VBox5912.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5912.whole_ok BoxTrial.VBox5912.node_checks (by decide +kernel)
theorem marginK_5912 : BoxMarginAt BoxTrial.VBox5912.target (floorOfK 4000 5912 BoxTrial.VBox5912.target) :=
  boxMarginAt_mono marginAt_5912 (by decide +kernel)
open private BoxTrial.VBox5913.whole_ok BoxTrial.VBox5913.node_checks BoxTrial.VBox5913.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5913
/-- archive line 5913: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5913 : BoxMarginAt BoxTrial.VBox5913.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5913.whole_ok BoxTrial.VBox5913.node_checks (by decide +kernel)
theorem marginK_5913 : BoxMarginAt BoxTrial.VBox5913.target (floorOfK 4000 5913 BoxTrial.VBox5913.target) :=
  boxMarginAt_mono marginAt_5913 (by decide +kernel)
open private BoxTrial.VBox5916.whole_ok BoxTrial.VBox5916.node_checks BoxTrial.VBox5916.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5916
/-- archive line 5916: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5916 : BoxMarginAt BoxTrial.VBox5916.target (33/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5916.whole_ok BoxTrial.VBox5916.node_checks (by decide +kernel)
theorem marginK_5916 : BoxMarginAt BoxTrial.VBox5916.target (floorOfK 4000 5916 BoxTrial.VBox5916.target) :=
  boxMarginAt_mono marginAt_5916 (by decide +kernel)
open private BoxTrial.VBox5918.whole_ok BoxTrial.VBox5918.node_checks BoxTrial.VBox5918.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5918
/-- archive line 5918: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5918 : BoxMarginAt BoxTrial.VBox5918.target (41/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5918.whole_ok BoxTrial.VBox5918.node_checks (by decide +kernel)
theorem marginK_5918 : BoxMarginAt BoxTrial.VBox5918.target (floorOfK 4000 5918 BoxTrial.VBox5918.target) :=
  boxMarginAt_mono marginAt_5918 (by decide +kernel)
open private BoxTrial.VBox5919.whole_ok BoxTrial.VBox5919.node_checks BoxTrial.VBox5919.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5919
/-- archive line 5919: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5919 : BoxMarginAt BoxTrial.VBox5919.target (39/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5919.whole_ok BoxTrial.VBox5919.node_checks (by decide +kernel)
theorem marginK_5919 : BoxMarginAt BoxTrial.VBox5919.target (floorOfK 4000 5919 BoxTrial.VBox5919.target) :=
  boxMarginAt_mono marginAt_5919 (by decide +kernel)
open private BoxTrial.VBox5921.whole_ok BoxTrial.VBox5921.node_checks BoxTrial.VBox5921.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5921
/-- archive line 5921: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5921 : BoxMarginAt BoxTrial.VBox5921.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5921.whole_ok BoxTrial.VBox5921.node_checks (by decide +kernel)
theorem marginK_5921 : BoxMarginAt BoxTrial.VBox5921.target (floorOfK 4000 5921 BoxTrial.VBox5921.target) :=
  boxMarginAt_mono marginAt_5921 (by decide +kernel)
open private BoxTrial.VBox5923.whole_ok BoxTrial.VBox5923.node_checks BoxTrial.VBox5923.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5923
/-- archive line 5923: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5923 : BoxMarginAt BoxTrial.VBox5923.target (7/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5923.whole_ok BoxTrial.VBox5923.node_checks (by decide +kernel)
theorem marginK_5923 : BoxMarginAt BoxTrial.VBox5923.target (floorOfK 4000 5923 BoxTrial.VBox5923.target) :=
  boxMarginAt_mono marginAt_5923 (by decide +kernel)
open private BoxTrial.VBox5924.whole_ok BoxTrial.VBox5924.node_checks BoxTrial.VBox5924.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5924
/-- archive line 5924: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5924 : BoxMarginAt BoxTrial.VBox5924.target (13/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5924.whole_ok BoxTrial.VBox5924.node_checks (by decide +kernel)
theorem marginK_5924 : BoxMarginAt BoxTrial.VBox5924.target (floorOfK 4000 5924 BoxTrial.VBox5924.target) :=
  boxMarginAt_mono marginAt_5924 (by decide +kernel)
open private BoxTrial.VBox5930.whole_ok BoxTrial.VBox5930.node_checks BoxTrial.VBox5930.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5930
/-- archive line 5930: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5930 : BoxMarginAt BoxTrial.VBox5930.target (81/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5930.whole_ok BoxTrial.VBox5930.node_checks (by decide +kernel)
theorem marginK_5930 : BoxMarginAt BoxTrial.VBox5930.target (floorOfK 4000 5930 BoxTrial.VBox5930.target) :=
  boxMarginAt_mono marginAt_5930 (by decide +kernel)
open private BoxTrial.VBox5932.whole_ok BoxTrial.VBox5932.node_checks BoxTrial.VBox5932.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5932
/-- archive line 5932: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5932 : BoxMarginAt BoxTrial.VBox5932.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox5932.whole_ok BoxTrial.VBox5932.node_checks (by decide +kernel)
theorem marginK_5932 : BoxMarginAt BoxTrial.VBox5932.target (floorOfK 4000 5932 BoxTrial.VBox5932.target) :=
  boxMarginAt_mono marginAt_5932 (by decide +kernel)
open private BoxTrial.VBox5933.whole_ok BoxTrial.VBox5933.node_checks BoxTrial.VBox5933.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5933
/-- archive line 5933: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5933 : BoxMarginAt BoxTrial.VBox5933.target (6/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox5933.whole_ok BoxTrial.VBox5933.node_checks (by decide +kernel)
theorem marginK_5933 : BoxMarginAt BoxTrial.VBox5933.target (floorOfK 4000 5933 BoxTrial.VBox5933.target) :=
  boxMarginAt_mono marginAt_5933 (by decide +kernel)
open private BoxTrial.VBox5936.whole_ok BoxTrial.VBox5936.node_checks BoxTrial.VBox5936.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5936
/-- archive line 5936: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5936 : BoxMarginAt BoxTrial.VBox5936.target (17/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5936.whole_ok BoxTrial.VBox5936.node_checks (by decide +kernel)
theorem marginK_5936 : BoxMarginAt BoxTrial.VBox5936.target (floorOfK 4000 5936 BoxTrial.VBox5936.target) :=
  boxMarginAt_mono marginAt_5936 (by decide +kernel)
open private BoxTrial.VBox5937.whole_ok BoxTrial.VBox5937.node_checks BoxTrial.VBox5937.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5937
/-- archive line 5937: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5937 : BoxMarginAt BoxTrial.VBox5937.target (39/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5937.whole_ok BoxTrial.VBox5937.node_checks (by decide +kernel)
theorem marginK_5937 : BoxMarginAt BoxTrial.VBox5937.target (floorOfK 4000 5937 BoxTrial.VBox5937.target) :=
  boxMarginAt_mono marginAt_5937 (by decide +kernel)
open private BoxTrial.VBox5939.whole_ok BoxTrial.VBox5939.node_checks BoxTrial.VBox5939.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5939
/-- archive line 5939: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5939 : BoxMarginAt BoxTrial.VBox5939.target (17/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5939.whole_ok BoxTrial.VBox5939.node_checks (by decide +kernel)
theorem marginK_5939 : BoxMarginAt BoxTrial.VBox5939.target (floorOfK 4000 5939 BoxTrial.VBox5939.target) :=
  boxMarginAt_mono marginAt_5939 (by decide +kernel)
open private BoxTrial.VBox5940.whole_ok BoxTrial.VBox5940.node_checks BoxTrial.VBox5940.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5940
/-- archive line 5940: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5940 : BoxMarginAt BoxTrial.VBox5940.target (79/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5940.whole_ok BoxTrial.VBox5940.node_checks (by decide +kernel)
theorem marginK_5940 : BoxMarginAt BoxTrial.VBox5940.target (floorOfK 4000 5940 BoxTrial.VBox5940.target) :=
  boxMarginAt_mono marginAt_5940 (by decide +kernel)
open private BoxTrial.VBox5944.whole_ok BoxTrial.VBox5944.node_checks BoxTrial.VBox5944.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5944
/-- archive line 5944: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5944 : BoxMarginAt BoxTrial.VBox5944.target (11/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5944.whole_ok BoxTrial.VBox5944.node_checks (by decide +kernel)
theorem marginK_5944 : BoxMarginAt BoxTrial.VBox5944.target (floorOfK 4000 5944 BoxTrial.VBox5944.target) :=
  boxMarginAt_mono marginAt_5944 (by decide +kernel)
open private BoxTrial.VBox5945.whole_ok BoxTrial.VBox5945.node_checks BoxTrial.VBox5945.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5945
/-- archive line 5945: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5945 : BoxMarginAt BoxTrial.VBox5945.target (83/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5945.whole_ok BoxTrial.VBox5945.node_checks (by decide +kernel)
theorem marginK_5945 : BoxMarginAt BoxTrial.VBox5945.target (floorOfK 4000 5945 BoxTrial.VBox5945.target) :=
  boxMarginAt_mono marginAt_5945 (by decide +kernel)
open private BoxTrial.VBox5947.whole_ok BoxTrial.VBox5947.node_checks BoxTrial.VBox5947.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5947
/-- archive line 5947: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5947 : BoxMarginAt BoxTrial.VBox5947.target (9/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5947.whole_ok BoxTrial.VBox5947.node_checks (by decide +kernel)
theorem marginK_5947 : BoxMarginAt BoxTrial.VBox5947.target (floorOfK 4000 5947 BoxTrial.VBox5947.target) :=
  boxMarginAt_mono marginAt_5947 (by decide +kernel)
open private BoxTrial.VBox5948.whole_ok BoxTrial.VBox5948.node_checks BoxTrial.VBox5948.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5948
/-- archive line 5948: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5948 : BoxMarginAt BoxTrial.VBox5948.target (21/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5948.whole_ok BoxTrial.VBox5948.node_checks (by decide +kernel)
theorem marginK_5948 : BoxMarginAt BoxTrial.VBox5948.target (floorOfK 4000 5948 BoxTrial.VBox5948.target) :=
  boxMarginAt_mono marginAt_5948 (by decide +kernel)
open private BoxTrial.VBox5951.whole_ok BoxTrial.VBox5951.node_checks BoxTrial.VBox5951.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5951
/-- archive line 5951: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5951 : BoxMarginAt BoxTrial.VBox5951.target (9/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5951.whole_ok BoxTrial.VBox5951.node_checks (by decide +kernel)
theorem marginK_5951 : BoxMarginAt BoxTrial.VBox5951.target (floorOfK 4000 5951 BoxTrial.VBox5951.target) :=
  boxMarginAt_mono marginAt_5951 (by decide +kernel)
open private BoxTrial.VBox5952.whole_ok BoxTrial.VBox5952.node_checks BoxTrial.VBox5952.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5952
/-- archive line 5952: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5952 : BoxMarginAt BoxTrial.VBox5952.target (17/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5952.whole_ok BoxTrial.VBox5952.node_checks (by decide +kernel)
theorem marginK_5952 : BoxMarginAt BoxTrial.VBox5952.target (floorOfK 4000 5952 BoxTrial.VBox5952.target) :=
  boxMarginAt_mono marginAt_5952 (by decide +kernel)
open private BoxTrial.VBox5954.whole_ok BoxTrial.VBox5954.node_checks BoxTrial.VBox5954.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5954
/-- archive line 5954: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5954 : BoxMarginAt BoxTrial.VBox5954.target (37/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5954.whole_ok BoxTrial.VBox5954.node_checks (by decide +kernel)
theorem marginK_5954 : BoxMarginAt BoxTrial.VBox5954.target (floorOfK 4000 5954 BoxTrial.VBox5954.target) :=
  boxMarginAt_mono marginAt_5954 (by decide +kernel)
open private BoxTrial.VBox5955.whole_ok BoxTrial.VBox5955.node_checks BoxTrial.VBox5955.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5955
/-- archive line 5955: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5955 : BoxMarginAt BoxTrial.VBox5955.target (17/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5955.whole_ok BoxTrial.VBox5955.node_checks (by decide +kernel)
theorem marginK_5955 : BoxMarginAt BoxTrial.VBox5955.target (floorOfK 4000 5955 BoxTrial.VBox5955.target) :=
  boxMarginAt_mono marginAt_5955 (by decide +kernel)
open private BoxTrial.VBox5960.whole_ok BoxTrial.VBox5960.node_checks BoxTrial.VBox5960.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5960
/-- archive line 5960: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5960 : BoxMarginAt BoxTrial.VBox5960.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox5960.whole_ok BoxTrial.VBox5960.node_checks (by decide +kernel)
theorem marginK_5960 : BoxMarginAt BoxTrial.VBox5960.target (floorOfK 4000 5960 BoxTrial.VBox5960.target) :=
  boxMarginAt_mono marginAt_5960 (by decide +kernel)
open private BoxTrial.VBox5961.whole_ok BoxTrial.VBox5961.node_checks BoxTrial.VBox5961.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5961
/-- archive line 5961: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5961 : BoxMarginAt BoxTrial.VBox5961.target (49/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5961.whole_ok BoxTrial.VBox5961.node_checks (by decide +kernel)
theorem marginK_5961 : BoxMarginAt BoxTrial.VBox5961.target (floorOfK 4000 5961 BoxTrial.VBox5961.target) :=
  boxMarginAt_mono marginAt_5961 (by decide +kernel)
end BoxTrial.VAt_c042
