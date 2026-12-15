import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11711
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11714
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11715
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11718
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11724
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11725
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11728
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11729
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11731
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11736
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11737
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11739
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11747
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11761
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11762
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11764
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11765
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11768
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11774
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11782
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11783
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11816
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11819
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11822
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11823
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11825
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11826
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11830
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11832
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11833
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11835
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11837
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11838
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11842
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11843
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11845
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11846
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11849
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11850
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11852
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11853
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11859
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11862
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11865
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11866
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11868
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11869
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11873
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11875
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11876
namespace BoxTrial.VAt_c079
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox11711.whole_ok BoxTrial.VBox11711.node_checks BoxTrial.VBox11711.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11711
/-- archive line 11711: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11711 : BoxMarginAt BoxTrial.VBox11711.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11711.whole_ok BoxTrial.VBox11711.node_checks (by decide +kernel)
theorem marginK_11711 : BoxMarginAt BoxTrial.VBox11711.target (floorOfK 4000 11711 BoxTrial.VBox11711.target) :=
  boxMarginAt_mono marginAt_11711 (by decide +kernel)
open private BoxTrial.VBox11714.whole_ok BoxTrial.VBox11714.node_checks BoxTrial.VBox11714.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11714
/-- archive line 11714: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11714 : BoxMarginAt BoxTrial.VBox11714.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11714.whole_ok BoxTrial.VBox11714.node_checks (by decide +kernel)
theorem marginK_11714 : BoxMarginAt BoxTrial.VBox11714.target (floorOfK 4000 11714 BoxTrial.VBox11714.target) :=
  boxMarginAt_mono marginAt_11714 (by decide +kernel)
open private BoxTrial.VBox11715.whole_ok BoxTrial.VBox11715.node_checks BoxTrial.VBox11715.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11715
/-- archive line 11715: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11715 : BoxMarginAt BoxTrial.VBox11715.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11715.whole_ok BoxTrial.VBox11715.node_checks (by decide +kernel)
theorem marginK_11715 : BoxMarginAt BoxTrial.VBox11715.target (floorOfK 4000 11715 BoxTrial.VBox11715.target) :=
  boxMarginAt_mono marginAt_11715 (by decide +kernel)
open private BoxTrial.VBox11718.whole_ok BoxTrial.VBox11718.node_checks BoxTrial.VBox11718.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11718
/-- archive line 11718: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11718 : BoxMarginAt BoxTrial.VBox11718.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11718.whole_ok BoxTrial.VBox11718.node_checks (by decide +kernel)
theorem marginK_11718 : BoxMarginAt BoxTrial.VBox11718.target (floorOfK 4000 11718 BoxTrial.VBox11718.target) :=
  boxMarginAt_mono marginAt_11718 (by decide +kernel)
open private BoxTrial.VBox11724.whole_ok BoxTrial.VBox11724.node_checks BoxTrial.VBox11724.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11724
/-- archive line 11724: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11724 : BoxMarginAt BoxTrial.VBox11724.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11724.whole_ok BoxTrial.VBox11724.node_checks (by decide +kernel)
theorem marginK_11724 : BoxMarginAt BoxTrial.VBox11724.target (floorOfK 4000 11724 BoxTrial.VBox11724.target) :=
  boxMarginAt_mono marginAt_11724 (by decide +kernel)
open private BoxTrial.VBox11725.whole_ok BoxTrial.VBox11725.node_checks BoxTrial.VBox11725.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11725
/-- archive line 11725: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11725 : BoxMarginAt BoxTrial.VBox11725.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11725.whole_ok BoxTrial.VBox11725.node_checks (by decide +kernel)
theorem marginK_11725 : BoxMarginAt BoxTrial.VBox11725.target (floorOfK 4000 11725 BoxTrial.VBox11725.target) :=
  boxMarginAt_mono marginAt_11725 (by decide +kernel)
open private BoxTrial.VBox11728.whole_ok BoxTrial.VBox11728.node_checks BoxTrial.VBox11728.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11728
/-- archive line 11728: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11728 : BoxMarginAt BoxTrial.VBox11728.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11728.whole_ok BoxTrial.VBox11728.node_checks (by decide +kernel)
theorem marginK_11728 : BoxMarginAt BoxTrial.VBox11728.target (floorOfK 4000 11728 BoxTrial.VBox11728.target) :=
  boxMarginAt_mono marginAt_11728 (by decide +kernel)
open private BoxTrial.VBox11729.whole_ok BoxTrial.VBox11729.node_checks BoxTrial.VBox11729.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11729
/-- archive line 11729: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11729 : BoxMarginAt BoxTrial.VBox11729.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11729.whole_ok BoxTrial.VBox11729.node_checks (by decide +kernel)
theorem marginK_11729 : BoxMarginAt BoxTrial.VBox11729.target (floorOfK 4000 11729 BoxTrial.VBox11729.target) :=
  boxMarginAt_mono marginAt_11729 (by decide +kernel)
open private BoxTrial.VBox11731.whole_ok BoxTrial.VBox11731.node_checks BoxTrial.VBox11731.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11731
/-- archive line 11731: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11731 : BoxMarginAt BoxTrial.VBox11731.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11731.whole_ok BoxTrial.VBox11731.node_checks (by decide +kernel)
theorem marginK_11731 : BoxMarginAt BoxTrial.VBox11731.target (floorOfK 4000 11731 BoxTrial.VBox11731.target) :=
  boxMarginAt_mono marginAt_11731 (by decide +kernel)
open private BoxTrial.VBox11736.whole_ok BoxTrial.VBox11736.node_checks BoxTrial.VBox11736.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11736
/-- archive line 11736: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11736 : BoxMarginAt BoxTrial.VBox11736.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11736.whole_ok BoxTrial.VBox11736.node_checks (by decide +kernel)
theorem marginK_11736 : BoxMarginAt BoxTrial.VBox11736.target (floorOfK 4000 11736 BoxTrial.VBox11736.target) :=
  boxMarginAt_mono marginAt_11736 (by decide +kernel)
open private BoxTrial.VBox11737.whole_ok BoxTrial.VBox11737.node_checks BoxTrial.VBox11737.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11737
/-- archive line 11737: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11737 : BoxMarginAt BoxTrial.VBox11737.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11737.whole_ok BoxTrial.VBox11737.node_checks (by decide +kernel)
theorem marginK_11737 : BoxMarginAt BoxTrial.VBox11737.target (floorOfK 4000 11737 BoxTrial.VBox11737.target) :=
  boxMarginAt_mono marginAt_11737 (by decide +kernel)
open private BoxTrial.VBox11739.whole_ok BoxTrial.VBox11739.node_checks BoxTrial.VBox11739.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11739
/-- archive line 11739: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11739 : BoxMarginAt BoxTrial.VBox11739.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11739.whole_ok BoxTrial.VBox11739.node_checks (by decide +kernel)
theorem marginK_11739 : BoxMarginAt BoxTrial.VBox11739.target (floorOfK 4000 11739 BoxTrial.VBox11739.target) :=
  boxMarginAt_mono marginAt_11739 (by decide +kernel)
open private BoxTrial.VBox11747.whole_ok BoxTrial.VBox11747.node_checks BoxTrial.VBox11747.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11747
/-- archive line 11747: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11747 : BoxMarginAt BoxTrial.VBox11747.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11747.whole_ok BoxTrial.VBox11747.node_checks (by decide +kernel)
theorem marginK_11747 : BoxMarginAt BoxTrial.VBox11747.target (floorOfK 4000 11747 BoxTrial.VBox11747.target) :=
  boxMarginAt_mono marginAt_11747 (by decide +kernel)
open private BoxTrial.VBox11761.whole_ok BoxTrial.VBox11761.node_checks BoxTrial.VBox11761.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11761
/-- archive line 11761: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11761 : BoxMarginAt BoxTrial.VBox11761.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11761.whole_ok BoxTrial.VBox11761.node_checks (by decide +kernel)
theorem marginK_11761 : BoxMarginAt BoxTrial.VBox11761.target (floorOfK 4000 11761 BoxTrial.VBox11761.target) :=
  boxMarginAt_mono marginAt_11761 (by decide +kernel)
open private BoxTrial.VBox11762.whole_ok BoxTrial.VBox11762.node_checks BoxTrial.VBox11762.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11762
/-- archive line 11762: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11762 : BoxMarginAt BoxTrial.VBox11762.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11762.whole_ok BoxTrial.VBox11762.node_checks (by decide +kernel)
theorem marginK_11762 : BoxMarginAt BoxTrial.VBox11762.target (floorOfK 4000 11762 BoxTrial.VBox11762.target) :=
  boxMarginAt_mono marginAt_11762 (by decide +kernel)
open private BoxTrial.VBox11764.whole_ok BoxTrial.VBox11764.node_checks BoxTrial.VBox11764.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11764
/-- archive line 11764: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11764 : BoxMarginAt BoxTrial.VBox11764.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11764.whole_ok BoxTrial.VBox11764.node_checks (by decide +kernel)
theorem marginK_11764 : BoxMarginAt BoxTrial.VBox11764.target (floorOfK 4000 11764 BoxTrial.VBox11764.target) :=
  boxMarginAt_mono marginAt_11764 (by decide +kernel)
open private BoxTrial.VBox11765.whole_ok BoxTrial.VBox11765.node_checks BoxTrial.VBox11765.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11765
/-- archive line 11765: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11765 : BoxMarginAt BoxTrial.VBox11765.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11765.whole_ok BoxTrial.VBox11765.node_checks (by decide +kernel)
theorem marginK_11765 : BoxMarginAt BoxTrial.VBox11765.target (floorOfK 4000 11765 BoxTrial.VBox11765.target) :=
  boxMarginAt_mono marginAt_11765 (by decide +kernel)
open private BoxTrial.VBox11768.whole_ok BoxTrial.VBox11768.node_checks BoxTrial.VBox11768.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11768
/-- archive line 11768: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11768 : BoxMarginAt BoxTrial.VBox11768.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11768.whole_ok BoxTrial.VBox11768.node_checks (by decide +kernel)
theorem marginK_11768 : BoxMarginAt BoxTrial.VBox11768.target (floorOfK 4000 11768 BoxTrial.VBox11768.target) :=
  boxMarginAt_mono marginAt_11768 (by decide +kernel)
open private BoxTrial.VBox11774.whole_ok BoxTrial.VBox11774.node_checks BoxTrial.VBox11774.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11774
/-- archive line 11774: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11774 : BoxMarginAt BoxTrial.VBox11774.target (77/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11774.whole_ok BoxTrial.VBox11774.node_checks (by decide +kernel)
theorem marginK_11774 : BoxMarginAt BoxTrial.VBox11774.target (floorOfK 4000 11774 BoxTrial.VBox11774.target) :=
  boxMarginAt_mono marginAt_11774 (by decide +kernel)
open private BoxTrial.VBox11782.whole_ok BoxTrial.VBox11782.node_checks BoxTrial.VBox11782.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11782
/-- archive line 11782: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11782 : BoxMarginAt BoxTrial.VBox11782.target (51/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11782.whole_ok BoxTrial.VBox11782.node_checks (by decide +kernel)
theorem marginK_11782 : BoxMarginAt BoxTrial.VBox11782.target (floorOfK 4000 11782 BoxTrial.VBox11782.target) :=
  boxMarginAt_mono marginAt_11782 (by decide +kernel)
open private BoxTrial.VBox11783.whole_ok BoxTrial.VBox11783.node_checks BoxTrial.VBox11783.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11783
/-- archive line 11783: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11783 : BoxMarginAt BoxTrial.VBox11783.target (67/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11783.whole_ok BoxTrial.VBox11783.node_checks (by decide +kernel)
theorem marginK_11783 : BoxMarginAt BoxTrial.VBox11783.target (floorOfK 4000 11783 BoxTrial.VBox11783.target) :=
  boxMarginAt_mono marginAt_11783 (by decide +kernel)
open private BoxTrial.VBox11816.whole_ok BoxTrial.VBox11816.node_checks BoxTrial.VBox11816.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11816
/-- archive line 11816: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11816 : BoxMarginAt BoxTrial.VBox11816.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11816.whole_ok BoxTrial.VBox11816.node_checks (by decide +kernel)
theorem marginK_11816 : BoxMarginAt BoxTrial.VBox11816.target (floorOfK 4000 11816 BoxTrial.VBox11816.target) :=
  boxMarginAt_mono marginAt_11816 (by decide +kernel)
open private BoxTrial.VBox11819.whole_ok BoxTrial.VBox11819.node_checks BoxTrial.VBox11819.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11819
/-- archive line 11819: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11819 : BoxMarginAt BoxTrial.VBox11819.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11819.whole_ok BoxTrial.VBox11819.node_checks (by decide +kernel)
theorem marginK_11819 : BoxMarginAt BoxTrial.VBox11819.target (floorOfK 4000 11819 BoxTrial.VBox11819.target) :=
  boxMarginAt_mono marginAt_11819 (by decide +kernel)
open private BoxTrial.VBox11822.whole_ok BoxTrial.VBox11822.node_checks BoxTrial.VBox11822.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11822
/-- archive line 11822: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11822 : BoxMarginAt BoxTrial.VBox11822.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11822.whole_ok BoxTrial.VBox11822.node_checks (by decide +kernel)
theorem marginK_11822 : BoxMarginAt BoxTrial.VBox11822.target (floorOfK 4000 11822 BoxTrial.VBox11822.target) :=
  boxMarginAt_mono marginAt_11822 (by decide +kernel)
open private BoxTrial.VBox11823.whole_ok BoxTrial.VBox11823.node_checks BoxTrial.VBox11823.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11823
/-- archive line 11823: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11823 : BoxMarginAt BoxTrial.VBox11823.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11823.whole_ok BoxTrial.VBox11823.node_checks (by decide +kernel)
theorem marginK_11823 : BoxMarginAt BoxTrial.VBox11823.target (floorOfK 4000 11823 BoxTrial.VBox11823.target) :=
  boxMarginAt_mono marginAt_11823 (by decide +kernel)
open private BoxTrial.VBox11825.whole_ok BoxTrial.VBox11825.node_checks BoxTrial.VBox11825.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11825
/-- archive line 11825: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11825 : BoxMarginAt BoxTrial.VBox11825.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11825.whole_ok BoxTrial.VBox11825.node_checks (by decide +kernel)
theorem marginK_11825 : BoxMarginAt BoxTrial.VBox11825.target (floorOfK 4000 11825 BoxTrial.VBox11825.target) :=
  boxMarginAt_mono marginAt_11825 (by decide +kernel)
open private BoxTrial.VBox11826.whole_ok BoxTrial.VBox11826.node_checks BoxTrial.VBox11826.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11826
/-- archive line 11826: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11826 : BoxMarginAt BoxTrial.VBox11826.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11826.whole_ok BoxTrial.VBox11826.node_checks (by decide +kernel)
theorem marginK_11826 : BoxMarginAt BoxTrial.VBox11826.target (floorOfK 4000 11826 BoxTrial.VBox11826.target) :=
  boxMarginAt_mono marginAt_11826 (by decide +kernel)
open private BoxTrial.VBox11830.whole_ok BoxTrial.VBox11830.node_checks BoxTrial.VBox11830.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11830
/-- archive line 11830: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11830 : BoxMarginAt BoxTrial.VBox11830.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11830.whole_ok BoxTrial.VBox11830.node_checks (by decide +kernel)
theorem marginK_11830 : BoxMarginAt BoxTrial.VBox11830.target (floorOfK 4000 11830 BoxTrial.VBox11830.target) :=
  boxMarginAt_mono marginAt_11830 (by decide +kernel)
open private BoxTrial.VBox11832.whole_ok BoxTrial.VBox11832.node_checks BoxTrial.VBox11832.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11832
/-- archive line 11832: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11832 : BoxMarginAt BoxTrial.VBox11832.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11832.whole_ok BoxTrial.VBox11832.node_checks (by decide +kernel)
theorem marginK_11832 : BoxMarginAt BoxTrial.VBox11832.target (floorOfK 4000 11832 BoxTrial.VBox11832.target) :=
  boxMarginAt_mono marginAt_11832 (by decide +kernel)
open private BoxTrial.VBox11833.whole_ok BoxTrial.VBox11833.node_checks BoxTrial.VBox11833.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11833
/-- archive line 11833: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11833 : BoxMarginAt BoxTrial.VBox11833.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11833.whole_ok BoxTrial.VBox11833.node_checks (by decide +kernel)
theorem marginK_11833 : BoxMarginAt BoxTrial.VBox11833.target (floorOfK 4000 11833 BoxTrial.VBox11833.target) :=
  boxMarginAt_mono marginAt_11833 (by decide +kernel)
open private BoxTrial.VBox11835.whole_ok BoxTrial.VBox11835.node_checks BoxTrial.VBox11835.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11835
/-- archive line 11835: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11835 : BoxMarginAt BoxTrial.VBox11835.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11835.whole_ok BoxTrial.VBox11835.node_checks (by decide +kernel)
theorem marginK_11835 : BoxMarginAt BoxTrial.VBox11835.target (floorOfK 4000 11835 BoxTrial.VBox11835.target) :=
  boxMarginAt_mono marginAt_11835 (by decide +kernel)
open private BoxTrial.VBox11837.whole_ok BoxTrial.VBox11837.node_checks BoxTrial.VBox11837.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11837
/-- archive line 11837: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11837 : BoxMarginAt BoxTrial.VBox11837.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11837.whole_ok BoxTrial.VBox11837.node_checks (by decide +kernel)
theorem marginK_11837 : BoxMarginAt BoxTrial.VBox11837.target (floorOfK 4000 11837 BoxTrial.VBox11837.target) :=
  boxMarginAt_mono marginAt_11837 (by decide +kernel)
open private BoxTrial.VBox11838.whole_ok BoxTrial.VBox11838.node_checks BoxTrial.VBox11838.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11838
/-- archive line 11838: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11838 : BoxMarginAt BoxTrial.VBox11838.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11838.whole_ok BoxTrial.VBox11838.node_checks (by decide +kernel)
theorem marginK_11838 : BoxMarginAt BoxTrial.VBox11838.target (floorOfK 4000 11838 BoxTrial.VBox11838.target) :=
  boxMarginAt_mono marginAt_11838 (by decide +kernel)
open private BoxTrial.VBox11842.whole_ok BoxTrial.VBox11842.node_checks BoxTrial.VBox11842.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11842
/-- archive line 11842: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11842 : BoxMarginAt BoxTrial.VBox11842.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11842.whole_ok BoxTrial.VBox11842.node_checks (by decide +kernel)
theorem marginK_11842 : BoxMarginAt BoxTrial.VBox11842.target (floorOfK 4000 11842 BoxTrial.VBox11842.target) :=
  boxMarginAt_mono marginAt_11842 (by decide +kernel)
open private BoxTrial.VBox11843.whole_ok BoxTrial.VBox11843.node_checks BoxTrial.VBox11843.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11843
/-- archive line 11843: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11843 : BoxMarginAt BoxTrial.VBox11843.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11843.whole_ok BoxTrial.VBox11843.node_checks (by decide +kernel)
theorem marginK_11843 : BoxMarginAt BoxTrial.VBox11843.target (floorOfK 4000 11843 BoxTrial.VBox11843.target) :=
  boxMarginAt_mono marginAt_11843 (by decide +kernel)
open private BoxTrial.VBox11845.whole_ok BoxTrial.VBox11845.node_checks BoxTrial.VBox11845.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11845
/-- archive line 11845: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11845 : BoxMarginAt BoxTrial.VBox11845.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11845.whole_ok BoxTrial.VBox11845.node_checks (by decide +kernel)
theorem marginK_11845 : BoxMarginAt BoxTrial.VBox11845.target (floorOfK 4000 11845 BoxTrial.VBox11845.target) :=
  boxMarginAt_mono marginAt_11845 (by decide +kernel)
open private BoxTrial.VBox11846.whole_ok BoxTrial.VBox11846.node_checks BoxTrial.VBox11846.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11846
/-- archive line 11846: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11846 : BoxMarginAt BoxTrial.VBox11846.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11846.whole_ok BoxTrial.VBox11846.node_checks (by decide +kernel)
theorem marginK_11846 : BoxMarginAt BoxTrial.VBox11846.target (floorOfK 4000 11846 BoxTrial.VBox11846.target) :=
  boxMarginAt_mono marginAt_11846 (by decide +kernel)
open private BoxTrial.VBox11849.whole_ok BoxTrial.VBox11849.node_checks BoxTrial.VBox11849.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11849
/-- archive line 11849: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11849 : BoxMarginAt BoxTrial.VBox11849.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11849.whole_ok BoxTrial.VBox11849.node_checks (by decide +kernel)
theorem marginK_11849 : BoxMarginAt BoxTrial.VBox11849.target (floorOfK 4000 11849 BoxTrial.VBox11849.target) :=
  boxMarginAt_mono marginAt_11849 (by decide +kernel)
open private BoxTrial.VBox11850.whole_ok BoxTrial.VBox11850.node_checks BoxTrial.VBox11850.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11850
/-- archive line 11850: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11850 : BoxMarginAt BoxTrial.VBox11850.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11850.whole_ok BoxTrial.VBox11850.node_checks (by decide +kernel)
theorem marginK_11850 : BoxMarginAt BoxTrial.VBox11850.target (floorOfK 4000 11850 BoxTrial.VBox11850.target) :=
  boxMarginAt_mono marginAt_11850 (by decide +kernel)
open private BoxTrial.VBox11852.whole_ok BoxTrial.VBox11852.node_checks BoxTrial.VBox11852.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11852
/-- archive line 11852: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11852 : BoxMarginAt BoxTrial.VBox11852.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11852.whole_ok BoxTrial.VBox11852.node_checks (by decide +kernel)
theorem marginK_11852 : BoxMarginAt BoxTrial.VBox11852.target (floorOfK 4000 11852 BoxTrial.VBox11852.target) :=
  boxMarginAt_mono marginAt_11852 (by decide +kernel)
open private BoxTrial.VBox11853.whole_ok BoxTrial.VBox11853.node_checks BoxTrial.VBox11853.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11853
/-- archive line 11853: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11853 : BoxMarginAt BoxTrial.VBox11853.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11853.whole_ok BoxTrial.VBox11853.node_checks (by decide +kernel)
theorem marginK_11853 : BoxMarginAt BoxTrial.VBox11853.target (floorOfK 4000 11853 BoxTrial.VBox11853.target) :=
  boxMarginAt_mono marginAt_11853 (by decide +kernel)
open private BoxTrial.VBox11859.whole_ok BoxTrial.VBox11859.node_checks BoxTrial.VBox11859.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11859
/-- archive line 11859: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11859 : BoxMarginAt BoxTrial.VBox11859.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11859.whole_ok BoxTrial.VBox11859.node_checks (by decide +kernel)
theorem marginK_11859 : BoxMarginAt BoxTrial.VBox11859.target (floorOfK 4000 11859 BoxTrial.VBox11859.target) :=
  boxMarginAt_mono marginAt_11859 (by decide +kernel)
open private BoxTrial.VBox11862.whole_ok BoxTrial.VBox11862.node_checks BoxTrial.VBox11862.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11862
/-- archive line 11862: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11862 : BoxMarginAt BoxTrial.VBox11862.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11862.whole_ok BoxTrial.VBox11862.node_checks (by decide +kernel)
theorem marginK_11862 : BoxMarginAt BoxTrial.VBox11862.target (floorOfK 4000 11862 BoxTrial.VBox11862.target) :=
  boxMarginAt_mono marginAt_11862 (by decide +kernel)
open private BoxTrial.VBox11865.whole_ok BoxTrial.VBox11865.node_checks BoxTrial.VBox11865.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11865
/-- archive line 11865: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11865 : BoxMarginAt BoxTrial.VBox11865.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11865.whole_ok BoxTrial.VBox11865.node_checks (by decide +kernel)
theorem marginK_11865 : BoxMarginAt BoxTrial.VBox11865.target (floorOfK 4000 11865 BoxTrial.VBox11865.target) :=
  boxMarginAt_mono marginAt_11865 (by decide +kernel)
open private BoxTrial.VBox11866.whole_ok BoxTrial.VBox11866.node_checks BoxTrial.VBox11866.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11866
/-- archive line 11866: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11866 : BoxMarginAt BoxTrial.VBox11866.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11866.whole_ok BoxTrial.VBox11866.node_checks (by decide +kernel)
theorem marginK_11866 : BoxMarginAt BoxTrial.VBox11866.target (floorOfK 4000 11866 BoxTrial.VBox11866.target) :=
  boxMarginAt_mono marginAt_11866 (by decide +kernel)
open private BoxTrial.VBox11868.whole_ok BoxTrial.VBox11868.node_checks BoxTrial.VBox11868.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11868
/-- archive line 11868: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11868 : BoxMarginAt BoxTrial.VBox11868.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11868.whole_ok BoxTrial.VBox11868.node_checks (by decide +kernel)
theorem marginK_11868 : BoxMarginAt BoxTrial.VBox11868.target (floorOfK 4000 11868 BoxTrial.VBox11868.target) :=
  boxMarginAt_mono marginAt_11868 (by decide +kernel)
open private BoxTrial.VBox11869.whole_ok BoxTrial.VBox11869.node_checks BoxTrial.VBox11869.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11869
/-- archive line 11869: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11869 : BoxMarginAt BoxTrial.VBox11869.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11869.whole_ok BoxTrial.VBox11869.node_checks (by decide +kernel)
theorem marginK_11869 : BoxMarginAt BoxTrial.VBox11869.target (floorOfK 4000 11869 BoxTrial.VBox11869.target) :=
  boxMarginAt_mono marginAt_11869 (by decide +kernel)
open private BoxTrial.VBox11873.whole_ok BoxTrial.VBox11873.node_checks BoxTrial.VBox11873.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11873
/-- archive line 11873: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11873 : BoxMarginAt BoxTrial.VBox11873.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox11873.whole_ok BoxTrial.VBox11873.node_checks (by decide +kernel)
theorem marginK_11873 : BoxMarginAt BoxTrial.VBox11873.target (floorOfK 4000 11873 BoxTrial.VBox11873.target) :=
  boxMarginAt_mono marginAt_11873 (by decide +kernel)
open private BoxTrial.VBox11875.whole_ok BoxTrial.VBox11875.node_checks BoxTrial.VBox11875.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11875
/-- archive line 11875: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11875 : BoxMarginAt BoxTrial.VBox11875.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11875.whole_ok BoxTrial.VBox11875.node_checks (by decide +kernel)
theorem marginK_11875 : BoxMarginAt BoxTrial.VBox11875.target (floorOfK 4000 11875 BoxTrial.VBox11875.target) :=
  boxMarginAt_mono marginAt_11875 (by decide +kernel)
open private BoxTrial.VBox11876.whole_ok BoxTrial.VBox11876.node_checks BoxTrial.VBox11876.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11876
/-- archive line 11876: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11876 : BoxMarginAt BoxTrial.VBox11876.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11876.whole_ok BoxTrial.VBox11876.node_checks (by decide +kernel)
theorem marginK_11876 : BoxMarginAt BoxTrial.VBox11876.target (floorOfK 4000 11876 BoxTrial.VBox11876.target) :=
  boxMarginAt_mono marginAt_11876 (by decide +kernel)
end BoxTrial.VAt_c079
