import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2845
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2847
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2848
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2851
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2853
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2854
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2856
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2859
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2860
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2862
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2863
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2869
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2870
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2872
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2873
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2876
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2877
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2879
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2880
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2884
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2885
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2887
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2888
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2891
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2892
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2894
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2895
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2900
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2901
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2903
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2904
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2907
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2908
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2910
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2911
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2915
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2917
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2918
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2921
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2922
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2925
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2926
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2928
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2929
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2932
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2935
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2936
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2938
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2939
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2942
namespace BoxTrial.VAt_c019
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox2845.whole_ok BoxTrial.VBox2845.node_checks BoxTrial.VBox2845.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2845
/-- archive line 2845: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2845 : BoxMarginAt BoxTrial.VBox2845.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2845.whole_ok BoxTrial.VBox2845.node_checks (by decide +kernel)
theorem marginK_2845 : BoxMarginAt BoxTrial.VBox2845.target (floorOfK 4000 2845 BoxTrial.VBox2845.target) :=
  boxMarginAt_mono marginAt_2845 (by decide +kernel)
open private BoxTrial.VBox2847.whole_ok BoxTrial.VBox2847.node_checks BoxTrial.VBox2847.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2847
/-- archive line 2847: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2847 : BoxMarginAt BoxTrial.VBox2847.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2847.whole_ok BoxTrial.VBox2847.node_checks (by decide +kernel)
theorem marginK_2847 : BoxMarginAt BoxTrial.VBox2847.target (floorOfK 4000 2847 BoxTrial.VBox2847.target) :=
  boxMarginAt_mono marginAt_2847 (by decide +kernel)
open private BoxTrial.VBox2848.whole_ok BoxTrial.VBox2848.node_checks BoxTrial.VBox2848.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2848
/-- archive line 2848: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2848 : BoxMarginAt BoxTrial.VBox2848.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox2848.whole_ok BoxTrial.VBox2848.node_checks (by decide +kernel)
theorem marginK_2848 : BoxMarginAt BoxTrial.VBox2848.target (floorOfK 4000 2848 BoxTrial.VBox2848.target) :=
  boxMarginAt_mono marginAt_2848 (by decide +kernel)
open private BoxTrial.VBox2851.whole_ok BoxTrial.VBox2851.node_checks BoxTrial.VBox2851.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2851
/-- archive line 2851: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2851 : BoxMarginAt BoxTrial.VBox2851.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2851.whole_ok BoxTrial.VBox2851.node_checks (by decide +kernel)
theorem marginK_2851 : BoxMarginAt BoxTrial.VBox2851.target (floorOfK 4000 2851 BoxTrial.VBox2851.target) :=
  boxMarginAt_mono marginAt_2851 (by decide +kernel)
open private BoxTrial.VBox2853.whole_ok BoxTrial.VBox2853.node_checks BoxTrial.VBox2853.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2853
/-- archive line 2853: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2853 : BoxMarginAt BoxTrial.VBox2853.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2853.whole_ok BoxTrial.VBox2853.node_checks (by decide +kernel)
theorem marginK_2853 : BoxMarginAt BoxTrial.VBox2853.target (floorOfK 4000 2853 BoxTrial.VBox2853.target) :=
  boxMarginAt_mono marginAt_2853 (by decide +kernel)
open private BoxTrial.VBox2854.whole_ok BoxTrial.VBox2854.node_checks BoxTrial.VBox2854.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2854
/-- archive line 2854: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2854 : BoxMarginAt BoxTrial.VBox2854.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox2854.whole_ok BoxTrial.VBox2854.node_checks (by decide +kernel)
theorem marginK_2854 : BoxMarginAt BoxTrial.VBox2854.target (floorOfK 4000 2854 BoxTrial.VBox2854.target) :=
  boxMarginAt_mono marginAt_2854 (by decide +kernel)
open private BoxTrial.VBox2856.whole_ok BoxTrial.VBox2856.node_checks BoxTrial.VBox2856.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2856
/-- archive line 2856: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2856 : BoxMarginAt BoxTrial.VBox2856.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2856.whole_ok BoxTrial.VBox2856.node_checks (by decide +kernel)
theorem marginK_2856 : BoxMarginAt BoxTrial.VBox2856.target (floorOfK 4000 2856 BoxTrial.VBox2856.target) :=
  boxMarginAt_mono marginAt_2856 (by decide +kernel)
open private BoxTrial.VBox2859.whole_ok BoxTrial.VBox2859.node_checks BoxTrial.VBox2859.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2859
/-- archive line 2859: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2859 : BoxMarginAt BoxTrial.VBox2859.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox2859.whole_ok BoxTrial.VBox2859.node_checks (by decide +kernel)
theorem marginK_2859 : BoxMarginAt BoxTrial.VBox2859.target (floorOfK 4000 2859 BoxTrial.VBox2859.target) :=
  boxMarginAt_mono marginAt_2859 (by decide +kernel)
open private BoxTrial.VBox2860.whole_ok BoxTrial.VBox2860.node_checks BoxTrial.VBox2860.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2860
/-- archive line 2860: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2860 : BoxMarginAt BoxTrial.VBox2860.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2860.whole_ok BoxTrial.VBox2860.node_checks (by decide +kernel)
theorem marginK_2860 : BoxMarginAt BoxTrial.VBox2860.target (floorOfK 4000 2860 BoxTrial.VBox2860.target) :=
  boxMarginAt_mono marginAt_2860 (by decide +kernel)
open private BoxTrial.VBox2862.whole_ok BoxTrial.VBox2862.node_checks BoxTrial.VBox2862.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2862
/-- archive line 2862: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2862 : BoxMarginAt BoxTrial.VBox2862.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2862.whole_ok BoxTrial.VBox2862.node_checks (by decide +kernel)
theorem marginK_2862 : BoxMarginAt BoxTrial.VBox2862.target (floorOfK 4000 2862 BoxTrial.VBox2862.target) :=
  boxMarginAt_mono marginAt_2862 (by decide +kernel)
open private BoxTrial.VBox2863.whole_ok BoxTrial.VBox2863.node_checks BoxTrial.VBox2863.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2863
/-- archive line 2863: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2863 : BoxMarginAt BoxTrial.VBox2863.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2863.whole_ok BoxTrial.VBox2863.node_checks (by decide +kernel)
theorem marginK_2863 : BoxMarginAt BoxTrial.VBox2863.target (floorOfK 4000 2863 BoxTrial.VBox2863.target) :=
  boxMarginAt_mono marginAt_2863 (by decide +kernel)
open private BoxTrial.VBox2869.whole_ok BoxTrial.VBox2869.node_checks BoxTrial.VBox2869.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2869
/-- archive line 2869: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2869 : BoxMarginAt BoxTrial.VBox2869.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox2869.whole_ok BoxTrial.VBox2869.node_checks (by decide +kernel)
theorem marginK_2869 : BoxMarginAt BoxTrial.VBox2869.target (floorOfK 4000 2869 BoxTrial.VBox2869.target) :=
  boxMarginAt_mono marginAt_2869 (by decide +kernel)
open private BoxTrial.VBox2870.whole_ok BoxTrial.VBox2870.node_checks BoxTrial.VBox2870.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2870
/-- archive line 2870: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2870 : BoxMarginAt BoxTrial.VBox2870.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2870.whole_ok BoxTrial.VBox2870.node_checks (by decide +kernel)
theorem marginK_2870 : BoxMarginAt BoxTrial.VBox2870.target (floorOfK 4000 2870 BoxTrial.VBox2870.target) :=
  boxMarginAt_mono marginAt_2870 (by decide +kernel)
open private BoxTrial.VBox2872.whole_ok BoxTrial.VBox2872.node_checks BoxTrial.VBox2872.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2872
/-- archive line 2872: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2872 : BoxMarginAt BoxTrial.VBox2872.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2872.whole_ok BoxTrial.VBox2872.node_checks (by decide +kernel)
theorem marginK_2872 : BoxMarginAt BoxTrial.VBox2872.target (floorOfK 4000 2872 BoxTrial.VBox2872.target) :=
  boxMarginAt_mono marginAt_2872 (by decide +kernel)
open private BoxTrial.VBox2873.whole_ok BoxTrial.VBox2873.node_checks BoxTrial.VBox2873.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2873
/-- archive line 2873: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2873 : BoxMarginAt BoxTrial.VBox2873.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox2873.whole_ok BoxTrial.VBox2873.node_checks (by decide +kernel)
theorem marginK_2873 : BoxMarginAt BoxTrial.VBox2873.target (floorOfK 4000 2873 BoxTrial.VBox2873.target) :=
  boxMarginAt_mono marginAt_2873 (by decide +kernel)
open private BoxTrial.VBox2876.whole_ok BoxTrial.VBox2876.node_checks BoxTrial.VBox2876.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2876
/-- archive line 2876: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2876 : BoxMarginAt BoxTrial.VBox2876.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2876.whole_ok BoxTrial.VBox2876.node_checks (by decide +kernel)
theorem marginK_2876 : BoxMarginAt BoxTrial.VBox2876.target (floorOfK 4000 2876 BoxTrial.VBox2876.target) :=
  boxMarginAt_mono marginAt_2876 (by decide +kernel)
open private BoxTrial.VBox2877.whole_ok BoxTrial.VBox2877.node_checks BoxTrial.VBox2877.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2877
/-- archive line 2877: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2877 : BoxMarginAt BoxTrial.VBox2877.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2877.whole_ok BoxTrial.VBox2877.node_checks (by decide +kernel)
theorem marginK_2877 : BoxMarginAt BoxTrial.VBox2877.target (floorOfK 4000 2877 BoxTrial.VBox2877.target) :=
  boxMarginAt_mono marginAt_2877 (by decide +kernel)
open private BoxTrial.VBox2879.whole_ok BoxTrial.VBox2879.node_checks BoxTrial.VBox2879.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2879
/-- archive line 2879: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2879 : BoxMarginAt BoxTrial.VBox2879.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2879.whole_ok BoxTrial.VBox2879.node_checks (by decide +kernel)
theorem marginK_2879 : BoxMarginAt BoxTrial.VBox2879.target (floorOfK 4000 2879 BoxTrial.VBox2879.target) :=
  boxMarginAt_mono marginAt_2879 (by decide +kernel)
open private BoxTrial.VBox2880.whole_ok BoxTrial.VBox2880.node_checks BoxTrial.VBox2880.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2880
/-- archive line 2880: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2880 : BoxMarginAt BoxTrial.VBox2880.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2880.whole_ok BoxTrial.VBox2880.node_checks (by decide +kernel)
theorem marginK_2880 : BoxMarginAt BoxTrial.VBox2880.target (floorOfK 4000 2880 BoxTrial.VBox2880.target) :=
  boxMarginAt_mono marginAt_2880 (by decide +kernel)
open private BoxTrial.VBox2884.whole_ok BoxTrial.VBox2884.node_checks BoxTrial.VBox2884.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2884
/-- archive line 2884: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2884 : BoxMarginAt BoxTrial.VBox2884.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2884.whole_ok BoxTrial.VBox2884.node_checks (by decide +kernel)
theorem marginK_2884 : BoxMarginAt BoxTrial.VBox2884.target (floorOfK 4000 2884 BoxTrial.VBox2884.target) :=
  boxMarginAt_mono marginAt_2884 (by decide +kernel)
open private BoxTrial.VBox2885.whole_ok BoxTrial.VBox2885.node_checks BoxTrial.VBox2885.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2885
/-- archive line 2885: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2885 : BoxMarginAt BoxTrial.VBox2885.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox2885.whole_ok BoxTrial.VBox2885.node_checks (by decide +kernel)
theorem marginK_2885 : BoxMarginAt BoxTrial.VBox2885.target (floorOfK 4000 2885 BoxTrial.VBox2885.target) :=
  boxMarginAt_mono marginAt_2885 (by decide +kernel)
open private BoxTrial.VBox2887.whole_ok BoxTrial.VBox2887.node_checks BoxTrial.VBox2887.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2887
/-- archive line 2887: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2887 : BoxMarginAt BoxTrial.VBox2887.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2887.whole_ok BoxTrial.VBox2887.node_checks (by decide +kernel)
theorem marginK_2887 : BoxMarginAt BoxTrial.VBox2887.target (floorOfK 4000 2887 BoxTrial.VBox2887.target) :=
  boxMarginAt_mono marginAt_2887 (by decide +kernel)
open private BoxTrial.VBox2888.whole_ok BoxTrial.VBox2888.node_checks BoxTrial.VBox2888.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2888
/-- archive line 2888: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2888 : BoxMarginAt BoxTrial.VBox2888.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox2888.whole_ok BoxTrial.VBox2888.node_checks (by decide +kernel)
theorem marginK_2888 : BoxMarginAt BoxTrial.VBox2888.target (floorOfK 4000 2888 BoxTrial.VBox2888.target) :=
  boxMarginAt_mono marginAt_2888 (by decide +kernel)
open private BoxTrial.VBox2891.whole_ok BoxTrial.VBox2891.node_checks BoxTrial.VBox2891.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2891
/-- archive line 2891: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2891 : BoxMarginAt BoxTrial.VBox2891.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2891.whole_ok BoxTrial.VBox2891.node_checks (by decide +kernel)
theorem marginK_2891 : BoxMarginAt BoxTrial.VBox2891.target (floorOfK 4000 2891 BoxTrial.VBox2891.target) :=
  boxMarginAt_mono marginAt_2891 (by decide +kernel)
open private BoxTrial.VBox2892.whole_ok BoxTrial.VBox2892.node_checks BoxTrial.VBox2892.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2892
/-- archive line 2892: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2892 : BoxMarginAt BoxTrial.VBox2892.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2892.whole_ok BoxTrial.VBox2892.node_checks (by decide +kernel)
theorem marginK_2892 : BoxMarginAt BoxTrial.VBox2892.target (floorOfK 4000 2892 BoxTrial.VBox2892.target) :=
  boxMarginAt_mono marginAt_2892 (by decide +kernel)
open private BoxTrial.VBox2894.whole_ok BoxTrial.VBox2894.node_checks BoxTrial.VBox2894.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2894
/-- archive line 2894: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2894 : BoxMarginAt BoxTrial.VBox2894.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2894.whole_ok BoxTrial.VBox2894.node_checks (by decide +kernel)
theorem marginK_2894 : BoxMarginAt BoxTrial.VBox2894.target (floorOfK 4000 2894 BoxTrial.VBox2894.target) :=
  boxMarginAt_mono marginAt_2894 (by decide +kernel)
open private BoxTrial.VBox2895.whole_ok BoxTrial.VBox2895.node_checks BoxTrial.VBox2895.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2895
/-- archive line 2895: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2895 : BoxMarginAt BoxTrial.VBox2895.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2895.whole_ok BoxTrial.VBox2895.node_checks (by decide +kernel)
theorem marginK_2895 : BoxMarginAt BoxTrial.VBox2895.target (floorOfK 4000 2895 BoxTrial.VBox2895.target) :=
  boxMarginAt_mono marginAt_2895 (by decide +kernel)
open private BoxTrial.VBox2900.whole_ok BoxTrial.VBox2900.node_checks BoxTrial.VBox2900.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2900
/-- archive line 2900: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2900 : BoxMarginAt BoxTrial.VBox2900.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2900.whole_ok BoxTrial.VBox2900.node_checks (by decide +kernel)
theorem marginK_2900 : BoxMarginAt BoxTrial.VBox2900.target (floorOfK 4000 2900 BoxTrial.VBox2900.target) :=
  boxMarginAt_mono marginAt_2900 (by decide +kernel)
open private BoxTrial.VBox2901.whole_ok BoxTrial.VBox2901.node_checks BoxTrial.VBox2901.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2901
/-- archive line 2901: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2901 : BoxMarginAt BoxTrial.VBox2901.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2901.whole_ok BoxTrial.VBox2901.node_checks (by decide +kernel)
theorem marginK_2901 : BoxMarginAt BoxTrial.VBox2901.target (floorOfK 4000 2901 BoxTrial.VBox2901.target) :=
  boxMarginAt_mono marginAt_2901 (by decide +kernel)
open private BoxTrial.VBox2903.whole_ok BoxTrial.VBox2903.node_checks BoxTrial.VBox2903.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2903
/-- archive line 2903: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2903 : BoxMarginAt BoxTrial.VBox2903.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2903.whole_ok BoxTrial.VBox2903.node_checks (by decide +kernel)
theorem marginK_2903 : BoxMarginAt BoxTrial.VBox2903.target (floorOfK 4000 2903 BoxTrial.VBox2903.target) :=
  boxMarginAt_mono marginAt_2903 (by decide +kernel)
open private BoxTrial.VBox2904.whole_ok BoxTrial.VBox2904.node_checks BoxTrial.VBox2904.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2904
/-- archive line 2904: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2904 : BoxMarginAt BoxTrial.VBox2904.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2904.whole_ok BoxTrial.VBox2904.node_checks (by decide +kernel)
theorem marginK_2904 : BoxMarginAt BoxTrial.VBox2904.target (floorOfK 4000 2904 BoxTrial.VBox2904.target) :=
  boxMarginAt_mono marginAt_2904 (by decide +kernel)
open private BoxTrial.VBox2907.whole_ok BoxTrial.VBox2907.node_checks BoxTrial.VBox2907.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2907
/-- archive line 2907: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2907 : BoxMarginAt BoxTrial.VBox2907.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2907.whole_ok BoxTrial.VBox2907.node_checks (by decide +kernel)
theorem marginK_2907 : BoxMarginAt BoxTrial.VBox2907.target (floorOfK 4000 2907 BoxTrial.VBox2907.target) :=
  boxMarginAt_mono marginAt_2907 (by decide +kernel)
open private BoxTrial.VBox2908.whole_ok BoxTrial.VBox2908.node_checks BoxTrial.VBox2908.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2908
/-- archive line 2908: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2908 : BoxMarginAt BoxTrial.VBox2908.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2908.whole_ok BoxTrial.VBox2908.node_checks (by decide +kernel)
theorem marginK_2908 : BoxMarginAt BoxTrial.VBox2908.target (floorOfK 4000 2908 BoxTrial.VBox2908.target) :=
  boxMarginAt_mono marginAt_2908 (by decide +kernel)
open private BoxTrial.VBox2910.whole_ok BoxTrial.VBox2910.node_checks BoxTrial.VBox2910.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2910
/-- archive line 2910: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2910 : BoxMarginAt BoxTrial.VBox2910.target (1/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2910.whole_ok BoxTrial.VBox2910.node_checks (by decide +kernel)
theorem marginK_2910 : BoxMarginAt BoxTrial.VBox2910.target (floorOfK 4000 2910 BoxTrial.VBox2910.target) :=
  boxMarginAt_mono marginAt_2910 (by decide +kernel)
open private BoxTrial.VBox2911.whole_ok BoxTrial.VBox2911.node_checks BoxTrial.VBox2911.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2911
/-- archive line 2911: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2911 : BoxMarginAt BoxTrial.VBox2911.target (11/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2911.whole_ok BoxTrial.VBox2911.node_checks (by decide +kernel)
theorem marginK_2911 : BoxMarginAt BoxTrial.VBox2911.target (floorOfK 4000 2911 BoxTrial.VBox2911.target) :=
  boxMarginAt_mono marginAt_2911 (by decide +kernel)
open private BoxTrial.VBox2915.whole_ok BoxTrial.VBox2915.node_checks BoxTrial.VBox2915.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2915
/-- archive line 2915: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2915 : BoxMarginAt BoxTrial.VBox2915.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2915.whole_ok BoxTrial.VBox2915.node_checks (by decide +kernel)
theorem marginK_2915 : BoxMarginAt BoxTrial.VBox2915.target (floorOfK 4000 2915 BoxTrial.VBox2915.target) :=
  boxMarginAt_mono marginAt_2915 (by decide +kernel)
open private BoxTrial.VBox2917.whole_ok BoxTrial.VBox2917.node_checks BoxTrial.VBox2917.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2917
/-- archive line 2917: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2917 : BoxMarginAt BoxTrial.VBox2917.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2917.whole_ok BoxTrial.VBox2917.node_checks (by decide +kernel)
theorem marginK_2917 : BoxMarginAt BoxTrial.VBox2917.target (floorOfK 4000 2917 BoxTrial.VBox2917.target) :=
  boxMarginAt_mono marginAt_2917 (by decide +kernel)
open private BoxTrial.VBox2918.whole_ok BoxTrial.VBox2918.node_checks BoxTrial.VBox2918.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2918
/-- archive line 2918: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2918 : BoxMarginAt BoxTrial.VBox2918.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2918.whole_ok BoxTrial.VBox2918.node_checks (by decide +kernel)
theorem marginK_2918 : BoxMarginAt BoxTrial.VBox2918.target (floorOfK 4000 2918 BoxTrial.VBox2918.target) :=
  boxMarginAt_mono marginAt_2918 (by decide +kernel)
open private BoxTrial.VBox2921.whole_ok BoxTrial.VBox2921.node_checks BoxTrial.VBox2921.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2921
/-- archive line 2921: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2921 : BoxMarginAt BoxTrial.VBox2921.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2921.whole_ok BoxTrial.VBox2921.node_checks (by decide +kernel)
theorem marginK_2921 : BoxMarginAt BoxTrial.VBox2921.target (floorOfK 4000 2921 BoxTrial.VBox2921.target) :=
  boxMarginAt_mono marginAt_2921 (by decide +kernel)
open private BoxTrial.VBox2922.whole_ok BoxTrial.VBox2922.node_checks BoxTrial.VBox2922.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2922
/-- archive line 2922: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2922 : BoxMarginAt BoxTrial.VBox2922.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2922.whole_ok BoxTrial.VBox2922.node_checks (by decide +kernel)
theorem marginK_2922 : BoxMarginAt BoxTrial.VBox2922.target (floorOfK 4000 2922 BoxTrial.VBox2922.target) :=
  boxMarginAt_mono marginAt_2922 (by decide +kernel)
open private BoxTrial.VBox2925.whole_ok BoxTrial.VBox2925.node_checks BoxTrial.VBox2925.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2925
/-- archive line 2925: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2925 : BoxMarginAt BoxTrial.VBox2925.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2925.whole_ok BoxTrial.VBox2925.node_checks (by decide +kernel)
theorem marginK_2925 : BoxMarginAt BoxTrial.VBox2925.target (floorOfK 4000 2925 BoxTrial.VBox2925.target) :=
  boxMarginAt_mono marginAt_2925 (by decide +kernel)
open private BoxTrial.VBox2926.whole_ok BoxTrial.VBox2926.node_checks BoxTrial.VBox2926.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2926
/-- archive line 2926: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2926 : BoxMarginAt BoxTrial.VBox2926.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox2926.whole_ok BoxTrial.VBox2926.node_checks (by decide +kernel)
theorem marginK_2926 : BoxMarginAt BoxTrial.VBox2926.target (floorOfK 4000 2926 BoxTrial.VBox2926.target) :=
  boxMarginAt_mono marginAt_2926 (by decide +kernel)
open private BoxTrial.VBox2928.whole_ok BoxTrial.VBox2928.node_checks BoxTrial.VBox2928.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2928
/-- archive line 2928: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2928 : BoxMarginAt BoxTrial.VBox2928.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2928.whole_ok BoxTrial.VBox2928.node_checks (by decide +kernel)
theorem marginK_2928 : BoxMarginAt BoxTrial.VBox2928.target (floorOfK 4000 2928 BoxTrial.VBox2928.target) :=
  boxMarginAt_mono marginAt_2928 (by decide +kernel)
open private BoxTrial.VBox2929.whole_ok BoxTrial.VBox2929.node_checks BoxTrial.VBox2929.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2929
/-- archive line 2929: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2929 : BoxMarginAt BoxTrial.VBox2929.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2929.whole_ok BoxTrial.VBox2929.node_checks (by decide +kernel)
theorem marginK_2929 : BoxMarginAt BoxTrial.VBox2929.target (floorOfK 4000 2929 BoxTrial.VBox2929.target) :=
  boxMarginAt_mono marginAt_2929 (by decide +kernel)
open private BoxTrial.VBox2932.whole_ok BoxTrial.VBox2932.node_checks BoxTrial.VBox2932.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2932
/-- archive line 2932: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2932 : BoxMarginAt BoxTrial.VBox2932.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2932.whole_ok BoxTrial.VBox2932.node_checks (by decide +kernel)
theorem marginK_2932 : BoxMarginAt BoxTrial.VBox2932.target (floorOfK 4000 2932 BoxTrial.VBox2932.target) :=
  boxMarginAt_mono marginAt_2932 (by decide +kernel)
open private BoxTrial.VBox2935.whole_ok BoxTrial.VBox2935.node_checks BoxTrial.VBox2935.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2935
/-- archive line 2935: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2935 : BoxMarginAt BoxTrial.VBox2935.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2935.whole_ok BoxTrial.VBox2935.node_checks (by decide +kernel)
theorem marginK_2935 : BoxMarginAt BoxTrial.VBox2935.target (floorOfK 4000 2935 BoxTrial.VBox2935.target) :=
  boxMarginAt_mono marginAt_2935 (by decide +kernel)
open private BoxTrial.VBox2936.whole_ok BoxTrial.VBox2936.node_checks BoxTrial.VBox2936.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2936
/-- archive line 2936: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2936 : BoxMarginAt BoxTrial.VBox2936.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2936.whole_ok BoxTrial.VBox2936.node_checks (by decide +kernel)
theorem marginK_2936 : BoxMarginAt BoxTrial.VBox2936.target (floorOfK 4000 2936 BoxTrial.VBox2936.target) :=
  boxMarginAt_mono marginAt_2936 (by decide +kernel)
open private BoxTrial.VBox2938.whole_ok BoxTrial.VBox2938.node_checks BoxTrial.VBox2938.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2938
/-- archive line 2938: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2938 : BoxMarginAt BoxTrial.VBox2938.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2938.whole_ok BoxTrial.VBox2938.node_checks (by decide +kernel)
theorem marginK_2938 : BoxMarginAt BoxTrial.VBox2938.target (floorOfK 4000 2938 BoxTrial.VBox2938.target) :=
  boxMarginAt_mono marginAt_2938 (by decide +kernel)
open private BoxTrial.VBox2939.whole_ok BoxTrial.VBox2939.node_checks BoxTrial.VBox2939.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2939
/-- archive line 2939: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2939 : BoxMarginAt BoxTrial.VBox2939.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2939.whole_ok BoxTrial.VBox2939.node_checks (by decide +kernel)
theorem marginK_2939 : BoxMarginAt BoxTrial.VBox2939.target (floorOfK 4000 2939 BoxTrial.VBox2939.target) :=
  boxMarginAt_mono marginAt_2939 (by decide +kernel)
open private BoxTrial.VBox2942.whole_ok BoxTrial.VBox2942.node_checks BoxTrial.VBox2942.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2942
/-- archive line 2942: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2942 : BoxMarginAt BoxTrial.VBox2942.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2942.whole_ok BoxTrial.VBox2942.node_checks (by decide +kernel)
theorem marginK_2942 : BoxMarginAt BoxTrial.VBox2942.target (floorOfK 4000 2942 BoxTrial.VBox2942.target) :=
  boxMarginAt_mono marginAt_2942 (by decide +kernel)
end BoxTrial.VAt_c019
