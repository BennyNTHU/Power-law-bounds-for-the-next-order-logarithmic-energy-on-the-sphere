import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4774
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4776
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4777
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4781
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4787
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4795
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4800
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4811
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4812
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4815
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4816
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4819
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4820
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4822
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4823
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4826
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4827
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4831
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4832
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4834
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4835
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4838
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4839
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4841
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4842
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4847
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4848
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4851
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4854
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4859
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4862
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4868
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4869
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4878
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4881
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4882
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4885
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4888
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4897
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4898
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4900
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4902
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4913
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4914
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4916
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4917
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4921
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4922
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4924
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4925
namespace BoxTrial.VAt_c034
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox4774.whole_ok BoxTrial.VBox4774.node_checks BoxTrial.VBox4774.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4774
/-- archive line 4774: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4774 : BoxMarginAt BoxTrial.VBox4774.target (1/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4774.whole_ok BoxTrial.VBox4774.node_checks (by decide +kernel)
theorem marginK_4774 : BoxMarginAt BoxTrial.VBox4774.target (floorOfK 4000 4774 BoxTrial.VBox4774.target) :=
  boxMarginAt_mono marginAt_4774 (by decide +kernel)
open private BoxTrial.VBox4776.whole_ok BoxTrial.VBox4776.node_checks BoxTrial.VBox4776.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4776
/-- archive line 4776: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4776 : BoxMarginAt BoxTrial.VBox4776.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4776.whole_ok BoxTrial.VBox4776.node_checks (by decide +kernel)
theorem marginK_4776 : BoxMarginAt BoxTrial.VBox4776.target (floorOfK 4000 4776 BoxTrial.VBox4776.target) :=
  boxMarginAt_mono marginAt_4776 (by decide +kernel)
open private BoxTrial.VBox4777.whole_ok BoxTrial.VBox4777.node_checks BoxTrial.VBox4777.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4777
/-- archive line 4777: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4777 : BoxMarginAt BoxTrial.VBox4777.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4777.whole_ok BoxTrial.VBox4777.node_checks (by decide +kernel)
theorem marginK_4777 : BoxMarginAt BoxTrial.VBox4777.target (floorOfK 4000 4777 BoxTrial.VBox4777.target) :=
  boxMarginAt_mono marginAt_4777 (by decide +kernel)
open private BoxTrial.VBox4781.whole_ok BoxTrial.VBox4781.node_checks BoxTrial.VBox4781.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4781
/-- archive line 4781: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4781 : BoxMarginAt BoxTrial.VBox4781.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4781.whole_ok BoxTrial.VBox4781.node_checks (by decide +kernel)
theorem marginK_4781 : BoxMarginAt BoxTrial.VBox4781.target (floorOfK 4000 4781 BoxTrial.VBox4781.target) :=
  boxMarginAt_mono marginAt_4781 (by decide +kernel)
open private BoxTrial.VBox4787.whole_ok BoxTrial.VBox4787.node_checks BoxTrial.VBox4787.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4787
/-- archive line 4787: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4787 : BoxMarginAt BoxTrial.VBox4787.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4787.whole_ok BoxTrial.VBox4787.node_checks (by decide +kernel)
theorem marginK_4787 : BoxMarginAt BoxTrial.VBox4787.target (floorOfK 4000 4787 BoxTrial.VBox4787.target) :=
  boxMarginAt_mono marginAt_4787 (by decide +kernel)
open private BoxTrial.VBox4795.whole_ok BoxTrial.VBox4795.node_checks BoxTrial.VBox4795.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4795
/-- archive line 4795: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4795 : BoxMarginAt BoxTrial.VBox4795.target (3/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4795.whole_ok BoxTrial.VBox4795.node_checks (by decide +kernel)
theorem marginK_4795 : BoxMarginAt BoxTrial.VBox4795.target (floorOfK 4000 4795 BoxTrial.VBox4795.target) :=
  boxMarginAt_mono marginAt_4795 (by decide +kernel)
open private BoxTrial.VBox4800.whole_ok BoxTrial.VBox4800.node_checks BoxTrial.VBox4800.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4800
/-- archive line 4800: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4800 : BoxMarginAt BoxTrial.VBox4800.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4800.whole_ok BoxTrial.VBox4800.node_checks (by decide +kernel)
theorem marginK_4800 : BoxMarginAt BoxTrial.VBox4800.target (floorOfK 4000 4800 BoxTrial.VBox4800.target) :=
  boxMarginAt_mono marginAt_4800 (by decide +kernel)
open private BoxTrial.VBox4811.whole_ok BoxTrial.VBox4811.node_checks BoxTrial.VBox4811.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4811
/-- archive line 4811: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4811 : BoxMarginAt BoxTrial.VBox4811.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4811.whole_ok BoxTrial.VBox4811.node_checks (by decide +kernel)
theorem marginK_4811 : BoxMarginAt BoxTrial.VBox4811.target (floorOfK 4000 4811 BoxTrial.VBox4811.target) :=
  boxMarginAt_mono marginAt_4811 (by decide +kernel)
open private BoxTrial.VBox4812.whole_ok BoxTrial.VBox4812.node_checks BoxTrial.VBox4812.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4812
/-- archive line 4812: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4812 : BoxMarginAt BoxTrial.VBox4812.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4812.whole_ok BoxTrial.VBox4812.node_checks (by decide +kernel)
theorem marginK_4812 : BoxMarginAt BoxTrial.VBox4812.target (floorOfK 4000 4812 BoxTrial.VBox4812.target) :=
  boxMarginAt_mono marginAt_4812 (by decide +kernel)
open private BoxTrial.VBox4815.whole_ok BoxTrial.VBox4815.node_checks BoxTrial.VBox4815.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4815
/-- archive line 4815: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4815 : BoxMarginAt BoxTrial.VBox4815.target (47/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4815.whole_ok BoxTrial.VBox4815.node_checks (by decide +kernel)
theorem marginK_4815 : BoxMarginAt BoxTrial.VBox4815.target (floorOfK 4000 4815 BoxTrial.VBox4815.target) :=
  boxMarginAt_mono marginAt_4815 (by decide +kernel)
open private BoxTrial.VBox4816.whole_ok BoxTrial.VBox4816.node_checks BoxTrial.VBox4816.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4816
/-- archive line 4816: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4816 : BoxMarginAt BoxTrial.VBox4816.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4816.whole_ok BoxTrial.VBox4816.node_checks (by decide +kernel)
theorem marginK_4816 : BoxMarginAt BoxTrial.VBox4816.target (floorOfK 4000 4816 BoxTrial.VBox4816.target) :=
  boxMarginAt_mono marginAt_4816 (by decide +kernel)
open private BoxTrial.VBox4819.whole_ok BoxTrial.VBox4819.node_checks BoxTrial.VBox4819.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4819
/-- archive line 4819: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4819 : BoxMarginAt BoxTrial.VBox4819.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4819.whole_ok BoxTrial.VBox4819.node_checks (by decide +kernel)
theorem marginK_4819 : BoxMarginAt BoxTrial.VBox4819.target (floorOfK 4000 4819 BoxTrial.VBox4819.target) :=
  boxMarginAt_mono marginAt_4819 (by decide +kernel)
open private BoxTrial.VBox4820.whole_ok BoxTrial.VBox4820.node_checks BoxTrial.VBox4820.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4820
/-- archive line 4820: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4820 : BoxMarginAt BoxTrial.VBox4820.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4820.whole_ok BoxTrial.VBox4820.node_checks (by decide +kernel)
theorem marginK_4820 : BoxMarginAt BoxTrial.VBox4820.target (floorOfK 4000 4820 BoxTrial.VBox4820.target) :=
  boxMarginAt_mono marginAt_4820 (by decide +kernel)
open private BoxTrial.VBox4822.whole_ok BoxTrial.VBox4822.node_checks BoxTrial.VBox4822.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4822
/-- archive line 4822: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4822 : BoxMarginAt BoxTrial.VBox4822.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4822.whole_ok BoxTrial.VBox4822.node_checks (by decide +kernel)
theorem marginK_4822 : BoxMarginAt BoxTrial.VBox4822.target (floorOfK 4000 4822 BoxTrial.VBox4822.target) :=
  boxMarginAt_mono marginAt_4822 (by decide +kernel)
open private BoxTrial.VBox4823.whole_ok BoxTrial.VBox4823.node_checks BoxTrial.VBox4823.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4823
/-- archive line 4823: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4823 : BoxMarginAt BoxTrial.VBox4823.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4823.whole_ok BoxTrial.VBox4823.node_checks (by decide +kernel)
theorem marginK_4823 : BoxMarginAt BoxTrial.VBox4823.target (floorOfK 4000 4823 BoxTrial.VBox4823.target) :=
  boxMarginAt_mono marginAt_4823 (by decide +kernel)
open private BoxTrial.VBox4826.whole_ok BoxTrial.VBox4826.node_checks BoxTrial.VBox4826.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4826
/-- archive line 4826: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4826 : BoxMarginAt BoxTrial.VBox4826.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4826.whole_ok BoxTrial.VBox4826.node_checks (by decide +kernel)
theorem marginK_4826 : BoxMarginAt BoxTrial.VBox4826.target (floorOfK 4000 4826 BoxTrial.VBox4826.target) :=
  boxMarginAt_mono marginAt_4826 (by decide +kernel)
open private BoxTrial.VBox4827.whole_ok BoxTrial.VBox4827.node_checks BoxTrial.VBox4827.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4827
/-- archive line 4827: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4827 : BoxMarginAt BoxTrial.VBox4827.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4827.whole_ok BoxTrial.VBox4827.node_checks (by decide +kernel)
theorem marginK_4827 : BoxMarginAt BoxTrial.VBox4827.target (floorOfK 4000 4827 BoxTrial.VBox4827.target) :=
  boxMarginAt_mono marginAt_4827 (by decide +kernel)
open private BoxTrial.VBox4831.whole_ok BoxTrial.VBox4831.node_checks BoxTrial.VBox4831.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4831
/-- archive line 4831: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4831 : BoxMarginAt BoxTrial.VBox4831.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4831.whole_ok BoxTrial.VBox4831.node_checks (by decide +kernel)
theorem marginK_4831 : BoxMarginAt BoxTrial.VBox4831.target (floorOfK 4000 4831 BoxTrial.VBox4831.target) :=
  boxMarginAt_mono marginAt_4831 (by decide +kernel)
open private BoxTrial.VBox4832.whole_ok BoxTrial.VBox4832.node_checks BoxTrial.VBox4832.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4832
/-- archive line 4832: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4832 : BoxMarginAt BoxTrial.VBox4832.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4832.whole_ok BoxTrial.VBox4832.node_checks (by decide +kernel)
theorem marginK_4832 : BoxMarginAt BoxTrial.VBox4832.target (floorOfK 4000 4832 BoxTrial.VBox4832.target) :=
  boxMarginAt_mono marginAt_4832 (by decide +kernel)
open private BoxTrial.VBox4834.whole_ok BoxTrial.VBox4834.node_checks BoxTrial.VBox4834.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4834
/-- archive line 4834: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4834 : BoxMarginAt BoxTrial.VBox4834.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4834.whole_ok BoxTrial.VBox4834.node_checks (by decide +kernel)
theorem marginK_4834 : BoxMarginAt BoxTrial.VBox4834.target (floorOfK 4000 4834 BoxTrial.VBox4834.target) :=
  boxMarginAt_mono marginAt_4834 (by decide +kernel)
open private BoxTrial.VBox4835.whole_ok BoxTrial.VBox4835.node_checks BoxTrial.VBox4835.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4835
/-- archive line 4835: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4835 : BoxMarginAt BoxTrial.VBox4835.target (23/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4835.whole_ok BoxTrial.VBox4835.node_checks (by decide +kernel)
theorem marginK_4835 : BoxMarginAt BoxTrial.VBox4835.target (floorOfK 4000 4835 BoxTrial.VBox4835.target) :=
  boxMarginAt_mono marginAt_4835 (by decide +kernel)
open private BoxTrial.VBox4838.whole_ok BoxTrial.VBox4838.node_checks BoxTrial.VBox4838.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4838
/-- archive line 4838: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4838 : BoxMarginAt BoxTrial.VBox4838.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4838.whole_ok BoxTrial.VBox4838.node_checks (by decide +kernel)
theorem marginK_4838 : BoxMarginAt BoxTrial.VBox4838.target (floorOfK 4000 4838 BoxTrial.VBox4838.target) :=
  boxMarginAt_mono marginAt_4838 (by decide +kernel)
open private BoxTrial.VBox4839.whole_ok BoxTrial.VBox4839.node_checks BoxTrial.VBox4839.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4839
/-- archive line 4839: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4839 : BoxMarginAt BoxTrial.VBox4839.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4839.whole_ok BoxTrial.VBox4839.node_checks (by decide +kernel)
theorem marginK_4839 : BoxMarginAt BoxTrial.VBox4839.target (floorOfK 4000 4839 BoxTrial.VBox4839.target) :=
  boxMarginAt_mono marginAt_4839 (by decide +kernel)
open private BoxTrial.VBox4841.whole_ok BoxTrial.VBox4841.node_checks BoxTrial.VBox4841.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4841
/-- archive line 4841: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4841 : BoxMarginAt BoxTrial.VBox4841.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4841.whole_ok BoxTrial.VBox4841.node_checks (by decide +kernel)
theorem marginK_4841 : BoxMarginAt BoxTrial.VBox4841.target (floorOfK 4000 4841 BoxTrial.VBox4841.target) :=
  boxMarginAt_mono marginAt_4841 (by decide +kernel)
open private BoxTrial.VBox4842.whole_ok BoxTrial.VBox4842.node_checks BoxTrial.VBox4842.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4842
/-- archive line 4842: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4842 : BoxMarginAt BoxTrial.VBox4842.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4842.whole_ok BoxTrial.VBox4842.node_checks (by decide +kernel)
theorem marginK_4842 : BoxMarginAt BoxTrial.VBox4842.target (floorOfK 4000 4842 BoxTrial.VBox4842.target) :=
  boxMarginAt_mono marginAt_4842 (by decide +kernel)
open private BoxTrial.VBox4847.whole_ok BoxTrial.VBox4847.node_checks BoxTrial.VBox4847.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4847
/-- archive line 4847: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4847 : BoxMarginAt BoxTrial.VBox4847.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4847.whole_ok BoxTrial.VBox4847.node_checks (by decide +kernel)
theorem marginK_4847 : BoxMarginAt BoxTrial.VBox4847.target (floorOfK 4000 4847 BoxTrial.VBox4847.target) :=
  boxMarginAt_mono marginAt_4847 (by decide +kernel)
open private BoxTrial.VBox4848.whole_ok BoxTrial.VBox4848.node_checks BoxTrial.VBox4848.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4848
/-- archive line 4848: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4848 : BoxMarginAt BoxTrial.VBox4848.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4848.whole_ok BoxTrial.VBox4848.node_checks (by decide +kernel)
theorem marginK_4848 : BoxMarginAt BoxTrial.VBox4848.target (floorOfK 4000 4848 BoxTrial.VBox4848.target) :=
  boxMarginAt_mono marginAt_4848 (by decide +kernel)
open private BoxTrial.VBox4851.whole_ok BoxTrial.VBox4851.node_checks BoxTrial.VBox4851.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4851
/-- archive line 4851: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4851 : BoxMarginAt BoxTrial.VBox4851.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4851.whole_ok BoxTrial.VBox4851.node_checks (by decide +kernel)
theorem marginK_4851 : BoxMarginAt BoxTrial.VBox4851.target (floorOfK 4000 4851 BoxTrial.VBox4851.target) :=
  boxMarginAt_mono marginAt_4851 (by decide +kernel)
open private BoxTrial.VBox4854.whole_ok BoxTrial.VBox4854.node_checks BoxTrial.VBox4854.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4854
/-- archive line 4854: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4854 : BoxMarginAt BoxTrial.VBox4854.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4854.whole_ok BoxTrial.VBox4854.node_checks (by decide +kernel)
theorem marginK_4854 : BoxMarginAt BoxTrial.VBox4854.target (floorOfK 4000 4854 BoxTrial.VBox4854.target) :=
  boxMarginAt_mono marginAt_4854 (by decide +kernel)
open private BoxTrial.VBox4859.whole_ok BoxTrial.VBox4859.node_checks BoxTrial.VBox4859.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4859
/-- archive line 4859: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4859 : BoxMarginAt BoxTrial.VBox4859.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4859.whole_ok BoxTrial.VBox4859.node_checks (by decide +kernel)
theorem marginK_4859 : BoxMarginAt BoxTrial.VBox4859.target (floorOfK 4000 4859 BoxTrial.VBox4859.target) :=
  boxMarginAt_mono marginAt_4859 (by decide +kernel)
open private BoxTrial.VBox4862.whole_ok BoxTrial.VBox4862.node_checks BoxTrial.VBox4862.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4862
/-- archive line 4862: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4862 : BoxMarginAt BoxTrial.VBox4862.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4862.whole_ok BoxTrial.VBox4862.node_checks (by decide +kernel)
theorem marginK_4862 : BoxMarginAt BoxTrial.VBox4862.target (floorOfK 4000 4862 BoxTrial.VBox4862.target) :=
  boxMarginAt_mono marginAt_4862 (by decide +kernel)
open private BoxTrial.VBox4868.whole_ok BoxTrial.VBox4868.node_checks BoxTrial.VBox4868.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4868
/-- archive line 4868: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4868 : BoxMarginAt BoxTrial.VBox4868.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4868.whole_ok BoxTrial.VBox4868.node_checks (by decide +kernel)
theorem marginK_4868 : BoxMarginAt BoxTrial.VBox4868.target (floorOfK 4000 4868 BoxTrial.VBox4868.target) :=
  boxMarginAt_mono marginAt_4868 (by decide +kernel)
open private BoxTrial.VBox4869.whole_ok BoxTrial.VBox4869.node_checks BoxTrial.VBox4869.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4869
/-- archive line 4869: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4869 : BoxMarginAt BoxTrial.VBox4869.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4869.whole_ok BoxTrial.VBox4869.node_checks (by decide +kernel)
theorem marginK_4869 : BoxMarginAt BoxTrial.VBox4869.target (floorOfK 4000 4869 BoxTrial.VBox4869.target) :=
  boxMarginAt_mono marginAt_4869 (by decide +kernel)
open private BoxTrial.VBox4878.whole_ok BoxTrial.VBox4878.node_checks BoxTrial.VBox4878.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4878
/-- archive line 4878: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4878 : BoxMarginAt BoxTrial.VBox4878.target (3/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox4878.whole_ok BoxTrial.VBox4878.node_checks (by decide +kernel)
theorem marginK_4878 : BoxMarginAt BoxTrial.VBox4878.target (floorOfK 4000 4878 BoxTrial.VBox4878.target) :=
  boxMarginAt_mono marginAt_4878 (by decide +kernel)
open private BoxTrial.VBox4881.whole_ok BoxTrial.VBox4881.node_checks BoxTrial.VBox4881.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4881
/-- archive line 4881: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4881 : BoxMarginAt BoxTrial.VBox4881.target (43/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4881.whole_ok BoxTrial.VBox4881.node_checks (by decide +kernel)
theorem marginK_4881 : BoxMarginAt BoxTrial.VBox4881.target (floorOfK 4000 4881 BoxTrial.VBox4881.target) :=
  boxMarginAt_mono marginAt_4881 (by decide +kernel)
open private BoxTrial.VBox4882.whole_ok BoxTrial.VBox4882.node_checks BoxTrial.VBox4882.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4882
/-- archive line 4882: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4882 : BoxMarginAt BoxTrial.VBox4882.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4882.whole_ok BoxTrial.VBox4882.node_checks (by decide +kernel)
theorem marginK_4882 : BoxMarginAt BoxTrial.VBox4882.target (floorOfK 4000 4882 BoxTrial.VBox4882.target) :=
  boxMarginAt_mono marginAt_4882 (by decide +kernel)
open private BoxTrial.VBox4885.whole_ok BoxTrial.VBox4885.node_checks BoxTrial.VBox4885.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4885
/-- archive line 4885: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4885 : BoxMarginAt BoxTrial.VBox4885.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4885.whole_ok BoxTrial.VBox4885.node_checks (by decide +kernel)
theorem marginK_4885 : BoxMarginAt BoxTrial.VBox4885.target (floorOfK 4000 4885 BoxTrial.VBox4885.target) :=
  boxMarginAt_mono marginAt_4885 (by decide +kernel)
open private BoxTrial.VBox4888.whole_ok BoxTrial.VBox4888.node_checks BoxTrial.VBox4888.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4888
/-- archive line 4888: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4888 : BoxMarginAt BoxTrial.VBox4888.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4888.whole_ok BoxTrial.VBox4888.node_checks (by decide +kernel)
theorem marginK_4888 : BoxMarginAt BoxTrial.VBox4888.target (floorOfK 4000 4888 BoxTrial.VBox4888.target) :=
  boxMarginAt_mono marginAt_4888 (by decide +kernel)
open private BoxTrial.VBox4897.whole_ok BoxTrial.VBox4897.node_checks BoxTrial.VBox4897.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4897
/-- archive line 4897: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4897 : BoxMarginAt BoxTrial.VBox4897.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4897.whole_ok BoxTrial.VBox4897.node_checks (by decide +kernel)
theorem marginK_4897 : BoxMarginAt BoxTrial.VBox4897.target (floorOfK 4000 4897 BoxTrial.VBox4897.target) :=
  boxMarginAt_mono marginAt_4897 (by decide +kernel)
open private BoxTrial.VBox4898.whole_ok BoxTrial.VBox4898.node_checks BoxTrial.VBox4898.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4898
/-- archive line 4898: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4898 : BoxMarginAt BoxTrial.VBox4898.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4898.whole_ok BoxTrial.VBox4898.node_checks (by decide +kernel)
theorem marginK_4898 : BoxMarginAt BoxTrial.VBox4898.target (floorOfK 4000 4898 BoxTrial.VBox4898.target) :=
  boxMarginAt_mono marginAt_4898 (by decide +kernel)
open private BoxTrial.VBox4900.whole_ok BoxTrial.VBox4900.node_checks BoxTrial.VBox4900.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4900
/-- archive line 4900: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4900 : BoxMarginAt BoxTrial.VBox4900.target (33/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4900.whole_ok BoxTrial.VBox4900.node_checks (by decide +kernel)
theorem marginK_4900 : BoxMarginAt BoxTrial.VBox4900.target (floorOfK 4000 4900 BoxTrial.VBox4900.target) :=
  boxMarginAt_mono marginAt_4900 (by decide +kernel)
open private BoxTrial.VBox4902.whole_ok BoxTrial.VBox4902.node_checks BoxTrial.VBox4902.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4902
/-- archive line 4902: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4902 : BoxMarginAt BoxTrial.VBox4902.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4902.whole_ok BoxTrial.VBox4902.node_checks (by decide +kernel)
theorem marginK_4902 : BoxMarginAt BoxTrial.VBox4902.target (floorOfK 4000 4902 BoxTrial.VBox4902.target) :=
  boxMarginAt_mono marginAt_4902 (by decide +kernel)
open private BoxTrial.VBox4913.whole_ok BoxTrial.VBox4913.node_checks BoxTrial.VBox4913.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4913
/-- archive line 4913: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4913 : BoxMarginAt BoxTrial.VBox4913.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4913.whole_ok BoxTrial.VBox4913.node_checks (by decide +kernel)
theorem marginK_4913 : BoxMarginAt BoxTrial.VBox4913.target (floorOfK 4000 4913 BoxTrial.VBox4913.target) :=
  boxMarginAt_mono marginAt_4913 (by decide +kernel)
open private BoxTrial.VBox4914.whole_ok BoxTrial.VBox4914.node_checks BoxTrial.VBox4914.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4914
/-- archive line 4914: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4914 : BoxMarginAt BoxTrial.VBox4914.target (3/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox4914.whole_ok BoxTrial.VBox4914.node_checks (by decide +kernel)
theorem marginK_4914 : BoxMarginAt BoxTrial.VBox4914.target (floorOfK 4000 4914 BoxTrial.VBox4914.target) :=
  boxMarginAt_mono marginAt_4914 (by decide +kernel)
open private BoxTrial.VBox4916.whole_ok BoxTrial.VBox4916.node_checks BoxTrial.VBox4916.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4916
/-- archive line 4916: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4916 : BoxMarginAt BoxTrial.VBox4916.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4916.whole_ok BoxTrial.VBox4916.node_checks (by decide +kernel)
theorem marginK_4916 : BoxMarginAt BoxTrial.VBox4916.target (floorOfK 4000 4916 BoxTrial.VBox4916.target) :=
  boxMarginAt_mono marginAt_4916 (by decide +kernel)
open private BoxTrial.VBox4917.whole_ok BoxTrial.VBox4917.node_checks BoxTrial.VBox4917.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4917
/-- archive line 4917: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4917 : BoxMarginAt BoxTrial.VBox4917.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4917.whole_ok BoxTrial.VBox4917.node_checks (by decide +kernel)
theorem marginK_4917 : BoxMarginAt BoxTrial.VBox4917.target (floorOfK 4000 4917 BoxTrial.VBox4917.target) :=
  boxMarginAt_mono marginAt_4917 (by decide +kernel)
open private BoxTrial.VBox4921.whole_ok BoxTrial.VBox4921.node_checks BoxTrial.VBox4921.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4921
/-- archive line 4921: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4921 : BoxMarginAt BoxTrial.VBox4921.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4921.whole_ok BoxTrial.VBox4921.node_checks (by decide +kernel)
theorem marginK_4921 : BoxMarginAt BoxTrial.VBox4921.target (floorOfK 4000 4921 BoxTrial.VBox4921.target) :=
  boxMarginAt_mono marginAt_4921 (by decide +kernel)
open private BoxTrial.VBox4922.whole_ok BoxTrial.VBox4922.node_checks BoxTrial.VBox4922.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4922
/-- archive line 4922: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4922 : BoxMarginAt BoxTrial.VBox4922.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4922.whole_ok BoxTrial.VBox4922.node_checks (by decide +kernel)
theorem marginK_4922 : BoxMarginAt BoxTrial.VBox4922.target (floorOfK 4000 4922 BoxTrial.VBox4922.target) :=
  boxMarginAt_mono marginAt_4922 (by decide +kernel)
open private BoxTrial.VBox4924.whole_ok BoxTrial.VBox4924.node_checks BoxTrial.VBox4924.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4924
/-- archive line 4924: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4924 : BoxMarginAt BoxTrial.VBox4924.target (19/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4924.whole_ok BoxTrial.VBox4924.node_checks (by decide +kernel)
theorem marginK_4924 : BoxMarginAt BoxTrial.VBox4924.target (floorOfK 4000 4924 BoxTrial.VBox4924.target) :=
  boxMarginAt_mono marginAt_4924 (by decide +kernel)
open private BoxTrial.VBox4925.whole_ok BoxTrial.VBox4925.node_checks BoxTrial.VBox4925.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4925
/-- archive line 4925: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4925 : BoxMarginAt BoxTrial.VBox4925.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4925.whole_ok BoxTrial.VBox4925.node_checks (by decide +kernel)
theorem marginK_4925 : BoxMarginAt BoxTrial.VBox4925.target (floorOfK 4000 4925 BoxTrial.VBox4925.target) :=
  boxMarginAt_mono marginAt_4925 (by decide +kernel)
end BoxTrial.VAt_c034
