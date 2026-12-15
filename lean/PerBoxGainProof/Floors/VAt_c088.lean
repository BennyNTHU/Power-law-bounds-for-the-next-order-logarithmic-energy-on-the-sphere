import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12787
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12788
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12790
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12791
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12794
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12795
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12797
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12798
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12802
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12805
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12810
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12815
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12824
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12827
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12831
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12834
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12838
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12839
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12841
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12843
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12847
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12848
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12850
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12856
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12857
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12859
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12860
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12863
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12864
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12866
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12871
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12882
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12883
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12886
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12892
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12899
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12900
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12911
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12927
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12928
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12931
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12932
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12935
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12936
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12938
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12939
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12942
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12944
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12945
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12948
namespace BoxTrial.VAt_c088
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox12787.whole_ok BoxTrial.VBox12787.node_checks BoxTrial.VBox12787.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12787
/-- archive line 12787: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12787 : BoxMarginAt BoxTrial.VBox12787.target (3/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox12787.whole_ok BoxTrial.VBox12787.node_checks (by decide +kernel)
theorem marginK_12787 : BoxMarginAt BoxTrial.VBox12787.target (floorOfK 4000 12787 BoxTrial.VBox12787.target) :=
  boxMarginAt_mono marginAt_12787 (by decide +kernel)
open private BoxTrial.VBox12788.whole_ok BoxTrial.VBox12788.node_checks BoxTrial.VBox12788.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12788
/-- archive line 12788: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12788 : BoxMarginAt BoxTrial.VBox12788.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12788.whole_ok BoxTrial.VBox12788.node_checks (by decide +kernel)
theorem marginK_12788 : BoxMarginAt BoxTrial.VBox12788.target (floorOfK 4000 12788 BoxTrial.VBox12788.target) :=
  boxMarginAt_mono marginAt_12788 (by decide +kernel)
open private BoxTrial.VBox12790.whole_ok BoxTrial.VBox12790.node_checks BoxTrial.VBox12790.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12790
/-- archive line 12790: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12790 : BoxMarginAt BoxTrial.VBox12790.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12790.whole_ok BoxTrial.VBox12790.node_checks (by decide +kernel)
theorem marginK_12790 : BoxMarginAt BoxTrial.VBox12790.target (floorOfK 4000 12790 BoxTrial.VBox12790.target) :=
  boxMarginAt_mono marginAt_12790 (by decide +kernel)
open private BoxTrial.VBox12791.whole_ok BoxTrial.VBox12791.node_checks BoxTrial.VBox12791.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12791
/-- archive line 12791: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12791 : BoxMarginAt BoxTrial.VBox12791.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12791.whole_ok BoxTrial.VBox12791.node_checks (by decide +kernel)
theorem marginK_12791 : BoxMarginAt BoxTrial.VBox12791.target (floorOfK 4000 12791 BoxTrial.VBox12791.target) :=
  boxMarginAt_mono marginAt_12791 (by decide +kernel)
open private BoxTrial.VBox12794.whole_ok BoxTrial.VBox12794.node_checks BoxTrial.VBox12794.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12794
/-- archive line 12794: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12794 : BoxMarginAt BoxTrial.VBox12794.target (99/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12794.whole_ok BoxTrial.VBox12794.node_checks (by decide +kernel)
theorem marginK_12794 : BoxMarginAt BoxTrial.VBox12794.target (floorOfK 4000 12794 BoxTrial.VBox12794.target) :=
  boxMarginAt_mono marginAt_12794 (by decide +kernel)
open private BoxTrial.VBox12795.whole_ok BoxTrial.VBox12795.node_checks BoxTrial.VBox12795.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12795
/-- archive line 12795: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12795 : BoxMarginAt BoxTrial.VBox12795.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12795.whole_ok BoxTrial.VBox12795.node_checks (by decide +kernel)
theorem marginK_12795 : BoxMarginAt BoxTrial.VBox12795.target (floorOfK 4000 12795 BoxTrial.VBox12795.target) :=
  boxMarginAt_mono marginAt_12795 (by decide +kernel)
open private BoxTrial.VBox12797.whole_ok BoxTrial.VBox12797.node_checks BoxTrial.VBox12797.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12797
/-- archive line 12797: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12797 : BoxMarginAt BoxTrial.VBox12797.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12797.whole_ok BoxTrial.VBox12797.node_checks (by decide +kernel)
theorem marginK_12797 : BoxMarginAt BoxTrial.VBox12797.target (floorOfK 4000 12797 BoxTrial.VBox12797.target) :=
  boxMarginAt_mono marginAt_12797 (by decide +kernel)
open private BoxTrial.VBox12798.whole_ok BoxTrial.VBox12798.node_checks BoxTrial.VBox12798.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12798
/-- archive line 12798: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12798 : BoxMarginAt BoxTrial.VBox12798.target (93/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12798.whole_ok BoxTrial.VBox12798.node_checks (by decide +kernel)
theorem marginK_12798 : BoxMarginAt BoxTrial.VBox12798.target (floorOfK 4000 12798 BoxTrial.VBox12798.target) :=
  boxMarginAt_mono marginAt_12798 (by decide +kernel)
open private BoxTrial.VBox12802.whole_ok BoxTrial.VBox12802.node_checks BoxTrial.VBox12802.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12802
/-- archive line 12802: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12802 : BoxMarginAt BoxTrial.VBox12802.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12802.whole_ok BoxTrial.VBox12802.node_checks (by decide +kernel)
theorem marginK_12802 : BoxMarginAt BoxTrial.VBox12802.target (floorOfK 4000 12802 BoxTrial.VBox12802.target) :=
  boxMarginAt_mono marginAt_12802 (by decide +kernel)
open private BoxTrial.VBox12805.whole_ok BoxTrial.VBox12805.node_checks BoxTrial.VBox12805.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12805
/-- archive line 12805: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12805 : BoxMarginAt BoxTrial.VBox12805.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12805.whole_ok BoxTrial.VBox12805.node_checks (by decide +kernel)
theorem marginK_12805 : BoxMarginAt BoxTrial.VBox12805.target (floorOfK 4000 12805 BoxTrial.VBox12805.target) :=
  boxMarginAt_mono marginAt_12805 (by decide +kernel)
open private BoxTrial.VBox12810.whole_ok BoxTrial.VBox12810.node_checks BoxTrial.VBox12810.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12810
/-- archive line 12810: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12810 : BoxMarginAt BoxTrial.VBox12810.target (77/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12810.whole_ok BoxTrial.VBox12810.node_checks (by decide +kernel)
theorem marginK_12810 : BoxMarginAt BoxTrial.VBox12810.target (floorOfK 4000 12810 BoxTrial.VBox12810.target) :=
  boxMarginAt_mono marginAt_12810 (by decide +kernel)
open private BoxTrial.VBox12815.whole_ok BoxTrial.VBox12815.node_checks BoxTrial.VBox12815.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12815
/-- archive line 12815: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12815 : BoxMarginAt BoxTrial.VBox12815.target (3/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12815.whole_ok BoxTrial.VBox12815.node_checks (by decide +kernel)
theorem marginK_12815 : BoxMarginAt BoxTrial.VBox12815.target (floorOfK 4000 12815 BoxTrial.VBox12815.target) :=
  boxMarginAt_mono marginAt_12815 (by decide +kernel)
open private BoxTrial.VBox12824.whole_ok BoxTrial.VBox12824.node_checks BoxTrial.VBox12824.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12824
/-- archive line 12824: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12824 : BoxMarginAt BoxTrial.VBox12824.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12824.whole_ok BoxTrial.VBox12824.node_checks (by decide +kernel)
theorem marginK_12824 : BoxMarginAt BoxTrial.VBox12824.target (floorOfK 4000 12824 BoxTrial.VBox12824.target) :=
  boxMarginAt_mono marginAt_12824 (by decide +kernel)
open private BoxTrial.VBox12827.whole_ok BoxTrial.VBox12827.node_checks BoxTrial.VBox12827.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12827
/-- archive line 12827: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12827 : BoxMarginAt BoxTrial.VBox12827.target (43/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12827.whole_ok BoxTrial.VBox12827.node_checks (by decide +kernel)
theorem marginK_12827 : BoxMarginAt BoxTrial.VBox12827.target (floorOfK 4000 12827 BoxTrial.VBox12827.target) :=
  boxMarginAt_mono marginAt_12827 (by decide +kernel)
open private BoxTrial.VBox12831.whole_ok BoxTrial.VBox12831.node_checks BoxTrial.VBox12831.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12831
/-- archive line 12831: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12831 : BoxMarginAt BoxTrial.VBox12831.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12831.whole_ok BoxTrial.VBox12831.node_checks (by decide +kernel)
theorem marginK_12831 : BoxMarginAt BoxTrial.VBox12831.target (floorOfK 4000 12831 BoxTrial.VBox12831.target) :=
  boxMarginAt_mono marginAt_12831 (by decide +kernel)
open private BoxTrial.VBox12834.whole_ok BoxTrial.VBox12834.node_checks BoxTrial.VBox12834.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12834
/-- archive line 12834: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12834 : BoxMarginAt BoxTrial.VBox12834.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12834.whole_ok BoxTrial.VBox12834.node_checks (by decide +kernel)
theorem marginK_12834 : BoxMarginAt BoxTrial.VBox12834.target (floorOfK 4000 12834 BoxTrial.VBox12834.target) :=
  boxMarginAt_mono marginAt_12834 (by decide +kernel)
open private BoxTrial.VBox12838.whole_ok BoxTrial.VBox12838.node_checks BoxTrial.VBox12838.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12838
/-- archive line 12838: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12838 : BoxMarginAt BoxTrial.VBox12838.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12838.whole_ok BoxTrial.VBox12838.node_checks (by decide +kernel)
theorem marginK_12838 : BoxMarginAt BoxTrial.VBox12838.target (floorOfK 4000 12838 BoxTrial.VBox12838.target) :=
  boxMarginAt_mono marginAt_12838 (by decide +kernel)
open private BoxTrial.VBox12839.whole_ok BoxTrial.VBox12839.node_checks BoxTrial.VBox12839.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12839
/-- archive line 12839: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12839 : BoxMarginAt BoxTrial.VBox12839.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12839.whole_ok BoxTrial.VBox12839.node_checks (by decide +kernel)
theorem marginK_12839 : BoxMarginAt BoxTrial.VBox12839.target (floorOfK 4000 12839 BoxTrial.VBox12839.target) :=
  boxMarginAt_mono marginAt_12839 (by decide +kernel)
open private BoxTrial.VBox12841.whole_ok BoxTrial.VBox12841.node_checks BoxTrial.VBox12841.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12841
/-- archive line 12841: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12841 : BoxMarginAt BoxTrial.VBox12841.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12841.whole_ok BoxTrial.VBox12841.node_checks (by decide +kernel)
theorem marginK_12841 : BoxMarginAt BoxTrial.VBox12841.target (floorOfK 4000 12841 BoxTrial.VBox12841.target) :=
  boxMarginAt_mono marginAt_12841 (by decide +kernel)
open private BoxTrial.VBox12843.whole_ok BoxTrial.VBox12843.node_checks BoxTrial.VBox12843.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12843
/-- archive line 12843: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12843 : BoxMarginAt BoxTrial.VBox12843.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12843.whole_ok BoxTrial.VBox12843.node_checks (by decide +kernel)
theorem marginK_12843 : BoxMarginAt BoxTrial.VBox12843.target (floorOfK 4000 12843 BoxTrial.VBox12843.target) :=
  boxMarginAt_mono marginAt_12843 (by decide +kernel)
open private BoxTrial.VBox12847.whole_ok BoxTrial.VBox12847.node_checks BoxTrial.VBox12847.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12847
/-- archive line 12847: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12847 : BoxMarginAt BoxTrial.VBox12847.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12847.whole_ok BoxTrial.VBox12847.node_checks (by decide +kernel)
theorem marginK_12847 : BoxMarginAt BoxTrial.VBox12847.target (floorOfK 4000 12847 BoxTrial.VBox12847.target) :=
  boxMarginAt_mono marginAt_12847 (by decide +kernel)
open private BoxTrial.VBox12848.whole_ok BoxTrial.VBox12848.node_checks BoxTrial.VBox12848.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12848
/-- archive line 12848: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12848 : BoxMarginAt BoxTrial.VBox12848.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12848.whole_ok BoxTrial.VBox12848.node_checks (by decide +kernel)
theorem marginK_12848 : BoxMarginAt BoxTrial.VBox12848.target (floorOfK 4000 12848 BoxTrial.VBox12848.target) :=
  boxMarginAt_mono marginAt_12848 (by decide +kernel)
open private BoxTrial.VBox12850.whole_ok BoxTrial.VBox12850.node_checks BoxTrial.VBox12850.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12850
/-- archive line 12850: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12850 : BoxMarginAt BoxTrial.VBox12850.target (79/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12850.whole_ok BoxTrial.VBox12850.node_checks (by decide +kernel)
theorem marginK_12850 : BoxMarginAt BoxTrial.VBox12850.target (floorOfK 4000 12850 BoxTrial.VBox12850.target) :=
  boxMarginAt_mono marginAt_12850 (by decide +kernel)
open private BoxTrial.VBox12856.whole_ok BoxTrial.VBox12856.node_checks BoxTrial.VBox12856.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12856
/-- archive line 12856: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12856 : BoxMarginAt BoxTrial.VBox12856.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12856.whole_ok BoxTrial.VBox12856.node_checks (by decide +kernel)
theorem marginK_12856 : BoxMarginAt BoxTrial.VBox12856.target (floorOfK 4000 12856 BoxTrial.VBox12856.target) :=
  boxMarginAt_mono marginAt_12856 (by decide +kernel)
open private BoxTrial.VBox12857.whole_ok BoxTrial.VBox12857.node_checks BoxTrial.VBox12857.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12857
/-- archive line 12857: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12857 : BoxMarginAt BoxTrial.VBox12857.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12857.whole_ok BoxTrial.VBox12857.node_checks (by decide +kernel)
theorem marginK_12857 : BoxMarginAt BoxTrial.VBox12857.target (floorOfK 4000 12857 BoxTrial.VBox12857.target) :=
  boxMarginAt_mono marginAt_12857 (by decide +kernel)
open private BoxTrial.VBox12859.whole_ok BoxTrial.VBox12859.node_checks BoxTrial.VBox12859.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12859
/-- archive line 12859: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12859 : BoxMarginAt BoxTrial.VBox12859.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12859.whole_ok BoxTrial.VBox12859.node_checks (by decide +kernel)
theorem marginK_12859 : BoxMarginAt BoxTrial.VBox12859.target (floorOfK 4000 12859 BoxTrial.VBox12859.target) :=
  boxMarginAt_mono marginAt_12859 (by decide +kernel)
open private BoxTrial.VBox12860.whole_ok BoxTrial.VBox12860.node_checks BoxTrial.VBox12860.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12860
/-- archive line 12860: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12860 : BoxMarginAt BoxTrial.VBox12860.target (3/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox12860.whole_ok BoxTrial.VBox12860.node_checks (by decide +kernel)
theorem marginK_12860 : BoxMarginAt BoxTrial.VBox12860.target (floorOfK 4000 12860 BoxTrial.VBox12860.target) :=
  boxMarginAt_mono marginAt_12860 (by decide +kernel)
open private BoxTrial.VBox12863.whole_ok BoxTrial.VBox12863.node_checks BoxTrial.VBox12863.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12863
/-- archive line 12863: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12863 : BoxMarginAt BoxTrial.VBox12863.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12863.whole_ok BoxTrial.VBox12863.node_checks (by decide +kernel)
theorem marginK_12863 : BoxMarginAt BoxTrial.VBox12863.target (floorOfK 4000 12863 BoxTrial.VBox12863.target) :=
  boxMarginAt_mono marginAt_12863 (by decide +kernel)
open private BoxTrial.VBox12864.whole_ok BoxTrial.VBox12864.node_checks BoxTrial.VBox12864.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12864
/-- archive line 12864: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12864 : BoxMarginAt BoxTrial.VBox12864.target (19/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12864.whole_ok BoxTrial.VBox12864.node_checks (by decide +kernel)
theorem marginK_12864 : BoxMarginAt BoxTrial.VBox12864.target (floorOfK 4000 12864 BoxTrial.VBox12864.target) :=
  boxMarginAt_mono marginAt_12864 (by decide +kernel)
open private BoxTrial.VBox12866.whole_ok BoxTrial.VBox12866.node_checks BoxTrial.VBox12866.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12866
/-- archive line 12866: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12866 : BoxMarginAt BoxTrial.VBox12866.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12866.whole_ok BoxTrial.VBox12866.node_checks (by decide +kernel)
theorem marginK_12866 : BoxMarginAt BoxTrial.VBox12866.target (floorOfK 4000 12866 BoxTrial.VBox12866.target) :=
  boxMarginAt_mono marginAt_12866 (by decide +kernel)
open private BoxTrial.VBox12871.whole_ok BoxTrial.VBox12871.node_checks BoxTrial.VBox12871.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12871
/-- archive line 12871: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12871 : BoxMarginAt BoxTrial.VBox12871.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12871.whole_ok BoxTrial.VBox12871.node_checks (by decide +kernel)
theorem marginK_12871 : BoxMarginAt BoxTrial.VBox12871.target (floorOfK 4000 12871 BoxTrial.VBox12871.target) :=
  boxMarginAt_mono marginAt_12871 (by decide +kernel)
open private BoxTrial.VBox12882.whole_ok BoxTrial.VBox12882.node_checks BoxTrial.VBox12882.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12882
/-- archive line 12882: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12882 : BoxMarginAt BoxTrial.VBox12882.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12882.whole_ok BoxTrial.VBox12882.node_checks (by decide +kernel)
theorem marginK_12882 : BoxMarginAt BoxTrial.VBox12882.target (floorOfK 4000 12882 BoxTrial.VBox12882.target) :=
  boxMarginAt_mono marginAt_12882 (by decide +kernel)
open private BoxTrial.VBox12883.whole_ok BoxTrial.VBox12883.node_checks BoxTrial.VBox12883.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12883
/-- archive line 12883: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12883 : BoxMarginAt BoxTrial.VBox12883.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12883.whole_ok BoxTrial.VBox12883.node_checks (by decide +kernel)
theorem marginK_12883 : BoxMarginAt BoxTrial.VBox12883.target (floorOfK 4000 12883 BoxTrial.VBox12883.target) :=
  boxMarginAt_mono marginAt_12883 (by decide +kernel)
open private BoxTrial.VBox12886.whole_ok BoxTrial.VBox12886.node_checks BoxTrial.VBox12886.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12886
/-- archive line 12886: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12886 : BoxMarginAt BoxTrial.VBox12886.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12886.whole_ok BoxTrial.VBox12886.node_checks (by decide +kernel)
theorem marginK_12886 : BoxMarginAt BoxTrial.VBox12886.target (floorOfK 4000 12886 BoxTrial.VBox12886.target) :=
  boxMarginAt_mono marginAt_12886 (by decide +kernel)
open private BoxTrial.VBox12892.whole_ok BoxTrial.VBox12892.node_checks BoxTrial.VBox12892.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12892
/-- archive line 12892: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12892 : BoxMarginAt BoxTrial.VBox12892.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12892.whole_ok BoxTrial.VBox12892.node_checks (by decide +kernel)
theorem marginK_12892 : BoxMarginAt BoxTrial.VBox12892.target (floorOfK 4000 12892 BoxTrial.VBox12892.target) :=
  boxMarginAt_mono marginAt_12892 (by decide +kernel)
open private BoxTrial.VBox12899.whole_ok BoxTrial.VBox12899.node_checks BoxTrial.VBox12899.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12899
/-- archive line 12899: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12899 : BoxMarginAt BoxTrial.VBox12899.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12899.whole_ok BoxTrial.VBox12899.node_checks (by decide +kernel)
theorem marginK_12899 : BoxMarginAt BoxTrial.VBox12899.target (floorOfK 4000 12899 BoxTrial.VBox12899.target) :=
  boxMarginAt_mono marginAt_12899 (by decide +kernel)
open private BoxTrial.VBox12900.whole_ok BoxTrial.VBox12900.node_checks BoxTrial.VBox12900.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12900
/-- archive line 12900: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12900 : BoxMarginAt BoxTrial.VBox12900.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12900.whole_ok BoxTrial.VBox12900.node_checks (by decide +kernel)
theorem marginK_12900 : BoxMarginAt BoxTrial.VBox12900.target (floorOfK 4000 12900 BoxTrial.VBox12900.target) :=
  boxMarginAt_mono marginAt_12900 (by decide +kernel)
open private BoxTrial.VBox12911.whole_ok BoxTrial.VBox12911.node_checks BoxTrial.VBox12911.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12911
/-- archive line 12911: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12911 : BoxMarginAt BoxTrial.VBox12911.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12911.whole_ok BoxTrial.VBox12911.node_checks (by decide +kernel)
theorem marginK_12911 : BoxMarginAt BoxTrial.VBox12911.target (floorOfK 4000 12911 BoxTrial.VBox12911.target) :=
  boxMarginAt_mono marginAt_12911 (by decide +kernel)
open private BoxTrial.VBox12927.whole_ok BoxTrial.VBox12927.node_checks BoxTrial.VBox12927.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12927
/-- archive line 12927: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12927 : BoxMarginAt BoxTrial.VBox12927.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12927.whole_ok BoxTrial.VBox12927.node_checks (by decide +kernel)
theorem marginK_12927 : BoxMarginAt BoxTrial.VBox12927.target (floorOfK 4000 12927 BoxTrial.VBox12927.target) :=
  boxMarginAt_mono marginAt_12927 (by decide +kernel)
open private BoxTrial.VBox12928.whole_ok BoxTrial.VBox12928.node_checks BoxTrial.VBox12928.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12928
/-- archive line 12928: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12928 : BoxMarginAt BoxTrial.VBox12928.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12928.whole_ok BoxTrial.VBox12928.node_checks (by decide +kernel)
theorem marginK_12928 : BoxMarginAt BoxTrial.VBox12928.target (floorOfK 4000 12928 BoxTrial.VBox12928.target) :=
  boxMarginAt_mono marginAt_12928 (by decide +kernel)
open private BoxTrial.VBox12931.whole_ok BoxTrial.VBox12931.node_checks BoxTrial.VBox12931.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12931
/-- archive line 12931: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12931 : BoxMarginAt BoxTrial.VBox12931.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12931.whole_ok BoxTrial.VBox12931.node_checks (by decide +kernel)
theorem marginK_12931 : BoxMarginAt BoxTrial.VBox12931.target (floorOfK 4000 12931 BoxTrial.VBox12931.target) :=
  boxMarginAt_mono marginAt_12931 (by decide +kernel)
open private BoxTrial.VBox12932.whole_ok BoxTrial.VBox12932.node_checks BoxTrial.VBox12932.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12932
/-- archive line 12932: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12932 : BoxMarginAt BoxTrial.VBox12932.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12932.whole_ok BoxTrial.VBox12932.node_checks (by decide +kernel)
theorem marginK_12932 : BoxMarginAt BoxTrial.VBox12932.target (floorOfK 4000 12932 BoxTrial.VBox12932.target) :=
  boxMarginAt_mono marginAt_12932 (by decide +kernel)
open private BoxTrial.VBox12935.whole_ok BoxTrial.VBox12935.node_checks BoxTrial.VBox12935.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12935
/-- archive line 12935: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12935 : BoxMarginAt BoxTrial.VBox12935.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12935.whole_ok BoxTrial.VBox12935.node_checks (by decide +kernel)
theorem marginK_12935 : BoxMarginAt BoxTrial.VBox12935.target (floorOfK 4000 12935 BoxTrial.VBox12935.target) :=
  boxMarginAt_mono marginAt_12935 (by decide +kernel)
open private BoxTrial.VBox12936.whole_ok BoxTrial.VBox12936.node_checks BoxTrial.VBox12936.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12936
/-- archive line 12936: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12936 : BoxMarginAt BoxTrial.VBox12936.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12936.whole_ok BoxTrial.VBox12936.node_checks (by decide +kernel)
theorem marginK_12936 : BoxMarginAt BoxTrial.VBox12936.target (floorOfK 4000 12936 BoxTrial.VBox12936.target) :=
  boxMarginAt_mono marginAt_12936 (by decide +kernel)
open private BoxTrial.VBox12938.whole_ok BoxTrial.VBox12938.node_checks BoxTrial.VBox12938.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12938
/-- archive line 12938: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12938 : BoxMarginAt BoxTrial.VBox12938.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12938.whole_ok BoxTrial.VBox12938.node_checks (by decide +kernel)
theorem marginK_12938 : BoxMarginAt BoxTrial.VBox12938.target (floorOfK 4000 12938 BoxTrial.VBox12938.target) :=
  boxMarginAt_mono marginAt_12938 (by decide +kernel)
open private BoxTrial.VBox12939.whole_ok BoxTrial.VBox12939.node_checks BoxTrial.VBox12939.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12939
/-- archive line 12939: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12939 : BoxMarginAt BoxTrial.VBox12939.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12939.whole_ok BoxTrial.VBox12939.node_checks (by decide +kernel)
theorem marginK_12939 : BoxMarginAt BoxTrial.VBox12939.target (floorOfK 4000 12939 BoxTrial.VBox12939.target) :=
  boxMarginAt_mono marginAt_12939 (by decide +kernel)
open private BoxTrial.VBox12942.whole_ok BoxTrial.VBox12942.node_checks BoxTrial.VBox12942.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12942
/-- archive line 12942: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12942 : BoxMarginAt BoxTrial.VBox12942.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12942.whole_ok BoxTrial.VBox12942.node_checks (by decide +kernel)
theorem marginK_12942 : BoxMarginAt BoxTrial.VBox12942.target (floorOfK 4000 12942 BoxTrial.VBox12942.target) :=
  boxMarginAt_mono marginAt_12942 (by decide +kernel)
open private BoxTrial.VBox12944.whole_ok BoxTrial.VBox12944.node_checks BoxTrial.VBox12944.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12944
/-- archive line 12944: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12944 : BoxMarginAt BoxTrial.VBox12944.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox12944.whole_ok BoxTrial.VBox12944.node_checks (by decide +kernel)
theorem marginK_12944 : BoxMarginAt BoxTrial.VBox12944.target (floorOfK 4000 12944 BoxTrial.VBox12944.target) :=
  boxMarginAt_mono marginAt_12944 (by decide +kernel)
open private BoxTrial.VBox12945.whole_ok BoxTrial.VBox12945.node_checks BoxTrial.VBox12945.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12945
/-- archive line 12945: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12945 : BoxMarginAt BoxTrial.VBox12945.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12945.whole_ok BoxTrial.VBox12945.node_checks (by decide +kernel)
theorem marginK_12945 : BoxMarginAt BoxTrial.VBox12945.target (floorOfK 4000 12945 BoxTrial.VBox12945.target) :=
  boxMarginAt_mono marginAt_12945 (by decide +kernel)
open private BoxTrial.VBox12948.whole_ok BoxTrial.VBox12948.node_checks BoxTrial.VBox12948.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12948
/-- archive line 12948: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12948 : BoxMarginAt BoxTrial.VBox12948.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12948.whole_ok BoxTrial.VBox12948.node_checks (by decide +kernel)
theorem marginK_12948 : BoxMarginAt BoxTrial.VBox12948.target (floorOfK 4000 12948 BoxTrial.VBox12948.target) :=
  boxMarginAt_mono marginAt_12948 (by decide +kernel)
end BoxTrial.VAt_c088
