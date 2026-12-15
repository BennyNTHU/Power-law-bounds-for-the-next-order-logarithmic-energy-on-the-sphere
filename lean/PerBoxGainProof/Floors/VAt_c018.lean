import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2654
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2658
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2659
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2661
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2667
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2668
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2670
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2674
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2675
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2677
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2686
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2734
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2738
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2739
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2742
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2769
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2774
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2775
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2778
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2781
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2782
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2784
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2785
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2793
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2795
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2796
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2799
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2800
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2802
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2803
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2807
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2808
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2810
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2811
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2814
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2815
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2817
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2818
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2823
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2824
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2826
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2827
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2830
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2831
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2833
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2834
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2838
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2839
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2841
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2844
namespace BoxTrial.VAt_c018
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox2654.whole_ok BoxTrial.VBox2654.node_checks BoxTrial.VBox2654.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2654
/-- archive line 2654: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2654 : BoxMarginAt BoxTrial.VBox2654.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2654.whole_ok BoxTrial.VBox2654.node_checks (by decide +kernel)
theorem marginK_2654 : BoxMarginAt BoxTrial.VBox2654.target (floorOfK 4000 2654 BoxTrial.VBox2654.target) :=
  boxMarginAt_mono marginAt_2654 (by decide +kernel)
open private BoxTrial.VBox2658.whole_ok BoxTrial.VBox2658.node_checks BoxTrial.VBox2658.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2658
/-- archive line 2658: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2658 : BoxMarginAt BoxTrial.VBox2658.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2658.whole_ok BoxTrial.VBox2658.node_checks (by decide +kernel)
theorem marginK_2658 : BoxMarginAt BoxTrial.VBox2658.target (floorOfK 4000 2658 BoxTrial.VBox2658.target) :=
  boxMarginAt_mono marginAt_2658 (by decide +kernel)
open private BoxTrial.VBox2659.whole_ok BoxTrial.VBox2659.node_checks BoxTrial.VBox2659.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2659
/-- archive line 2659: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2659 : BoxMarginAt BoxTrial.VBox2659.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox2659.whole_ok BoxTrial.VBox2659.node_checks (by decide +kernel)
theorem marginK_2659 : BoxMarginAt BoxTrial.VBox2659.target (floorOfK 4000 2659 BoxTrial.VBox2659.target) :=
  boxMarginAt_mono marginAt_2659 (by decide +kernel)
open private BoxTrial.VBox2661.whole_ok BoxTrial.VBox2661.node_checks BoxTrial.VBox2661.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2661
/-- archive line 2661: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2661 : BoxMarginAt BoxTrial.VBox2661.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2661.whole_ok BoxTrial.VBox2661.node_checks (by decide +kernel)
theorem marginK_2661 : BoxMarginAt BoxTrial.VBox2661.target (floorOfK 4000 2661 BoxTrial.VBox2661.target) :=
  boxMarginAt_mono marginAt_2661 (by decide +kernel)
open private BoxTrial.VBox2667.whole_ok BoxTrial.VBox2667.node_checks BoxTrial.VBox2667.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2667
/-- archive line 2667: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2667 : BoxMarginAt BoxTrial.VBox2667.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2667.whole_ok BoxTrial.VBox2667.node_checks (by decide +kernel)
theorem marginK_2667 : BoxMarginAt BoxTrial.VBox2667.target (floorOfK 4000 2667 BoxTrial.VBox2667.target) :=
  boxMarginAt_mono marginAt_2667 (by decide +kernel)
open private BoxTrial.VBox2668.whole_ok BoxTrial.VBox2668.node_checks BoxTrial.VBox2668.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2668
/-- archive line 2668: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2668 : BoxMarginAt BoxTrial.VBox2668.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2668.whole_ok BoxTrial.VBox2668.node_checks (by decide +kernel)
theorem marginK_2668 : BoxMarginAt BoxTrial.VBox2668.target (floorOfK 4000 2668 BoxTrial.VBox2668.target) :=
  boxMarginAt_mono marginAt_2668 (by decide +kernel)
open private BoxTrial.VBox2670.whole_ok BoxTrial.VBox2670.node_checks BoxTrial.VBox2670.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2670
/-- archive line 2670: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2670 : BoxMarginAt BoxTrial.VBox2670.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2670.whole_ok BoxTrial.VBox2670.node_checks (by decide +kernel)
theorem marginK_2670 : BoxMarginAt BoxTrial.VBox2670.target (floorOfK 4000 2670 BoxTrial.VBox2670.target) :=
  boxMarginAt_mono marginAt_2670 (by decide +kernel)
open private BoxTrial.VBox2674.whole_ok BoxTrial.VBox2674.node_checks BoxTrial.VBox2674.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2674
/-- archive line 2674: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2674 : BoxMarginAt BoxTrial.VBox2674.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2674.whole_ok BoxTrial.VBox2674.node_checks (by decide +kernel)
theorem marginK_2674 : BoxMarginAt BoxTrial.VBox2674.target (floorOfK 4000 2674 BoxTrial.VBox2674.target) :=
  boxMarginAt_mono marginAt_2674 (by decide +kernel)
open private BoxTrial.VBox2675.whole_ok BoxTrial.VBox2675.node_checks BoxTrial.VBox2675.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2675
/-- archive line 2675: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2675 : BoxMarginAt BoxTrial.VBox2675.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2675.whole_ok BoxTrial.VBox2675.node_checks (by decide +kernel)
theorem marginK_2675 : BoxMarginAt BoxTrial.VBox2675.target (floorOfK 4000 2675 BoxTrial.VBox2675.target) :=
  boxMarginAt_mono marginAt_2675 (by decide +kernel)
open private BoxTrial.VBox2677.whole_ok BoxTrial.VBox2677.node_checks BoxTrial.VBox2677.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2677
/-- archive line 2677: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2677 : BoxMarginAt BoxTrial.VBox2677.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox2677.whole_ok BoxTrial.VBox2677.node_checks (by decide +kernel)
theorem marginK_2677 : BoxMarginAt BoxTrial.VBox2677.target (floorOfK 4000 2677 BoxTrial.VBox2677.target) :=
  boxMarginAt_mono marginAt_2677 (by decide +kernel)
open private BoxTrial.VBox2686.whole_ok BoxTrial.VBox2686.node_checks BoxTrial.VBox2686.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2686
/-- archive line 2686: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2686 : BoxMarginAt BoxTrial.VBox2686.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2686.whole_ok BoxTrial.VBox2686.node_checks (by decide +kernel)
theorem marginK_2686 : BoxMarginAt BoxTrial.VBox2686.target (floorOfK 4000 2686 BoxTrial.VBox2686.target) :=
  boxMarginAt_mono marginAt_2686 (by decide +kernel)
open private BoxTrial.VBox2734.whole_ok BoxTrial.VBox2734.node_checks BoxTrial.VBox2734.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2734
/-- archive line 2734: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2734 : BoxMarginAt BoxTrial.VBox2734.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2734.whole_ok BoxTrial.VBox2734.node_checks (by decide +kernel)
theorem marginK_2734 : BoxMarginAt BoxTrial.VBox2734.target (floorOfK 4000 2734 BoxTrial.VBox2734.target) :=
  boxMarginAt_mono marginAt_2734 (by decide +kernel)
open private BoxTrial.VBox2738.whole_ok BoxTrial.VBox2738.node_checks BoxTrial.VBox2738.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2738
/-- archive line 2738: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2738 : BoxMarginAt BoxTrial.VBox2738.target (93/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2738.whole_ok BoxTrial.VBox2738.node_checks (by decide +kernel)
theorem marginK_2738 : BoxMarginAt BoxTrial.VBox2738.target (floorOfK 4000 2738 BoxTrial.VBox2738.target) :=
  boxMarginAt_mono marginAt_2738 (by decide +kernel)
open private BoxTrial.VBox2739.whole_ok BoxTrial.VBox2739.node_checks BoxTrial.VBox2739.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2739
/-- archive line 2739: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2739 : BoxMarginAt BoxTrial.VBox2739.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2739.whole_ok BoxTrial.VBox2739.node_checks (by decide +kernel)
theorem marginK_2739 : BoxMarginAt BoxTrial.VBox2739.target (floorOfK 4000 2739 BoxTrial.VBox2739.target) :=
  boxMarginAt_mono marginAt_2739 (by decide +kernel)
open private BoxTrial.VBox2742.whole_ok BoxTrial.VBox2742.node_checks BoxTrial.VBox2742.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2742
/-- archive line 2742: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2742 : BoxMarginAt BoxTrial.VBox2742.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2742.whole_ok BoxTrial.VBox2742.node_checks (by decide +kernel)
theorem marginK_2742 : BoxMarginAt BoxTrial.VBox2742.target (floorOfK 4000 2742 BoxTrial.VBox2742.target) :=
  boxMarginAt_mono marginAt_2742 (by decide +kernel)
open private BoxTrial.VBox2769.whole_ok BoxTrial.VBox2769.node_checks BoxTrial.VBox2769.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2769
/-- archive line 2769: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2769 : BoxMarginAt BoxTrial.VBox2769.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2769.whole_ok BoxTrial.VBox2769.node_checks (by decide +kernel)
theorem marginK_2769 : BoxMarginAt BoxTrial.VBox2769.target (floorOfK 4000 2769 BoxTrial.VBox2769.target) :=
  boxMarginAt_mono marginAt_2769 (by decide +kernel)
open private BoxTrial.VBox2774.whole_ok BoxTrial.VBox2774.node_checks BoxTrial.VBox2774.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2774
/-- archive line 2774: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2774 : BoxMarginAt BoxTrial.VBox2774.target (39/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2774.whole_ok BoxTrial.VBox2774.node_checks (by decide +kernel)
theorem marginK_2774 : BoxMarginAt BoxTrial.VBox2774.target (floorOfK 4000 2774 BoxTrial.VBox2774.target) :=
  boxMarginAt_mono marginAt_2774 (by decide +kernel)
open private BoxTrial.VBox2775.whole_ok BoxTrial.VBox2775.node_checks BoxTrial.VBox2775.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2775
/-- archive line 2775: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2775 : BoxMarginAt BoxTrial.VBox2775.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2775.whole_ok BoxTrial.VBox2775.node_checks (by decide +kernel)
theorem marginK_2775 : BoxMarginAt BoxTrial.VBox2775.target (floorOfK 4000 2775 BoxTrial.VBox2775.target) :=
  boxMarginAt_mono marginAt_2775 (by decide +kernel)
open private BoxTrial.VBox2778.whole_ok BoxTrial.VBox2778.node_checks BoxTrial.VBox2778.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2778
/-- archive line 2778: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2778 : BoxMarginAt BoxTrial.VBox2778.target (43/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2778.whole_ok BoxTrial.VBox2778.node_checks (by decide +kernel)
theorem marginK_2778 : BoxMarginAt BoxTrial.VBox2778.target (floorOfK 4000 2778 BoxTrial.VBox2778.target) :=
  boxMarginAt_mono marginAt_2778 (by decide +kernel)
open private BoxTrial.VBox2781.whole_ok BoxTrial.VBox2781.node_checks BoxTrial.VBox2781.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2781
/-- archive line 2781: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2781 : BoxMarginAt BoxTrial.VBox2781.target (4/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox2781.whole_ok BoxTrial.VBox2781.node_checks (by decide +kernel)
theorem marginK_2781 : BoxMarginAt BoxTrial.VBox2781.target (floorOfK 4000 2781 BoxTrial.VBox2781.target) :=
  boxMarginAt_mono marginAt_2781 (by decide +kernel)
open private BoxTrial.VBox2782.whole_ok BoxTrial.VBox2782.node_checks BoxTrial.VBox2782.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2782
/-- archive line 2782: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2782 : BoxMarginAt BoxTrial.VBox2782.target (87/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2782.whole_ok BoxTrial.VBox2782.node_checks (by decide +kernel)
theorem marginK_2782 : BoxMarginAt BoxTrial.VBox2782.target (floorOfK 4000 2782 BoxTrial.VBox2782.target) :=
  boxMarginAt_mono marginAt_2782 (by decide +kernel)
open private BoxTrial.VBox2784.whole_ok BoxTrial.VBox2784.node_checks BoxTrial.VBox2784.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2784
/-- archive line 2784: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2784 : BoxMarginAt BoxTrial.VBox2784.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2784.whole_ok BoxTrial.VBox2784.node_checks (by decide +kernel)
theorem marginK_2784 : BoxMarginAt BoxTrial.VBox2784.target (floorOfK 4000 2784 BoxTrial.VBox2784.target) :=
  boxMarginAt_mono marginAt_2784 (by decide +kernel)
open private BoxTrial.VBox2785.whole_ok BoxTrial.VBox2785.node_checks BoxTrial.VBox2785.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2785
/-- archive line 2785: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2785 : BoxMarginAt BoxTrial.VBox2785.target (17/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2785.whole_ok BoxTrial.VBox2785.node_checks (by decide +kernel)
theorem marginK_2785 : BoxMarginAt BoxTrial.VBox2785.target (floorOfK 4000 2785 BoxTrial.VBox2785.target) :=
  boxMarginAt_mono marginAt_2785 (by decide +kernel)
open private BoxTrial.VBox2793.whole_ok BoxTrial.VBox2793.node_checks BoxTrial.VBox2793.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2793
/-- archive line 2793: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2793 : BoxMarginAt BoxTrial.VBox2793.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2793.whole_ok BoxTrial.VBox2793.node_checks (by decide +kernel)
theorem marginK_2793 : BoxMarginAt BoxTrial.VBox2793.target (floorOfK 4000 2793 BoxTrial.VBox2793.target) :=
  boxMarginAt_mono marginAt_2793 (by decide +kernel)
open private BoxTrial.VBox2795.whole_ok BoxTrial.VBox2795.node_checks BoxTrial.VBox2795.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2795
/-- archive line 2795: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2795 : BoxMarginAt BoxTrial.VBox2795.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox2795.whole_ok BoxTrial.VBox2795.node_checks (by decide +kernel)
theorem marginK_2795 : BoxMarginAt BoxTrial.VBox2795.target (floorOfK 4000 2795 BoxTrial.VBox2795.target) :=
  boxMarginAt_mono marginAt_2795 (by decide +kernel)
open private BoxTrial.VBox2796.whole_ok BoxTrial.VBox2796.node_checks BoxTrial.VBox2796.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2796
/-- archive line 2796: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2796 : BoxMarginAt BoxTrial.VBox2796.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2796.whole_ok BoxTrial.VBox2796.node_checks (by decide +kernel)
theorem marginK_2796 : BoxMarginAt BoxTrial.VBox2796.target (floorOfK 4000 2796 BoxTrial.VBox2796.target) :=
  boxMarginAt_mono marginAt_2796 (by decide +kernel)
open private BoxTrial.VBox2799.whole_ok BoxTrial.VBox2799.node_checks BoxTrial.VBox2799.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2799
/-- archive line 2799: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2799 : BoxMarginAt BoxTrial.VBox2799.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2799.whole_ok BoxTrial.VBox2799.node_checks (by decide +kernel)
theorem marginK_2799 : BoxMarginAt BoxTrial.VBox2799.target (floorOfK 4000 2799 BoxTrial.VBox2799.target) :=
  boxMarginAt_mono marginAt_2799 (by decide +kernel)
open private BoxTrial.VBox2800.whole_ok BoxTrial.VBox2800.node_checks BoxTrial.VBox2800.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2800
/-- archive line 2800: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2800 : BoxMarginAt BoxTrial.VBox2800.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox2800.whole_ok BoxTrial.VBox2800.node_checks (by decide +kernel)
theorem marginK_2800 : BoxMarginAt BoxTrial.VBox2800.target (floorOfK 4000 2800 BoxTrial.VBox2800.target) :=
  boxMarginAt_mono marginAt_2800 (by decide +kernel)
open private BoxTrial.VBox2802.whole_ok BoxTrial.VBox2802.node_checks BoxTrial.VBox2802.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2802
/-- archive line 2802: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2802 : BoxMarginAt BoxTrial.VBox2802.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2802.whole_ok BoxTrial.VBox2802.node_checks (by decide +kernel)
theorem marginK_2802 : BoxMarginAt BoxTrial.VBox2802.target (floorOfK 4000 2802 BoxTrial.VBox2802.target) :=
  boxMarginAt_mono marginAt_2802 (by decide +kernel)
open private BoxTrial.VBox2803.whole_ok BoxTrial.VBox2803.node_checks BoxTrial.VBox2803.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2803
/-- archive line 2803: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2803 : BoxMarginAt BoxTrial.VBox2803.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2803.whole_ok BoxTrial.VBox2803.node_checks (by decide +kernel)
theorem marginK_2803 : BoxMarginAt BoxTrial.VBox2803.target (floorOfK 4000 2803 BoxTrial.VBox2803.target) :=
  boxMarginAt_mono marginAt_2803 (by decide +kernel)
open private BoxTrial.VBox2807.whole_ok BoxTrial.VBox2807.node_checks BoxTrial.VBox2807.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2807
/-- archive line 2807: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2807 : BoxMarginAt BoxTrial.VBox2807.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2807.whole_ok BoxTrial.VBox2807.node_checks (by decide +kernel)
theorem marginK_2807 : BoxMarginAt BoxTrial.VBox2807.target (floorOfK 4000 2807 BoxTrial.VBox2807.target) :=
  boxMarginAt_mono marginAt_2807 (by decide +kernel)
open private BoxTrial.VBox2808.whole_ok BoxTrial.VBox2808.node_checks BoxTrial.VBox2808.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2808
/-- archive line 2808: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2808 : BoxMarginAt BoxTrial.VBox2808.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2808.whole_ok BoxTrial.VBox2808.node_checks (by decide +kernel)
theorem marginK_2808 : BoxMarginAt BoxTrial.VBox2808.target (floorOfK 4000 2808 BoxTrial.VBox2808.target) :=
  boxMarginAt_mono marginAt_2808 (by decide +kernel)
open private BoxTrial.VBox2810.whole_ok BoxTrial.VBox2810.node_checks BoxTrial.VBox2810.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2810
/-- archive line 2810: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2810 : BoxMarginAt BoxTrial.VBox2810.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2810.whole_ok BoxTrial.VBox2810.node_checks (by decide +kernel)
theorem marginK_2810 : BoxMarginAt BoxTrial.VBox2810.target (floorOfK 4000 2810 BoxTrial.VBox2810.target) :=
  boxMarginAt_mono marginAt_2810 (by decide +kernel)
open private BoxTrial.VBox2811.whole_ok BoxTrial.VBox2811.node_checks BoxTrial.VBox2811.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2811
/-- archive line 2811: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2811 : BoxMarginAt BoxTrial.VBox2811.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2811.whole_ok BoxTrial.VBox2811.node_checks (by decide +kernel)
theorem marginK_2811 : BoxMarginAt BoxTrial.VBox2811.target (floorOfK 4000 2811 BoxTrial.VBox2811.target) :=
  boxMarginAt_mono marginAt_2811 (by decide +kernel)
open private BoxTrial.VBox2814.whole_ok BoxTrial.VBox2814.node_checks BoxTrial.VBox2814.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2814
/-- archive line 2814: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2814 : BoxMarginAt BoxTrial.VBox2814.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox2814.whole_ok BoxTrial.VBox2814.node_checks (by decide +kernel)
theorem marginK_2814 : BoxMarginAt BoxTrial.VBox2814.target (floorOfK 4000 2814 BoxTrial.VBox2814.target) :=
  boxMarginAt_mono marginAt_2814 (by decide +kernel)
open private BoxTrial.VBox2815.whole_ok BoxTrial.VBox2815.node_checks BoxTrial.VBox2815.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2815
/-- archive line 2815: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2815 : BoxMarginAt BoxTrial.VBox2815.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2815.whole_ok BoxTrial.VBox2815.node_checks (by decide +kernel)
theorem marginK_2815 : BoxMarginAt BoxTrial.VBox2815.target (floorOfK 4000 2815 BoxTrial.VBox2815.target) :=
  boxMarginAt_mono marginAt_2815 (by decide +kernel)
open private BoxTrial.VBox2817.whole_ok BoxTrial.VBox2817.node_checks BoxTrial.VBox2817.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2817
/-- archive line 2817: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2817 : BoxMarginAt BoxTrial.VBox2817.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox2817.whole_ok BoxTrial.VBox2817.node_checks (by decide +kernel)
theorem marginK_2817 : BoxMarginAt BoxTrial.VBox2817.target (floorOfK 4000 2817 BoxTrial.VBox2817.target) :=
  boxMarginAt_mono marginAt_2817 (by decide +kernel)
open private BoxTrial.VBox2818.whole_ok BoxTrial.VBox2818.node_checks BoxTrial.VBox2818.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2818
/-- archive line 2818: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2818 : BoxMarginAt BoxTrial.VBox2818.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2818.whole_ok BoxTrial.VBox2818.node_checks (by decide +kernel)
theorem marginK_2818 : BoxMarginAt BoxTrial.VBox2818.target (floorOfK 4000 2818 BoxTrial.VBox2818.target) :=
  boxMarginAt_mono marginAt_2818 (by decide +kernel)
open private BoxTrial.VBox2823.whole_ok BoxTrial.VBox2823.node_checks BoxTrial.VBox2823.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2823
/-- archive line 2823: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2823 : BoxMarginAt BoxTrial.VBox2823.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2823.whole_ok BoxTrial.VBox2823.node_checks (by decide +kernel)
theorem marginK_2823 : BoxMarginAt BoxTrial.VBox2823.target (floorOfK 4000 2823 BoxTrial.VBox2823.target) :=
  boxMarginAt_mono marginAt_2823 (by decide +kernel)
open private BoxTrial.VBox2824.whole_ok BoxTrial.VBox2824.node_checks BoxTrial.VBox2824.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2824
/-- archive line 2824: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2824 : BoxMarginAt BoxTrial.VBox2824.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox2824.whole_ok BoxTrial.VBox2824.node_checks (by decide +kernel)
theorem marginK_2824 : BoxMarginAt BoxTrial.VBox2824.target (floorOfK 4000 2824 BoxTrial.VBox2824.target) :=
  boxMarginAt_mono marginAt_2824 (by decide +kernel)
open private BoxTrial.VBox2826.whole_ok BoxTrial.VBox2826.node_checks BoxTrial.VBox2826.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2826
/-- archive line 2826: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2826 : BoxMarginAt BoxTrial.VBox2826.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox2826.whole_ok BoxTrial.VBox2826.node_checks (by decide +kernel)
theorem marginK_2826 : BoxMarginAt BoxTrial.VBox2826.target (floorOfK 4000 2826 BoxTrial.VBox2826.target) :=
  boxMarginAt_mono marginAt_2826 (by decide +kernel)
open private BoxTrial.VBox2827.whole_ok BoxTrial.VBox2827.node_checks BoxTrial.VBox2827.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2827
/-- archive line 2827: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2827 : BoxMarginAt BoxTrial.VBox2827.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2827.whole_ok BoxTrial.VBox2827.node_checks (by decide +kernel)
theorem marginK_2827 : BoxMarginAt BoxTrial.VBox2827.target (floorOfK 4000 2827 BoxTrial.VBox2827.target) :=
  boxMarginAt_mono marginAt_2827 (by decide +kernel)
open private BoxTrial.VBox2830.whole_ok BoxTrial.VBox2830.node_checks BoxTrial.VBox2830.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2830
/-- archive line 2830: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2830 : BoxMarginAt BoxTrial.VBox2830.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox2830.whole_ok BoxTrial.VBox2830.node_checks (by decide +kernel)
theorem marginK_2830 : BoxMarginAt BoxTrial.VBox2830.target (floorOfK 4000 2830 BoxTrial.VBox2830.target) :=
  boxMarginAt_mono marginAt_2830 (by decide +kernel)
open private BoxTrial.VBox2831.whole_ok BoxTrial.VBox2831.node_checks BoxTrial.VBox2831.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2831
/-- archive line 2831: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2831 : BoxMarginAt BoxTrial.VBox2831.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2831.whole_ok BoxTrial.VBox2831.node_checks (by decide +kernel)
theorem marginK_2831 : BoxMarginAt BoxTrial.VBox2831.target (floorOfK 4000 2831 BoxTrial.VBox2831.target) :=
  boxMarginAt_mono marginAt_2831 (by decide +kernel)
open private BoxTrial.VBox2833.whole_ok BoxTrial.VBox2833.node_checks BoxTrial.VBox2833.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2833
/-- archive line 2833: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2833 : BoxMarginAt BoxTrial.VBox2833.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2833.whole_ok BoxTrial.VBox2833.node_checks (by decide +kernel)
theorem marginK_2833 : BoxMarginAt BoxTrial.VBox2833.target (floorOfK 4000 2833 BoxTrial.VBox2833.target) :=
  boxMarginAt_mono marginAt_2833 (by decide +kernel)
open private BoxTrial.VBox2834.whole_ok BoxTrial.VBox2834.node_checks BoxTrial.VBox2834.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2834
/-- archive line 2834: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2834 : BoxMarginAt BoxTrial.VBox2834.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2834.whole_ok BoxTrial.VBox2834.node_checks (by decide +kernel)
theorem marginK_2834 : BoxMarginAt BoxTrial.VBox2834.target (floorOfK 4000 2834 BoxTrial.VBox2834.target) :=
  boxMarginAt_mono marginAt_2834 (by decide +kernel)
open private BoxTrial.VBox2838.whole_ok BoxTrial.VBox2838.node_checks BoxTrial.VBox2838.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2838
/-- archive line 2838: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2838 : BoxMarginAt BoxTrial.VBox2838.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2838.whole_ok BoxTrial.VBox2838.node_checks (by decide +kernel)
theorem marginK_2838 : BoxMarginAt BoxTrial.VBox2838.target (floorOfK 4000 2838 BoxTrial.VBox2838.target) :=
  boxMarginAt_mono marginAt_2838 (by decide +kernel)
open private BoxTrial.VBox2839.whole_ok BoxTrial.VBox2839.node_checks BoxTrial.VBox2839.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2839
/-- archive line 2839: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2839 : BoxMarginAt BoxTrial.VBox2839.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2839.whole_ok BoxTrial.VBox2839.node_checks (by decide +kernel)
theorem marginK_2839 : BoxMarginAt BoxTrial.VBox2839.target (floorOfK 4000 2839 BoxTrial.VBox2839.target) :=
  boxMarginAt_mono marginAt_2839 (by decide +kernel)
open private BoxTrial.VBox2841.whole_ok BoxTrial.VBox2841.node_checks BoxTrial.VBox2841.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2841
/-- archive line 2841: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2841 : BoxMarginAt BoxTrial.VBox2841.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2841.whole_ok BoxTrial.VBox2841.node_checks (by decide +kernel)
theorem marginK_2841 : BoxMarginAt BoxTrial.VBox2841.target (floorOfK 4000 2841 BoxTrial.VBox2841.target) :=
  boxMarginAt_mono marginAt_2841 (by decide +kernel)
open private BoxTrial.VBox2844.whole_ok BoxTrial.VBox2844.node_checks BoxTrial.VBox2844.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2844
/-- archive line 2844: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2844 : BoxMarginAt BoxTrial.VBox2844.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2844.whole_ok BoxTrial.VBox2844.node_checks (by decide +kernel)
theorem marginK_2844 : BoxMarginAt BoxTrial.VBox2844.target (floorOfK 4000 2844 BoxTrial.VBox2844.target) :=
  boxMarginAt_mono marginAt_2844 (by decide +kernel)
end BoxTrial.VAt_c018
