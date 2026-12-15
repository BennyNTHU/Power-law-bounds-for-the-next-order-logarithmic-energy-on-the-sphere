import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6801
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6802
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6804
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6805
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6808
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6810
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6811
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6813
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6815
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6816
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6822
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6823
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6825
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6827
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6828
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6832
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6833
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6835
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6836
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6839
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6840
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6842
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6843
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6847
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6848
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6851
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6852
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6854
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6855
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6859
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6860
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6862
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6863
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6866
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6868
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6869
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6871
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6873
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6874
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6880
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6881
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6883
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6884
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6887
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6889
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6890
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6893
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6894
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6896
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6897
namespace BoxTrial.VAt_c049
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox6801.whole_ok BoxTrial.VBox6801.node_checks BoxTrial.VBox6801.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6801
/-- archive line 6801: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6801 : BoxMarginAt BoxTrial.VBox6801.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox6801.whole_ok BoxTrial.VBox6801.node_checks (by decide +kernel)
theorem marginK_6801 : BoxMarginAt BoxTrial.VBox6801.target (floorOfK 4000 6801 BoxTrial.VBox6801.target) :=
  boxMarginAt_mono marginAt_6801 (by decide +kernel)
open private BoxTrial.VBox6802.whole_ok BoxTrial.VBox6802.node_checks BoxTrial.VBox6802.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6802
/-- archive line 6802: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6802 : BoxMarginAt BoxTrial.VBox6802.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6802.whole_ok BoxTrial.VBox6802.node_checks (by decide +kernel)
theorem marginK_6802 : BoxMarginAt BoxTrial.VBox6802.target (floorOfK 4000 6802 BoxTrial.VBox6802.target) :=
  boxMarginAt_mono marginAt_6802 (by decide +kernel)
open private BoxTrial.VBox6804.whole_ok BoxTrial.VBox6804.node_checks BoxTrial.VBox6804.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6804
/-- archive line 6804: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6804 : BoxMarginAt BoxTrial.VBox6804.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6804.whole_ok BoxTrial.VBox6804.node_checks (by decide +kernel)
theorem marginK_6804 : BoxMarginAt BoxTrial.VBox6804.target (floorOfK 4000 6804 BoxTrial.VBox6804.target) :=
  boxMarginAt_mono marginAt_6804 (by decide +kernel)
open private BoxTrial.VBox6805.whole_ok BoxTrial.VBox6805.node_checks BoxTrial.VBox6805.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6805
/-- archive line 6805: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6805 : BoxMarginAt BoxTrial.VBox6805.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6805.whole_ok BoxTrial.VBox6805.node_checks (by decide +kernel)
theorem marginK_6805 : BoxMarginAt BoxTrial.VBox6805.target (floorOfK 4000 6805 BoxTrial.VBox6805.target) :=
  boxMarginAt_mono marginAt_6805 (by decide +kernel)
open private BoxTrial.VBox6808.whole_ok BoxTrial.VBox6808.node_checks BoxTrial.VBox6808.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6808
/-- archive line 6808: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6808 : BoxMarginAt BoxTrial.VBox6808.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6808.whole_ok BoxTrial.VBox6808.node_checks (by decide +kernel)
theorem marginK_6808 : BoxMarginAt BoxTrial.VBox6808.target (floorOfK 4000 6808 BoxTrial.VBox6808.target) :=
  boxMarginAt_mono marginAt_6808 (by decide +kernel)
open private BoxTrial.VBox6810.whole_ok BoxTrial.VBox6810.node_checks BoxTrial.VBox6810.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6810
/-- archive line 6810: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6810 : BoxMarginAt BoxTrial.VBox6810.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6810.whole_ok BoxTrial.VBox6810.node_checks (by decide +kernel)
theorem marginK_6810 : BoxMarginAt BoxTrial.VBox6810.target (floorOfK 4000 6810 BoxTrial.VBox6810.target) :=
  boxMarginAt_mono marginAt_6810 (by decide +kernel)
open private BoxTrial.VBox6811.whole_ok BoxTrial.VBox6811.node_checks BoxTrial.VBox6811.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6811
/-- archive line 6811: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6811 : BoxMarginAt BoxTrial.VBox6811.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6811.whole_ok BoxTrial.VBox6811.node_checks (by decide +kernel)
theorem marginK_6811 : BoxMarginAt BoxTrial.VBox6811.target (floorOfK 4000 6811 BoxTrial.VBox6811.target) :=
  boxMarginAt_mono marginAt_6811 (by decide +kernel)
open private BoxTrial.VBox6813.whole_ok BoxTrial.VBox6813.node_checks BoxTrial.VBox6813.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6813
/-- archive line 6813: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6813 : BoxMarginAt BoxTrial.VBox6813.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6813.whole_ok BoxTrial.VBox6813.node_checks (by decide +kernel)
theorem marginK_6813 : BoxMarginAt BoxTrial.VBox6813.target (floorOfK 4000 6813 BoxTrial.VBox6813.target) :=
  boxMarginAt_mono marginAt_6813 (by decide +kernel)
open private BoxTrial.VBox6815.whole_ok BoxTrial.VBox6815.node_checks BoxTrial.VBox6815.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6815
/-- archive line 6815: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6815 : BoxMarginAt BoxTrial.VBox6815.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6815.whole_ok BoxTrial.VBox6815.node_checks (by decide +kernel)
theorem marginK_6815 : BoxMarginAt BoxTrial.VBox6815.target (floorOfK 4000 6815 BoxTrial.VBox6815.target) :=
  boxMarginAt_mono marginAt_6815 (by decide +kernel)
open private BoxTrial.VBox6816.whole_ok BoxTrial.VBox6816.node_checks BoxTrial.VBox6816.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6816
/-- archive line 6816: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6816 : BoxMarginAt BoxTrial.VBox6816.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6816.whole_ok BoxTrial.VBox6816.node_checks (by decide +kernel)
theorem marginK_6816 : BoxMarginAt BoxTrial.VBox6816.target (floorOfK 4000 6816 BoxTrial.VBox6816.target) :=
  boxMarginAt_mono marginAt_6816 (by decide +kernel)
open private BoxTrial.VBox6822.whole_ok BoxTrial.VBox6822.node_checks BoxTrial.VBox6822.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6822
/-- archive line 6822: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6822 : BoxMarginAt BoxTrial.VBox6822.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6822.whole_ok BoxTrial.VBox6822.node_checks (by decide +kernel)
theorem marginK_6822 : BoxMarginAt BoxTrial.VBox6822.target (floorOfK 4000 6822 BoxTrial.VBox6822.target) :=
  boxMarginAt_mono marginAt_6822 (by decide +kernel)
open private BoxTrial.VBox6823.whole_ok BoxTrial.VBox6823.node_checks BoxTrial.VBox6823.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6823
/-- archive line 6823: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6823 : BoxMarginAt BoxTrial.VBox6823.target (31/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6823.whole_ok BoxTrial.VBox6823.node_checks (by decide +kernel)
theorem marginK_6823 : BoxMarginAt BoxTrial.VBox6823.target (floorOfK 4000 6823 BoxTrial.VBox6823.target) :=
  boxMarginAt_mono marginAt_6823 (by decide +kernel)
open private BoxTrial.VBox6825.whole_ok BoxTrial.VBox6825.node_checks BoxTrial.VBox6825.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6825
/-- archive line 6825: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6825 : BoxMarginAt BoxTrial.VBox6825.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6825.whole_ok BoxTrial.VBox6825.node_checks (by decide +kernel)
theorem marginK_6825 : BoxMarginAt BoxTrial.VBox6825.target (floorOfK 4000 6825 BoxTrial.VBox6825.target) :=
  boxMarginAt_mono marginAt_6825 (by decide +kernel)
open private BoxTrial.VBox6827.whole_ok BoxTrial.VBox6827.node_checks BoxTrial.VBox6827.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6827
/-- archive line 6827: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6827 : BoxMarginAt BoxTrial.VBox6827.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6827.whole_ok BoxTrial.VBox6827.node_checks (by decide +kernel)
theorem marginK_6827 : BoxMarginAt BoxTrial.VBox6827.target (floorOfK 4000 6827 BoxTrial.VBox6827.target) :=
  boxMarginAt_mono marginAt_6827 (by decide +kernel)
open private BoxTrial.VBox6828.whole_ok BoxTrial.VBox6828.node_checks BoxTrial.VBox6828.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6828
/-- archive line 6828: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6828 : BoxMarginAt BoxTrial.VBox6828.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6828.whole_ok BoxTrial.VBox6828.node_checks (by decide +kernel)
theorem marginK_6828 : BoxMarginAt BoxTrial.VBox6828.target (floorOfK 4000 6828 BoxTrial.VBox6828.target) :=
  boxMarginAt_mono marginAt_6828 (by decide +kernel)
open private BoxTrial.VBox6832.whole_ok BoxTrial.VBox6832.node_checks BoxTrial.VBox6832.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6832
/-- archive line 6832: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6832 : BoxMarginAt BoxTrial.VBox6832.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6832.whole_ok BoxTrial.VBox6832.node_checks (by decide +kernel)
theorem marginK_6832 : BoxMarginAt BoxTrial.VBox6832.target (floorOfK 4000 6832 BoxTrial.VBox6832.target) :=
  boxMarginAt_mono marginAt_6832 (by decide +kernel)
open private BoxTrial.VBox6833.whole_ok BoxTrial.VBox6833.node_checks BoxTrial.VBox6833.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6833
/-- archive line 6833: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6833 : BoxMarginAt BoxTrial.VBox6833.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6833.whole_ok BoxTrial.VBox6833.node_checks (by decide +kernel)
theorem marginK_6833 : BoxMarginAt BoxTrial.VBox6833.target (floorOfK 4000 6833 BoxTrial.VBox6833.target) :=
  boxMarginAt_mono marginAt_6833 (by decide +kernel)
open private BoxTrial.VBox6835.whole_ok BoxTrial.VBox6835.node_checks BoxTrial.VBox6835.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6835
/-- archive line 6835: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6835 : BoxMarginAt BoxTrial.VBox6835.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6835.whole_ok BoxTrial.VBox6835.node_checks (by decide +kernel)
theorem marginK_6835 : BoxMarginAt BoxTrial.VBox6835.target (floorOfK 4000 6835 BoxTrial.VBox6835.target) :=
  boxMarginAt_mono marginAt_6835 (by decide +kernel)
open private BoxTrial.VBox6836.whole_ok BoxTrial.VBox6836.node_checks BoxTrial.VBox6836.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6836
/-- archive line 6836: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6836 : BoxMarginAt BoxTrial.VBox6836.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6836.whole_ok BoxTrial.VBox6836.node_checks (by decide +kernel)
theorem marginK_6836 : BoxMarginAt BoxTrial.VBox6836.target (floorOfK 4000 6836 BoxTrial.VBox6836.target) :=
  boxMarginAt_mono marginAt_6836 (by decide +kernel)
open private BoxTrial.VBox6839.whole_ok BoxTrial.VBox6839.node_checks BoxTrial.VBox6839.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6839
/-- archive line 6839: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6839 : BoxMarginAt BoxTrial.VBox6839.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6839.whole_ok BoxTrial.VBox6839.node_checks (by decide +kernel)
theorem marginK_6839 : BoxMarginAt BoxTrial.VBox6839.target (floorOfK 4000 6839 BoxTrial.VBox6839.target) :=
  boxMarginAt_mono marginAt_6839 (by decide +kernel)
open private BoxTrial.VBox6840.whole_ok BoxTrial.VBox6840.node_checks BoxTrial.VBox6840.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6840
/-- archive line 6840: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6840 : BoxMarginAt BoxTrial.VBox6840.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6840.whole_ok BoxTrial.VBox6840.node_checks (by decide +kernel)
theorem marginK_6840 : BoxMarginAt BoxTrial.VBox6840.target (floorOfK 4000 6840 BoxTrial.VBox6840.target) :=
  boxMarginAt_mono marginAt_6840 (by decide +kernel)
open private BoxTrial.VBox6842.whole_ok BoxTrial.VBox6842.node_checks BoxTrial.VBox6842.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6842
/-- archive line 6842: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6842 : BoxMarginAt BoxTrial.VBox6842.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6842.whole_ok BoxTrial.VBox6842.node_checks (by decide +kernel)
theorem marginK_6842 : BoxMarginAt BoxTrial.VBox6842.target (floorOfK 4000 6842 BoxTrial.VBox6842.target) :=
  boxMarginAt_mono marginAt_6842 (by decide +kernel)
open private BoxTrial.VBox6843.whole_ok BoxTrial.VBox6843.node_checks BoxTrial.VBox6843.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6843
/-- archive line 6843: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6843 : BoxMarginAt BoxTrial.VBox6843.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox6843.whole_ok BoxTrial.VBox6843.node_checks (by decide +kernel)
theorem marginK_6843 : BoxMarginAt BoxTrial.VBox6843.target (floorOfK 4000 6843 BoxTrial.VBox6843.target) :=
  boxMarginAt_mono marginAt_6843 (by decide +kernel)
open private BoxTrial.VBox6847.whole_ok BoxTrial.VBox6847.node_checks BoxTrial.VBox6847.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6847
/-- archive line 6847: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6847 : BoxMarginAt BoxTrial.VBox6847.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6847.whole_ok BoxTrial.VBox6847.node_checks (by decide +kernel)
theorem marginK_6847 : BoxMarginAt BoxTrial.VBox6847.target (floorOfK 4000 6847 BoxTrial.VBox6847.target) :=
  boxMarginAt_mono marginAt_6847 (by decide +kernel)
open private BoxTrial.VBox6848.whole_ok BoxTrial.VBox6848.node_checks BoxTrial.VBox6848.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6848
/-- archive line 6848: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6848 : BoxMarginAt BoxTrial.VBox6848.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6848.whole_ok BoxTrial.VBox6848.node_checks (by decide +kernel)
theorem marginK_6848 : BoxMarginAt BoxTrial.VBox6848.target (floorOfK 4000 6848 BoxTrial.VBox6848.target) :=
  boxMarginAt_mono marginAt_6848 (by decide +kernel)
open private BoxTrial.VBox6851.whole_ok BoxTrial.VBox6851.node_checks BoxTrial.VBox6851.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6851
/-- archive line 6851: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6851 : BoxMarginAt BoxTrial.VBox6851.target (31/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6851.whole_ok BoxTrial.VBox6851.node_checks (by decide +kernel)
theorem marginK_6851 : BoxMarginAt BoxTrial.VBox6851.target (floorOfK 4000 6851 BoxTrial.VBox6851.target) :=
  boxMarginAt_mono marginAt_6851 (by decide +kernel)
open private BoxTrial.VBox6852.whole_ok BoxTrial.VBox6852.node_checks BoxTrial.VBox6852.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6852
/-- archive line 6852: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6852 : BoxMarginAt BoxTrial.VBox6852.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6852.whole_ok BoxTrial.VBox6852.node_checks (by decide +kernel)
theorem marginK_6852 : BoxMarginAt BoxTrial.VBox6852.target (floorOfK 4000 6852 BoxTrial.VBox6852.target) :=
  boxMarginAt_mono marginAt_6852 (by decide +kernel)
open private BoxTrial.VBox6854.whole_ok BoxTrial.VBox6854.node_checks BoxTrial.VBox6854.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6854
/-- archive line 6854: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6854 : BoxMarginAt BoxTrial.VBox6854.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox6854.whole_ok BoxTrial.VBox6854.node_checks (by decide +kernel)
theorem marginK_6854 : BoxMarginAt BoxTrial.VBox6854.target (floorOfK 4000 6854 BoxTrial.VBox6854.target) :=
  boxMarginAt_mono marginAt_6854 (by decide +kernel)
open private BoxTrial.VBox6855.whole_ok BoxTrial.VBox6855.node_checks BoxTrial.VBox6855.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6855
/-- archive line 6855: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6855 : BoxMarginAt BoxTrial.VBox6855.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6855.whole_ok BoxTrial.VBox6855.node_checks (by decide +kernel)
theorem marginK_6855 : BoxMarginAt BoxTrial.VBox6855.target (floorOfK 4000 6855 BoxTrial.VBox6855.target) :=
  boxMarginAt_mono marginAt_6855 (by decide +kernel)
open private BoxTrial.VBox6859.whole_ok BoxTrial.VBox6859.node_checks BoxTrial.VBox6859.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6859
/-- archive line 6859: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6859 : BoxMarginAt BoxTrial.VBox6859.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6859.whole_ok BoxTrial.VBox6859.node_checks (by decide +kernel)
theorem marginK_6859 : BoxMarginAt BoxTrial.VBox6859.target (floorOfK 4000 6859 BoxTrial.VBox6859.target) :=
  boxMarginAt_mono marginAt_6859 (by decide +kernel)
open private BoxTrial.VBox6860.whole_ok BoxTrial.VBox6860.node_checks BoxTrial.VBox6860.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6860
/-- archive line 6860: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6860 : BoxMarginAt BoxTrial.VBox6860.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6860.whole_ok BoxTrial.VBox6860.node_checks (by decide +kernel)
theorem marginK_6860 : BoxMarginAt BoxTrial.VBox6860.target (floorOfK 4000 6860 BoxTrial.VBox6860.target) :=
  boxMarginAt_mono marginAt_6860 (by decide +kernel)
open private BoxTrial.VBox6862.whole_ok BoxTrial.VBox6862.node_checks BoxTrial.VBox6862.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6862
/-- archive line 6862: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6862 : BoxMarginAt BoxTrial.VBox6862.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6862.whole_ok BoxTrial.VBox6862.node_checks (by decide +kernel)
theorem marginK_6862 : BoxMarginAt BoxTrial.VBox6862.target (floorOfK 4000 6862 BoxTrial.VBox6862.target) :=
  boxMarginAt_mono marginAt_6862 (by decide +kernel)
open private BoxTrial.VBox6863.whole_ok BoxTrial.VBox6863.node_checks BoxTrial.VBox6863.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6863
/-- archive line 6863: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6863 : BoxMarginAt BoxTrial.VBox6863.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6863.whole_ok BoxTrial.VBox6863.node_checks (by decide +kernel)
theorem marginK_6863 : BoxMarginAt BoxTrial.VBox6863.target (floorOfK 4000 6863 BoxTrial.VBox6863.target) :=
  boxMarginAt_mono marginAt_6863 (by decide +kernel)
open private BoxTrial.VBox6866.whole_ok BoxTrial.VBox6866.node_checks BoxTrial.VBox6866.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6866
/-- archive line 6866: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6866 : BoxMarginAt BoxTrial.VBox6866.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6866.whole_ok BoxTrial.VBox6866.node_checks (by decide +kernel)
theorem marginK_6866 : BoxMarginAt BoxTrial.VBox6866.target (floorOfK 4000 6866 BoxTrial.VBox6866.target) :=
  boxMarginAt_mono marginAt_6866 (by decide +kernel)
open private BoxTrial.VBox6868.whole_ok BoxTrial.VBox6868.node_checks BoxTrial.VBox6868.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6868
/-- archive line 6868: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6868 : BoxMarginAt BoxTrial.VBox6868.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6868.whole_ok BoxTrial.VBox6868.node_checks (by decide +kernel)
theorem marginK_6868 : BoxMarginAt BoxTrial.VBox6868.target (floorOfK 4000 6868 BoxTrial.VBox6868.target) :=
  boxMarginAt_mono marginAt_6868 (by decide +kernel)
open private BoxTrial.VBox6869.whole_ok BoxTrial.VBox6869.node_checks BoxTrial.VBox6869.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6869
/-- archive line 6869: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6869 : BoxMarginAt BoxTrial.VBox6869.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6869.whole_ok BoxTrial.VBox6869.node_checks (by decide +kernel)
theorem marginK_6869 : BoxMarginAt BoxTrial.VBox6869.target (floorOfK 4000 6869 BoxTrial.VBox6869.target) :=
  boxMarginAt_mono marginAt_6869 (by decide +kernel)
open private BoxTrial.VBox6871.whole_ok BoxTrial.VBox6871.node_checks BoxTrial.VBox6871.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6871
/-- archive line 6871: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6871 : BoxMarginAt BoxTrial.VBox6871.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6871.whole_ok BoxTrial.VBox6871.node_checks (by decide +kernel)
theorem marginK_6871 : BoxMarginAt BoxTrial.VBox6871.target (floorOfK 4000 6871 BoxTrial.VBox6871.target) :=
  boxMarginAt_mono marginAt_6871 (by decide +kernel)
open private BoxTrial.VBox6873.whole_ok BoxTrial.VBox6873.node_checks BoxTrial.VBox6873.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6873
/-- archive line 6873: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6873 : BoxMarginAt BoxTrial.VBox6873.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6873.whole_ok BoxTrial.VBox6873.node_checks (by decide +kernel)
theorem marginK_6873 : BoxMarginAt BoxTrial.VBox6873.target (floorOfK 4000 6873 BoxTrial.VBox6873.target) :=
  boxMarginAt_mono marginAt_6873 (by decide +kernel)
open private BoxTrial.VBox6874.whole_ok BoxTrial.VBox6874.node_checks BoxTrial.VBox6874.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6874
/-- archive line 6874: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6874 : BoxMarginAt BoxTrial.VBox6874.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6874.whole_ok BoxTrial.VBox6874.node_checks (by decide +kernel)
theorem marginK_6874 : BoxMarginAt BoxTrial.VBox6874.target (floorOfK 4000 6874 BoxTrial.VBox6874.target) :=
  boxMarginAt_mono marginAt_6874 (by decide +kernel)
open private BoxTrial.VBox6880.whole_ok BoxTrial.VBox6880.node_checks BoxTrial.VBox6880.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6880
/-- archive line 6880: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6880 : BoxMarginAt BoxTrial.VBox6880.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6880.whole_ok BoxTrial.VBox6880.node_checks (by decide +kernel)
theorem marginK_6880 : BoxMarginAt BoxTrial.VBox6880.target (floorOfK 4000 6880 BoxTrial.VBox6880.target) :=
  boxMarginAt_mono marginAt_6880 (by decide +kernel)
open private BoxTrial.VBox6881.whole_ok BoxTrial.VBox6881.node_checks BoxTrial.VBox6881.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6881
/-- archive line 6881: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6881 : BoxMarginAt BoxTrial.VBox6881.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6881.whole_ok BoxTrial.VBox6881.node_checks (by decide +kernel)
theorem marginK_6881 : BoxMarginAt BoxTrial.VBox6881.target (floorOfK 4000 6881 BoxTrial.VBox6881.target) :=
  boxMarginAt_mono marginAt_6881 (by decide +kernel)
open private BoxTrial.VBox6883.whole_ok BoxTrial.VBox6883.node_checks BoxTrial.VBox6883.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6883
/-- archive line 6883: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6883 : BoxMarginAt BoxTrial.VBox6883.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6883.whole_ok BoxTrial.VBox6883.node_checks (by decide +kernel)
theorem marginK_6883 : BoxMarginAt BoxTrial.VBox6883.target (floorOfK 4000 6883 BoxTrial.VBox6883.target) :=
  boxMarginAt_mono marginAt_6883 (by decide +kernel)
open private BoxTrial.VBox6884.whole_ok BoxTrial.VBox6884.node_checks BoxTrial.VBox6884.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6884
/-- archive line 6884: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6884 : BoxMarginAt BoxTrial.VBox6884.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6884.whole_ok BoxTrial.VBox6884.node_checks (by decide +kernel)
theorem marginK_6884 : BoxMarginAt BoxTrial.VBox6884.target (floorOfK 4000 6884 BoxTrial.VBox6884.target) :=
  boxMarginAt_mono marginAt_6884 (by decide +kernel)
open private BoxTrial.VBox6887.whole_ok BoxTrial.VBox6887.node_checks BoxTrial.VBox6887.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6887
/-- archive line 6887: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6887 : BoxMarginAt BoxTrial.VBox6887.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6887.whole_ok BoxTrial.VBox6887.node_checks (by decide +kernel)
theorem marginK_6887 : BoxMarginAt BoxTrial.VBox6887.target (floorOfK 4000 6887 BoxTrial.VBox6887.target) :=
  boxMarginAt_mono marginAt_6887 (by decide +kernel)
open private BoxTrial.VBox6889.whole_ok BoxTrial.VBox6889.node_checks BoxTrial.VBox6889.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6889
/-- archive line 6889: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6889 : BoxMarginAt BoxTrial.VBox6889.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6889.whole_ok BoxTrial.VBox6889.node_checks (by decide +kernel)
theorem marginK_6889 : BoxMarginAt BoxTrial.VBox6889.target (floorOfK 4000 6889 BoxTrial.VBox6889.target) :=
  boxMarginAt_mono marginAt_6889 (by decide +kernel)
open private BoxTrial.VBox6890.whole_ok BoxTrial.VBox6890.node_checks BoxTrial.VBox6890.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6890
/-- archive line 6890: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6890 : BoxMarginAt BoxTrial.VBox6890.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6890.whole_ok BoxTrial.VBox6890.node_checks (by decide +kernel)
theorem marginK_6890 : BoxMarginAt BoxTrial.VBox6890.target (floorOfK 4000 6890 BoxTrial.VBox6890.target) :=
  boxMarginAt_mono marginAt_6890 (by decide +kernel)
open private BoxTrial.VBox6893.whole_ok BoxTrial.VBox6893.node_checks BoxTrial.VBox6893.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6893
/-- archive line 6893: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6893 : BoxMarginAt BoxTrial.VBox6893.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6893.whole_ok BoxTrial.VBox6893.node_checks (by decide +kernel)
theorem marginK_6893 : BoxMarginAt BoxTrial.VBox6893.target (floorOfK 4000 6893 BoxTrial.VBox6893.target) :=
  boxMarginAt_mono marginAt_6893 (by decide +kernel)
open private BoxTrial.VBox6894.whole_ok BoxTrial.VBox6894.node_checks BoxTrial.VBox6894.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6894
/-- archive line 6894: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6894 : BoxMarginAt BoxTrial.VBox6894.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6894.whole_ok BoxTrial.VBox6894.node_checks (by decide +kernel)
theorem marginK_6894 : BoxMarginAt BoxTrial.VBox6894.target (floorOfK 4000 6894 BoxTrial.VBox6894.target) :=
  boxMarginAt_mono marginAt_6894 (by decide +kernel)
open private BoxTrial.VBox6896.whole_ok BoxTrial.VBox6896.node_checks BoxTrial.VBox6896.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6896
/-- archive line 6896: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6896 : BoxMarginAt BoxTrial.VBox6896.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6896.whole_ok BoxTrial.VBox6896.node_checks (by decide +kernel)
theorem marginK_6896 : BoxMarginAt BoxTrial.VBox6896.target (floorOfK 4000 6896 BoxTrial.VBox6896.target) :=
  boxMarginAt_mono marginAt_6896 (by decide +kernel)
open private BoxTrial.VBox6897.whole_ok BoxTrial.VBox6897.node_checks BoxTrial.VBox6897.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6897
/-- archive line 6897: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6897 : BoxMarginAt BoxTrial.VBox6897.target (31/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6897.whole_ok BoxTrial.VBox6897.node_checks (by decide +kernel)
theorem marginK_6897 : BoxMarginAt BoxTrial.VBox6897.target (floorOfK 4000 6897 BoxTrial.VBox6897.target) :=
  boxMarginAt_mono marginAt_6897 (by decide +kernel)
end BoxTrial.VAt_c049
