import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9796
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9797
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9802
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9804
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9805
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9809
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9812
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9813
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9815
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9816
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9821
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9823
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9824
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9827
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9828
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9831
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9832
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9834
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9835
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9841
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9842
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9844
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9845
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9848
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9850
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9851
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9854
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9855
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9857
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9858
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9862
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9864
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9865
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9868
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9869
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9871
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9872
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9876
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9877
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9879
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9880
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9883
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9884
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9886
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9887
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9892
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9893
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9895
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9896
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9900
namespace BoxTrial.VAt_c071
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox9796.whole_ok BoxTrial.VBox9796.node_checks BoxTrial.VBox9796.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9796
/-- archive line 9796: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9796 : BoxMarginAt BoxTrial.VBox9796.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9796.whole_ok BoxTrial.VBox9796.node_checks (by decide +kernel)
theorem marginK_9796 : BoxMarginAt BoxTrial.VBox9796.target (floorOfK 4000 9796 BoxTrial.VBox9796.target) :=
  boxMarginAt_mono marginAt_9796 (by decide +kernel)
open private BoxTrial.VBox9797.whole_ok BoxTrial.VBox9797.node_checks BoxTrial.VBox9797.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9797
/-- archive line 9797: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9797 : BoxMarginAt BoxTrial.VBox9797.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9797.whole_ok BoxTrial.VBox9797.node_checks (by decide +kernel)
theorem marginK_9797 : BoxMarginAt BoxTrial.VBox9797.target (floorOfK 4000 9797 BoxTrial.VBox9797.target) :=
  boxMarginAt_mono marginAt_9797 (by decide +kernel)
open private BoxTrial.VBox9802.whole_ok BoxTrial.VBox9802.node_checks BoxTrial.VBox9802.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9802
/-- archive line 9802: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9802 : BoxMarginAt BoxTrial.VBox9802.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9802.whole_ok BoxTrial.VBox9802.node_checks (by decide +kernel)
theorem marginK_9802 : BoxMarginAt BoxTrial.VBox9802.target (floorOfK 4000 9802 BoxTrial.VBox9802.target) :=
  boxMarginAt_mono marginAt_9802 (by decide +kernel)
open private BoxTrial.VBox9804.whole_ok BoxTrial.VBox9804.node_checks BoxTrial.VBox9804.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9804
/-- archive line 9804: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9804 : BoxMarginAt BoxTrial.VBox9804.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9804.whole_ok BoxTrial.VBox9804.node_checks (by decide +kernel)
theorem marginK_9804 : BoxMarginAt BoxTrial.VBox9804.target (floorOfK 4000 9804 BoxTrial.VBox9804.target) :=
  boxMarginAt_mono marginAt_9804 (by decide +kernel)
open private BoxTrial.VBox9805.whole_ok BoxTrial.VBox9805.node_checks BoxTrial.VBox9805.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9805
/-- archive line 9805: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9805 : BoxMarginAt BoxTrial.VBox9805.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9805.whole_ok BoxTrial.VBox9805.node_checks (by decide +kernel)
theorem marginK_9805 : BoxMarginAt BoxTrial.VBox9805.target (floorOfK 4000 9805 BoxTrial.VBox9805.target) :=
  boxMarginAt_mono marginAt_9805 (by decide +kernel)
open private BoxTrial.VBox9809.whole_ok BoxTrial.VBox9809.node_checks BoxTrial.VBox9809.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9809
/-- archive line 9809: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9809 : BoxMarginAt BoxTrial.VBox9809.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9809.whole_ok BoxTrial.VBox9809.node_checks (by decide +kernel)
theorem marginK_9809 : BoxMarginAt BoxTrial.VBox9809.target (floorOfK 4000 9809 BoxTrial.VBox9809.target) :=
  boxMarginAt_mono marginAt_9809 (by decide +kernel)
open private BoxTrial.VBox9812.whole_ok BoxTrial.VBox9812.node_checks BoxTrial.VBox9812.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9812
/-- archive line 9812: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9812 : BoxMarginAt BoxTrial.VBox9812.target (63/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9812.whole_ok BoxTrial.VBox9812.node_checks (by decide +kernel)
theorem marginK_9812 : BoxMarginAt BoxTrial.VBox9812.target (floorOfK 4000 9812 BoxTrial.VBox9812.target) :=
  boxMarginAt_mono marginAt_9812 (by decide +kernel)
open private BoxTrial.VBox9813.whole_ok BoxTrial.VBox9813.node_checks BoxTrial.VBox9813.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9813
/-- archive line 9813: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9813 : BoxMarginAt BoxTrial.VBox9813.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9813.whole_ok BoxTrial.VBox9813.node_checks (by decide +kernel)
theorem marginK_9813 : BoxMarginAt BoxTrial.VBox9813.target (floorOfK 4000 9813 BoxTrial.VBox9813.target) :=
  boxMarginAt_mono marginAt_9813 (by decide +kernel)
open private BoxTrial.VBox9815.whole_ok BoxTrial.VBox9815.node_checks BoxTrial.VBox9815.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9815
/-- archive line 9815: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9815 : BoxMarginAt BoxTrial.VBox9815.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9815.whole_ok BoxTrial.VBox9815.node_checks (by decide +kernel)
theorem marginK_9815 : BoxMarginAt BoxTrial.VBox9815.target (floorOfK 4000 9815 BoxTrial.VBox9815.target) :=
  boxMarginAt_mono marginAt_9815 (by decide +kernel)
open private BoxTrial.VBox9816.whole_ok BoxTrial.VBox9816.node_checks BoxTrial.VBox9816.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9816
/-- archive line 9816: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9816 : BoxMarginAt BoxTrial.VBox9816.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9816.whole_ok BoxTrial.VBox9816.node_checks (by decide +kernel)
theorem marginK_9816 : BoxMarginAt BoxTrial.VBox9816.target (floorOfK 4000 9816 BoxTrial.VBox9816.target) :=
  boxMarginAt_mono marginAt_9816 (by decide +kernel)
open private BoxTrial.VBox9821.whole_ok BoxTrial.VBox9821.node_checks BoxTrial.VBox9821.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9821
/-- archive line 9821: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9821 : BoxMarginAt BoxTrial.VBox9821.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9821.whole_ok BoxTrial.VBox9821.node_checks (by decide +kernel)
theorem marginK_9821 : BoxMarginAt BoxTrial.VBox9821.target (floorOfK 4000 9821 BoxTrial.VBox9821.target) :=
  boxMarginAt_mono marginAt_9821 (by decide +kernel)
open private BoxTrial.VBox9823.whole_ok BoxTrial.VBox9823.node_checks BoxTrial.VBox9823.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9823
/-- archive line 9823: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9823 : BoxMarginAt BoxTrial.VBox9823.target (7/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9823.whole_ok BoxTrial.VBox9823.node_checks (by decide +kernel)
theorem marginK_9823 : BoxMarginAt BoxTrial.VBox9823.target (floorOfK 4000 9823 BoxTrial.VBox9823.target) :=
  boxMarginAt_mono marginAt_9823 (by decide +kernel)
open private BoxTrial.VBox9824.whole_ok BoxTrial.VBox9824.node_checks BoxTrial.VBox9824.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9824
/-- archive line 9824: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9824 : BoxMarginAt BoxTrial.VBox9824.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9824.whole_ok BoxTrial.VBox9824.node_checks (by decide +kernel)
theorem marginK_9824 : BoxMarginAt BoxTrial.VBox9824.target (floorOfK 4000 9824 BoxTrial.VBox9824.target) :=
  boxMarginAt_mono marginAt_9824 (by decide +kernel)
open private BoxTrial.VBox9827.whole_ok BoxTrial.VBox9827.node_checks BoxTrial.VBox9827.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9827
/-- archive line 9827: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9827 : BoxMarginAt BoxTrial.VBox9827.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9827.whole_ok BoxTrial.VBox9827.node_checks (by decide +kernel)
theorem marginK_9827 : BoxMarginAt BoxTrial.VBox9827.target (floorOfK 4000 9827 BoxTrial.VBox9827.target) :=
  boxMarginAt_mono marginAt_9827 (by decide +kernel)
open private BoxTrial.VBox9828.whole_ok BoxTrial.VBox9828.node_checks BoxTrial.VBox9828.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9828
/-- archive line 9828: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9828 : BoxMarginAt BoxTrial.VBox9828.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9828.whole_ok BoxTrial.VBox9828.node_checks (by decide +kernel)
theorem marginK_9828 : BoxMarginAt BoxTrial.VBox9828.target (floorOfK 4000 9828 BoxTrial.VBox9828.target) :=
  boxMarginAt_mono marginAt_9828 (by decide +kernel)
open private BoxTrial.VBox9831.whole_ok BoxTrial.VBox9831.node_checks BoxTrial.VBox9831.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9831
/-- archive line 9831: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9831 : BoxMarginAt BoxTrial.VBox9831.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9831.whole_ok BoxTrial.VBox9831.node_checks (by decide +kernel)
theorem marginK_9831 : BoxMarginAt BoxTrial.VBox9831.target (floorOfK 4000 9831 BoxTrial.VBox9831.target) :=
  boxMarginAt_mono marginAt_9831 (by decide +kernel)
open private BoxTrial.VBox9832.whole_ok BoxTrial.VBox9832.node_checks BoxTrial.VBox9832.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9832
/-- archive line 9832: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9832 : BoxMarginAt BoxTrial.VBox9832.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9832.whole_ok BoxTrial.VBox9832.node_checks (by decide +kernel)
theorem marginK_9832 : BoxMarginAt BoxTrial.VBox9832.target (floorOfK 4000 9832 BoxTrial.VBox9832.target) :=
  boxMarginAt_mono marginAt_9832 (by decide +kernel)
open private BoxTrial.VBox9834.whole_ok BoxTrial.VBox9834.node_checks BoxTrial.VBox9834.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9834
/-- archive line 9834: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9834 : BoxMarginAt BoxTrial.VBox9834.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9834.whole_ok BoxTrial.VBox9834.node_checks (by decide +kernel)
theorem marginK_9834 : BoxMarginAt BoxTrial.VBox9834.target (floorOfK 4000 9834 BoxTrial.VBox9834.target) :=
  boxMarginAt_mono marginAt_9834 (by decide +kernel)
open private BoxTrial.VBox9835.whole_ok BoxTrial.VBox9835.node_checks BoxTrial.VBox9835.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9835
/-- archive line 9835: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9835 : BoxMarginAt BoxTrial.VBox9835.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9835.whole_ok BoxTrial.VBox9835.node_checks (by decide +kernel)
theorem marginK_9835 : BoxMarginAt BoxTrial.VBox9835.target (floorOfK 4000 9835 BoxTrial.VBox9835.target) :=
  boxMarginAt_mono marginAt_9835 (by decide +kernel)
open private BoxTrial.VBox9841.whole_ok BoxTrial.VBox9841.node_checks BoxTrial.VBox9841.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9841
/-- archive line 9841: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9841 : BoxMarginAt BoxTrial.VBox9841.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9841.whole_ok BoxTrial.VBox9841.node_checks (by decide +kernel)
theorem marginK_9841 : BoxMarginAt BoxTrial.VBox9841.target (floorOfK 4000 9841 BoxTrial.VBox9841.target) :=
  boxMarginAt_mono marginAt_9841 (by decide +kernel)
open private BoxTrial.VBox9842.whole_ok BoxTrial.VBox9842.node_checks BoxTrial.VBox9842.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9842
/-- archive line 9842: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9842 : BoxMarginAt BoxTrial.VBox9842.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9842.whole_ok BoxTrial.VBox9842.node_checks (by decide +kernel)
theorem marginK_9842 : BoxMarginAt BoxTrial.VBox9842.target (floorOfK 4000 9842 BoxTrial.VBox9842.target) :=
  boxMarginAt_mono marginAt_9842 (by decide +kernel)
open private BoxTrial.VBox9844.whole_ok BoxTrial.VBox9844.node_checks BoxTrial.VBox9844.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9844
/-- archive line 9844: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9844 : BoxMarginAt BoxTrial.VBox9844.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9844.whole_ok BoxTrial.VBox9844.node_checks (by decide +kernel)
theorem marginK_9844 : BoxMarginAt BoxTrial.VBox9844.target (floorOfK 4000 9844 BoxTrial.VBox9844.target) :=
  boxMarginAt_mono marginAt_9844 (by decide +kernel)
open private BoxTrial.VBox9845.whole_ok BoxTrial.VBox9845.node_checks BoxTrial.VBox9845.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9845
/-- archive line 9845: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9845 : BoxMarginAt BoxTrial.VBox9845.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9845.whole_ok BoxTrial.VBox9845.node_checks (by decide +kernel)
theorem marginK_9845 : BoxMarginAt BoxTrial.VBox9845.target (floorOfK 4000 9845 BoxTrial.VBox9845.target) :=
  boxMarginAt_mono marginAt_9845 (by decide +kernel)
open private BoxTrial.VBox9848.whole_ok BoxTrial.VBox9848.node_checks BoxTrial.VBox9848.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9848
/-- archive line 9848: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9848 : BoxMarginAt BoxTrial.VBox9848.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9848.whole_ok BoxTrial.VBox9848.node_checks (by decide +kernel)
theorem marginK_9848 : BoxMarginAt BoxTrial.VBox9848.target (floorOfK 4000 9848 BoxTrial.VBox9848.target) :=
  boxMarginAt_mono marginAt_9848 (by decide +kernel)
open private BoxTrial.VBox9850.whole_ok BoxTrial.VBox9850.node_checks BoxTrial.VBox9850.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9850
/-- archive line 9850: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9850 : BoxMarginAt BoxTrial.VBox9850.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9850.whole_ok BoxTrial.VBox9850.node_checks (by decide +kernel)
theorem marginK_9850 : BoxMarginAt BoxTrial.VBox9850.target (floorOfK 4000 9850 BoxTrial.VBox9850.target) :=
  boxMarginAt_mono marginAt_9850 (by decide +kernel)
open private BoxTrial.VBox9851.whole_ok BoxTrial.VBox9851.node_checks BoxTrial.VBox9851.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9851
/-- archive line 9851: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9851 : BoxMarginAt BoxTrial.VBox9851.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9851.whole_ok BoxTrial.VBox9851.node_checks (by decide +kernel)
theorem marginK_9851 : BoxMarginAt BoxTrial.VBox9851.target (floorOfK 4000 9851 BoxTrial.VBox9851.target) :=
  boxMarginAt_mono marginAt_9851 (by decide +kernel)
open private BoxTrial.VBox9854.whole_ok BoxTrial.VBox9854.node_checks BoxTrial.VBox9854.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9854
/-- archive line 9854: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9854 : BoxMarginAt BoxTrial.VBox9854.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9854.whole_ok BoxTrial.VBox9854.node_checks (by decide +kernel)
theorem marginK_9854 : BoxMarginAt BoxTrial.VBox9854.target (floorOfK 4000 9854 BoxTrial.VBox9854.target) :=
  boxMarginAt_mono marginAt_9854 (by decide +kernel)
open private BoxTrial.VBox9855.whole_ok BoxTrial.VBox9855.node_checks BoxTrial.VBox9855.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9855
/-- archive line 9855: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9855 : BoxMarginAt BoxTrial.VBox9855.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9855.whole_ok BoxTrial.VBox9855.node_checks (by decide +kernel)
theorem marginK_9855 : BoxMarginAt BoxTrial.VBox9855.target (floorOfK 4000 9855 BoxTrial.VBox9855.target) :=
  boxMarginAt_mono marginAt_9855 (by decide +kernel)
open private BoxTrial.VBox9857.whole_ok BoxTrial.VBox9857.node_checks BoxTrial.VBox9857.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9857
/-- archive line 9857: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9857 : BoxMarginAt BoxTrial.VBox9857.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9857.whole_ok BoxTrial.VBox9857.node_checks (by decide +kernel)
theorem marginK_9857 : BoxMarginAt BoxTrial.VBox9857.target (floorOfK 4000 9857 BoxTrial.VBox9857.target) :=
  boxMarginAt_mono marginAt_9857 (by decide +kernel)
open private BoxTrial.VBox9858.whole_ok BoxTrial.VBox9858.node_checks BoxTrial.VBox9858.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9858
/-- archive line 9858: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9858 : BoxMarginAt BoxTrial.VBox9858.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9858.whole_ok BoxTrial.VBox9858.node_checks (by decide +kernel)
theorem marginK_9858 : BoxMarginAt BoxTrial.VBox9858.target (floorOfK 4000 9858 BoxTrial.VBox9858.target) :=
  boxMarginAt_mono marginAt_9858 (by decide +kernel)
open private BoxTrial.VBox9862.whole_ok BoxTrial.VBox9862.node_checks BoxTrial.VBox9862.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9862
/-- archive line 9862: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9862 : BoxMarginAt BoxTrial.VBox9862.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9862.whole_ok BoxTrial.VBox9862.node_checks (by decide +kernel)
theorem marginK_9862 : BoxMarginAt BoxTrial.VBox9862.target (floorOfK 4000 9862 BoxTrial.VBox9862.target) :=
  boxMarginAt_mono marginAt_9862 (by decide +kernel)
open private BoxTrial.VBox9864.whole_ok BoxTrial.VBox9864.node_checks BoxTrial.VBox9864.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9864
/-- archive line 9864: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9864 : BoxMarginAt BoxTrial.VBox9864.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9864.whole_ok BoxTrial.VBox9864.node_checks (by decide +kernel)
theorem marginK_9864 : BoxMarginAt BoxTrial.VBox9864.target (floorOfK 4000 9864 BoxTrial.VBox9864.target) :=
  boxMarginAt_mono marginAt_9864 (by decide +kernel)
open private BoxTrial.VBox9865.whole_ok BoxTrial.VBox9865.node_checks BoxTrial.VBox9865.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9865
/-- archive line 9865: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9865 : BoxMarginAt BoxTrial.VBox9865.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9865.whole_ok BoxTrial.VBox9865.node_checks (by decide +kernel)
theorem marginK_9865 : BoxMarginAt BoxTrial.VBox9865.target (floorOfK 4000 9865 BoxTrial.VBox9865.target) :=
  boxMarginAt_mono marginAt_9865 (by decide +kernel)
open private BoxTrial.VBox9868.whole_ok BoxTrial.VBox9868.node_checks BoxTrial.VBox9868.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9868
/-- archive line 9868: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9868 : BoxMarginAt BoxTrial.VBox9868.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9868.whole_ok BoxTrial.VBox9868.node_checks (by decide +kernel)
theorem marginK_9868 : BoxMarginAt BoxTrial.VBox9868.target (floorOfK 4000 9868 BoxTrial.VBox9868.target) :=
  boxMarginAt_mono marginAt_9868 (by decide +kernel)
open private BoxTrial.VBox9869.whole_ok BoxTrial.VBox9869.node_checks BoxTrial.VBox9869.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9869
/-- archive line 9869: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9869 : BoxMarginAt BoxTrial.VBox9869.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9869.whole_ok BoxTrial.VBox9869.node_checks (by decide +kernel)
theorem marginK_9869 : BoxMarginAt BoxTrial.VBox9869.target (floorOfK 4000 9869 BoxTrial.VBox9869.target) :=
  boxMarginAt_mono marginAt_9869 (by decide +kernel)
open private BoxTrial.VBox9871.whole_ok BoxTrial.VBox9871.node_checks BoxTrial.VBox9871.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9871
/-- archive line 9871: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9871 : BoxMarginAt BoxTrial.VBox9871.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9871.whole_ok BoxTrial.VBox9871.node_checks (by decide +kernel)
theorem marginK_9871 : BoxMarginAt BoxTrial.VBox9871.target (floorOfK 4000 9871 BoxTrial.VBox9871.target) :=
  boxMarginAt_mono marginAt_9871 (by decide +kernel)
open private BoxTrial.VBox9872.whole_ok BoxTrial.VBox9872.node_checks BoxTrial.VBox9872.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9872
/-- archive line 9872: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9872 : BoxMarginAt BoxTrial.VBox9872.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9872.whole_ok BoxTrial.VBox9872.node_checks (by decide +kernel)
theorem marginK_9872 : BoxMarginAt BoxTrial.VBox9872.target (floorOfK 4000 9872 BoxTrial.VBox9872.target) :=
  boxMarginAt_mono marginAt_9872 (by decide +kernel)
open private BoxTrial.VBox9876.whole_ok BoxTrial.VBox9876.node_checks BoxTrial.VBox9876.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9876
/-- archive line 9876: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9876 : BoxMarginAt BoxTrial.VBox9876.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9876.whole_ok BoxTrial.VBox9876.node_checks (by decide +kernel)
theorem marginK_9876 : BoxMarginAt BoxTrial.VBox9876.target (floorOfK 4000 9876 BoxTrial.VBox9876.target) :=
  boxMarginAt_mono marginAt_9876 (by decide +kernel)
open private BoxTrial.VBox9877.whole_ok BoxTrial.VBox9877.node_checks BoxTrial.VBox9877.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9877
/-- archive line 9877: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9877 : BoxMarginAt BoxTrial.VBox9877.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9877.whole_ok BoxTrial.VBox9877.node_checks (by decide +kernel)
theorem marginK_9877 : BoxMarginAt BoxTrial.VBox9877.target (floorOfK 4000 9877 BoxTrial.VBox9877.target) :=
  boxMarginAt_mono marginAt_9877 (by decide +kernel)
open private BoxTrial.VBox9879.whole_ok BoxTrial.VBox9879.node_checks BoxTrial.VBox9879.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9879
/-- archive line 9879: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9879 : BoxMarginAt BoxTrial.VBox9879.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9879.whole_ok BoxTrial.VBox9879.node_checks (by decide +kernel)
theorem marginK_9879 : BoxMarginAt BoxTrial.VBox9879.target (floorOfK 4000 9879 BoxTrial.VBox9879.target) :=
  boxMarginAt_mono marginAt_9879 (by decide +kernel)
open private BoxTrial.VBox9880.whole_ok BoxTrial.VBox9880.node_checks BoxTrial.VBox9880.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9880
/-- archive line 9880: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9880 : BoxMarginAt BoxTrial.VBox9880.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9880.whole_ok BoxTrial.VBox9880.node_checks (by decide +kernel)
theorem marginK_9880 : BoxMarginAt BoxTrial.VBox9880.target (floorOfK 4000 9880 BoxTrial.VBox9880.target) :=
  boxMarginAt_mono marginAt_9880 (by decide +kernel)
open private BoxTrial.VBox9883.whole_ok BoxTrial.VBox9883.node_checks BoxTrial.VBox9883.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9883
/-- archive line 9883: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9883 : BoxMarginAt BoxTrial.VBox9883.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9883.whole_ok BoxTrial.VBox9883.node_checks (by decide +kernel)
theorem marginK_9883 : BoxMarginAt BoxTrial.VBox9883.target (floorOfK 4000 9883 BoxTrial.VBox9883.target) :=
  boxMarginAt_mono marginAt_9883 (by decide +kernel)
open private BoxTrial.VBox9884.whole_ok BoxTrial.VBox9884.node_checks BoxTrial.VBox9884.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9884
/-- archive line 9884: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9884 : BoxMarginAt BoxTrial.VBox9884.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9884.whole_ok BoxTrial.VBox9884.node_checks (by decide +kernel)
theorem marginK_9884 : BoxMarginAt BoxTrial.VBox9884.target (floorOfK 4000 9884 BoxTrial.VBox9884.target) :=
  boxMarginAt_mono marginAt_9884 (by decide +kernel)
open private BoxTrial.VBox9886.whole_ok BoxTrial.VBox9886.node_checks BoxTrial.VBox9886.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9886
/-- archive line 9886: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9886 : BoxMarginAt BoxTrial.VBox9886.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9886.whole_ok BoxTrial.VBox9886.node_checks (by decide +kernel)
theorem marginK_9886 : BoxMarginAt BoxTrial.VBox9886.target (floorOfK 4000 9886 BoxTrial.VBox9886.target) :=
  boxMarginAt_mono marginAt_9886 (by decide +kernel)
open private BoxTrial.VBox9887.whole_ok BoxTrial.VBox9887.node_checks BoxTrial.VBox9887.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9887
/-- archive line 9887: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9887 : BoxMarginAt BoxTrial.VBox9887.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox9887.whole_ok BoxTrial.VBox9887.node_checks (by decide +kernel)
theorem marginK_9887 : BoxMarginAt BoxTrial.VBox9887.target (floorOfK 4000 9887 BoxTrial.VBox9887.target) :=
  boxMarginAt_mono marginAt_9887 (by decide +kernel)
open private BoxTrial.VBox9892.whole_ok BoxTrial.VBox9892.node_checks BoxTrial.VBox9892.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9892
/-- archive line 9892: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9892 : BoxMarginAt BoxTrial.VBox9892.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9892.whole_ok BoxTrial.VBox9892.node_checks (by decide +kernel)
theorem marginK_9892 : BoxMarginAt BoxTrial.VBox9892.target (floorOfK 4000 9892 BoxTrial.VBox9892.target) :=
  boxMarginAt_mono marginAt_9892 (by decide +kernel)
open private BoxTrial.VBox9893.whole_ok BoxTrial.VBox9893.node_checks BoxTrial.VBox9893.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9893
/-- archive line 9893: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9893 : BoxMarginAt BoxTrial.VBox9893.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9893.whole_ok BoxTrial.VBox9893.node_checks (by decide +kernel)
theorem marginK_9893 : BoxMarginAt BoxTrial.VBox9893.target (floorOfK 4000 9893 BoxTrial.VBox9893.target) :=
  boxMarginAt_mono marginAt_9893 (by decide +kernel)
open private BoxTrial.VBox9895.whole_ok BoxTrial.VBox9895.node_checks BoxTrial.VBox9895.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9895
/-- archive line 9895: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9895 : BoxMarginAt BoxTrial.VBox9895.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9895.whole_ok BoxTrial.VBox9895.node_checks (by decide +kernel)
theorem marginK_9895 : BoxMarginAt BoxTrial.VBox9895.target (floorOfK 4000 9895 BoxTrial.VBox9895.target) :=
  boxMarginAt_mono marginAt_9895 (by decide +kernel)
open private BoxTrial.VBox9896.whole_ok BoxTrial.VBox9896.node_checks BoxTrial.VBox9896.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9896
/-- archive line 9896: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9896 : BoxMarginAt BoxTrial.VBox9896.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox9896.whole_ok BoxTrial.VBox9896.node_checks (by decide +kernel)
theorem marginK_9896 : BoxMarginAt BoxTrial.VBox9896.target (floorOfK 4000 9896 BoxTrial.VBox9896.target) :=
  boxMarginAt_mono marginAt_9896 (by decide +kernel)
open private BoxTrial.VBox9900.whole_ok BoxTrial.VBox9900.node_checks BoxTrial.VBox9900.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9900
/-- archive line 9900: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9900 : BoxMarginAt BoxTrial.VBox9900.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9900.whole_ok BoxTrial.VBox9900.node_checks (by decide +kernel)
theorem marginK_9900 : BoxMarginAt BoxTrial.VBox9900.target (floorOfK 4000 9900 BoxTrial.VBox9900.target) :=
  boxMarginAt_mono marginAt_9900 (by decide +kernel)
end BoxTrial.VAt_c071
