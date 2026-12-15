import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3731
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3733
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3734
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3737
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3738
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3740
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3741
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3745
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3746
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3748
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3749
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3753
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3754
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3756
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3757
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3760
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3761
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3763
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3764
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3769
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3770
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3772
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3773
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3776
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3778
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3779
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3781
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3783
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3784
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3788
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3790
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3791
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3793
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3795
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3796
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3800
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3801
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3803
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3804
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3807
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3808
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3810
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3811
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3824
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3831
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3832
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3836
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3837
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3841
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3843
namespace BoxTrial.VAt_c026
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox3731.whole_ok BoxTrial.VBox3731.node_checks BoxTrial.VBox3731.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3731
/-- archive line 3731: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3731 : BoxMarginAt BoxTrial.VBox3731.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3731.whole_ok BoxTrial.VBox3731.node_checks (by decide +kernel)
theorem marginK_3731 : BoxMarginAt BoxTrial.VBox3731.target (floorOfK 4000 3731 BoxTrial.VBox3731.target) :=
  boxMarginAt_mono marginAt_3731 (by decide +kernel)
open private BoxTrial.VBox3733.whole_ok BoxTrial.VBox3733.node_checks BoxTrial.VBox3733.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3733
/-- archive line 3733: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3733 : BoxMarginAt BoxTrial.VBox3733.target (31/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3733.whole_ok BoxTrial.VBox3733.node_checks (by decide +kernel)
theorem marginK_3733 : BoxMarginAt BoxTrial.VBox3733.target (floorOfK 4000 3733 BoxTrial.VBox3733.target) :=
  boxMarginAt_mono marginAt_3733 (by decide +kernel)
open private BoxTrial.VBox3734.whole_ok BoxTrial.VBox3734.node_checks BoxTrial.VBox3734.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3734
/-- archive line 3734: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3734 : BoxMarginAt BoxTrial.VBox3734.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3734.whole_ok BoxTrial.VBox3734.node_checks (by decide +kernel)
theorem marginK_3734 : BoxMarginAt BoxTrial.VBox3734.target (floorOfK 4000 3734 BoxTrial.VBox3734.target) :=
  boxMarginAt_mono marginAt_3734 (by decide +kernel)
open private BoxTrial.VBox3737.whole_ok BoxTrial.VBox3737.node_checks BoxTrial.VBox3737.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3737
/-- archive line 3737: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3737 : BoxMarginAt BoxTrial.VBox3737.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3737.whole_ok BoxTrial.VBox3737.node_checks (by decide +kernel)
theorem marginK_3737 : BoxMarginAt BoxTrial.VBox3737.target (floorOfK 4000 3737 BoxTrial.VBox3737.target) :=
  boxMarginAt_mono marginAt_3737 (by decide +kernel)
open private BoxTrial.VBox3738.whole_ok BoxTrial.VBox3738.node_checks BoxTrial.VBox3738.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3738
/-- archive line 3738: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3738 : BoxMarginAt BoxTrial.VBox3738.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3738.whole_ok BoxTrial.VBox3738.node_checks (by decide +kernel)
theorem marginK_3738 : BoxMarginAt BoxTrial.VBox3738.target (floorOfK 4000 3738 BoxTrial.VBox3738.target) :=
  boxMarginAt_mono marginAt_3738 (by decide +kernel)
open private BoxTrial.VBox3740.whole_ok BoxTrial.VBox3740.node_checks BoxTrial.VBox3740.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3740
/-- archive line 3740: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3740 : BoxMarginAt BoxTrial.VBox3740.target (7/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3740.whole_ok BoxTrial.VBox3740.node_checks (by decide +kernel)
theorem marginK_3740 : BoxMarginAt BoxTrial.VBox3740.target (floorOfK 4000 3740 BoxTrial.VBox3740.target) :=
  boxMarginAt_mono marginAt_3740 (by decide +kernel)
open private BoxTrial.VBox3741.whole_ok BoxTrial.VBox3741.node_checks BoxTrial.VBox3741.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3741
/-- archive line 3741: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3741 : BoxMarginAt BoxTrial.VBox3741.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox3741.whole_ok BoxTrial.VBox3741.node_checks (by decide +kernel)
theorem marginK_3741 : BoxMarginAt BoxTrial.VBox3741.target (floorOfK 4000 3741 BoxTrial.VBox3741.target) :=
  boxMarginAt_mono marginAt_3741 (by decide +kernel)
open private BoxTrial.VBox3745.whole_ok BoxTrial.VBox3745.node_checks BoxTrial.VBox3745.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3745
/-- archive line 3745: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3745 : BoxMarginAt BoxTrial.VBox3745.target (31/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3745.whole_ok BoxTrial.VBox3745.node_checks (by decide +kernel)
theorem marginK_3745 : BoxMarginAt BoxTrial.VBox3745.target (floorOfK 4000 3745 BoxTrial.VBox3745.target) :=
  boxMarginAt_mono marginAt_3745 (by decide +kernel)
open private BoxTrial.VBox3746.whole_ok BoxTrial.VBox3746.node_checks BoxTrial.VBox3746.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3746
/-- archive line 3746: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3746 : BoxMarginAt BoxTrial.VBox3746.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3746.whole_ok BoxTrial.VBox3746.node_checks (by decide +kernel)
theorem marginK_3746 : BoxMarginAt BoxTrial.VBox3746.target (floorOfK 4000 3746 BoxTrial.VBox3746.target) :=
  boxMarginAt_mono marginAt_3746 (by decide +kernel)
open private BoxTrial.VBox3748.whole_ok BoxTrial.VBox3748.node_checks BoxTrial.VBox3748.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3748
/-- archive line 3748: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3748 : BoxMarginAt BoxTrial.VBox3748.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3748.whole_ok BoxTrial.VBox3748.node_checks (by decide +kernel)
theorem marginK_3748 : BoxMarginAt BoxTrial.VBox3748.target (floorOfK 4000 3748 BoxTrial.VBox3748.target) :=
  boxMarginAt_mono marginAt_3748 (by decide +kernel)
open private BoxTrial.VBox3749.whole_ok BoxTrial.VBox3749.node_checks BoxTrial.VBox3749.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3749
/-- archive line 3749: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3749 : BoxMarginAt BoxTrial.VBox3749.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3749.whole_ok BoxTrial.VBox3749.node_checks (by decide +kernel)
theorem marginK_3749 : BoxMarginAt BoxTrial.VBox3749.target (floorOfK 4000 3749 BoxTrial.VBox3749.target) :=
  boxMarginAt_mono marginAt_3749 (by decide +kernel)
open private BoxTrial.VBox3753.whole_ok BoxTrial.VBox3753.node_checks BoxTrial.VBox3753.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3753
/-- archive line 3753: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3753 : BoxMarginAt BoxTrial.VBox3753.target (33/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3753.whole_ok BoxTrial.VBox3753.node_checks (by decide +kernel)
theorem marginK_3753 : BoxMarginAt BoxTrial.VBox3753.target (floorOfK 4000 3753 BoxTrial.VBox3753.target) :=
  boxMarginAt_mono marginAt_3753 (by decide +kernel)
open private BoxTrial.VBox3754.whole_ok BoxTrial.VBox3754.node_checks BoxTrial.VBox3754.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3754
/-- archive line 3754: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3754 : BoxMarginAt BoxTrial.VBox3754.target (33/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3754.whole_ok BoxTrial.VBox3754.node_checks (by decide +kernel)
theorem marginK_3754 : BoxMarginAt BoxTrial.VBox3754.target (floorOfK 4000 3754 BoxTrial.VBox3754.target) :=
  boxMarginAt_mono marginAt_3754 (by decide +kernel)
open private BoxTrial.VBox3756.whole_ok BoxTrial.VBox3756.node_checks BoxTrial.VBox3756.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3756
/-- archive line 3756: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3756 : BoxMarginAt BoxTrial.VBox3756.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3756.whole_ok BoxTrial.VBox3756.node_checks (by decide +kernel)
theorem marginK_3756 : BoxMarginAt BoxTrial.VBox3756.target (floorOfK 4000 3756 BoxTrial.VBox3756.target) :=
  boxMarginAt_mono marginAt_3756 (by decide +kernel)
open private BoxTrial.VBox3757.whole_ok BoxTrial.VBox3757.node_checks BoxTrial.VBox3757.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3757
/-- archive line 3757: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3757 : BoxMarginAt BoxTrial.VBox3757.target (63/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3757.whole_ok BoxTrial.VBox3757.node_checks (by decide +kernel)
theorem marginK_3757 : BoxMarginAt BoxTrial.VBox3757.target (floorOfK 4000 3757 BoxTrial.VBox3757.target) :=
  boxMarginAt_mono marginAt_3757 (by decide +kernel)
open private BoxTrial.VBox3760.whole_ok BoxTrial.VBox3760.node_checks BoxTrial.VBox3760.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3760
/-- archive line 3760: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3760 : BoxMarginAt BoxTrial.VBox3760.target (4/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox3760.whole_ok BoxTrial.VBox3760.node_checks (by decide +kernel)
theorem marginK_3760 : BoxMarginAt BoxTrial.VBox3760.target (floorOfK 4000 3760 BoxTrial.VBox3760.target) :=
  boxMarginAt_mono marginAt_3760 (by decide +kernel)
open private BoxTrial.VBox3761.whole_ok BoxTrial.VBox3761.node_checks BoxTrial.VBox3761.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3761
/-- archive line 3761: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3761 : BoxMarginAt BoxTrial.VBox3761.target (4/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox3761.whole_ok BoxTrial.VBox3761.node_checks (by decide +kernel)
theorem marginK_3761 : BoxMarginAt BoxTrial.VBox3761.target (floorOfK 4000 3761 BoxTrial.VBox3761.target) :=
  boxMarginAt_mono marginAt_3761 (by decide +kernel)
open private BoxTrial.VBox3763.whole_ok BoxTrial.VBox3763.node_checks BoxTrial.VBox3763.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3763
/-- archive line 3763: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3763 : BoxMarginAt BoxTrial.VBox3763.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3763.whole_ok BoxTrial.VBox3763.node_checks (by decide +kernel)
theorem marginK_3763 : BoxMarginAt BoxTrial.VBox3763.target (floorOfK 4000 3763 BoxTrial.VBox3763.target) :=
  boxMarginAt_mono marginAt_3763 (by decide +kernel)
open private BoxTrial.VBox3764.whole_ok BoxTrial.VBox3764.node_checks BoxTrial.VBox3764.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3764
/-- archive line 3764: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3764 : BoxMarginAt BoxTrial.VBox3764.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3764.whole_ok BoxTrial.VBox3764.node_checks (by decide +kernel)
theorem marginK_3764 : BoxMarginAt BoxTrial.VBox3764.target (floorOfK 4000 3764 BoxTrial.VBox3764.target) :=
  boxMarginAt_mono marginAt_3764 (by decide +kernel)
open private BoxTrial.VBox3769.whole_ok BoxTrial.VBox3769.node_checks BoxTrial.VBox3769.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3769
/-- archive line 3769: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3769 : BoxMarginAt BoxTrial.VBox3769.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3769.whole_ok BoxTrial.VBox3769.node_checks (by decide +kernel)
theorem marginK_3769 : BoxMarginAt BoxTrial.VBox3769.target (floorOfK 4000 3769 BoxTrial.VBox3769.target) :=
  boxMarginAt_mono marginAt_3769 (by decide +kernel)
open private BoxTrial.VBox3770.whole_ok BoxTrial.VBox3770.node_checks BoxTrial.VBox3770.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3770
/-- archive line 3770: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3770 : BoxMarginAt BoxTrial.VBox3770.target (53/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3770.whole_ok BoxTrial.VBox3770.node_checks (by decide +kernel)
theorem marginK_3770 : BoxMarginAt BoxTrial.VBox3770.target (floorOfK 4000 3770 BoxTrial.VBox3770.target) :=
  boxMarginAt_mono marginAt_3770 (by decide +kernel)
open private BoxTrial.VBox3772.whole_ok BoxTrial.VBox3772.node_checks BoxTrial.VBox3772.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3772
/-- archive line 3772: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3772 : BoxMarginAt BoxTrial.VBox3772.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3772.whole_ok BoxTrial.VBox3772.node_checks (by decide +kernel)
theorem marginK_3772 : BoxMarginAt BoxTrial.VBox3772.target (floorOfK 4000 3772 BoxTrial.VBox3772.target) :=
  boxMarginAt_mono marginAt_3772 (by decide +kernel)
open private BoxTrial.VBox3773.whole_ok BoxTrial.VBox3773.node_checks BoxTrial.VBox3773.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3773
/-- archive line 3773: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3773 : BoxMarginAt BoxTrial.VBox3773.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3773.whole_ok BoxTrial.VBox3773.node_checks (by decide +kernel)
theorem marginK_3773 : BoxMarginAt BoxTrial.VBox3773.target (floorOfK 4000 3773 BoxTrial.VBox3773.target) :=
  boxMarginAt_mono marginAt_3773 (by decide +kernel)
open private BoxTrial.VBox3776.whole_ok BoxTrial.VBox3776.node_checks BoxTrial.VBox3776.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3776
/-- archive line 3776: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3776 : BoxMarginAt BoxTrial.VBox3776.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3776.whole_ok BoxTrial.VBox3776.node_checks (by decide +kernel)
theorem marginK_3776 : BoxMarginAt BoxTrial.VBox3776.target (floorOfK 4000 3776 BoxTrial.VBox3776.target) :=
  boxMarginAt_mono marginAt_3776 (by decide +kernel)
open private BoxTrial.VBox3778.whole_ok BoxTrial.VBox3778.node_checks BoxTrial.VBox3778.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3778
/-- archive line 3778: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3778 : BoxMarginAt BoxTrial.VBox3778.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3778.whole_ok BoxTrial.VBox3778.node_checks (by decide +kernel)
theorem marginK_3778 : BoxMarginAt BoxTrial.VBox3778.target (floorOfK 4000 3778 BoxTrial.VBox3778.target) :=
  boxMarginAt_mono marginAt_3778 (by decide +kernel)
open private BoxTrial.VBox3779.whole_ok BoxTrial.VBox3779.node_checks BoxTrial.VBox3779.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3779
/-- archive line 3779: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3779 : BoxMarginAt BoxTrial.VBox3779.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3779.whole_ok BoxTrial.VBox3779.node_checks (by decide +kernel)
theorem marginK_3779 : BoxMarginAt BoxTrial.VBox3779.target (floorOfK 4000 3779 BoxTrial.VBox3779.target) :=
  boxMarginAt_mono marginAt_3779 (by decide +kernel)
open private BoxTrial.VBox3781.whole_ok BoxTrial.VBox3781.node_checks BoxTrial.VBox3781.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3781
/-- archive line 3781: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3781 : BoxMarginAt BoxTrial.VBox3781.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3781.whole_ok BoxTrial.VBox3781.node_checks (by decide +kernel)
theorem marginK_3781 : BoxMarginAt BoxTrial.VBox3781.target (floorOfK 4000 3781 BoxTrial.VBox3781.target) :=
  boxMarginAt_mono marginAt_3781 (by decide +kernel)
open private BoxTrial.VBox3783.whole_ok BoxTrial.VBox3783.node_checks BoxTrial.VBox3783.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3783
/-- archive line 3783: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3783 : BoxMarginAt BoxTrial.VBox3783.target (43/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3783.whole_ok BoxTrial.VBox3783.node_checks (by decide +kernel)
theorem marginK_3783 : BoxMarginAt BoxTrial.VBox3783.target (floorOfK 4000 3783 BoxTrial.VBox3783.target) :=
  boxMarginAt_mono marginAt_3783 (by decide +kernel)
open private BoxTrial.VBox3784.whole_ok BoxTrial.VBox3784.node_checks BoxTrial.VBox3784.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3784
/-- archive line 3784: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3784 : BoxMarginAt BoxTrial.VBox3784.target (11/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3784.whole_ok BoxTrial.VBox3784.node_checks (by decide +kernel)
theorem marginK_3784 : BoxMarginAt BoxTrial.VBox3784.target (floorOfK 4000 3784 BoxTrial.VBox3784.target) :=
  boxMarginAt_mono marginAt_3784 (by decide +kernel)
open private BoxTrial.VBox3788.whole_ok BoxTrial.VBox3788.node_checks BoxTrial.VBox3788.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3788
/-- archive line 3788: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3788 : BoxMarginAt BoxTrial.VBox3788.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3788.whole_ok BoxTrial.VBox3788.node_checks (by decide +kernel)
theorem marginK_3788 : BoxMarginAt BoxTrial.VBox3788.target (floorOfK 4000 3788 BoxTrial.VBox3788.target) :=
  boxMarginAt_mono marginAt_3788 (by decide +kernel)
open private BoxTrial.VBox3790.whole_ok BoxTrial.VBox3790.node_checks BoxTrial.VBox3790.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3790
/-- archive line 3790: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3790 : BoxMarginAt BoxTrial.VBox3790.target (3/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3790.whole_ok BoxTrial.VBox3790.node_checks (by decide +kernel)
theorem marginK_3790 : BoxMarginAt BoxTrial.VBox3790.target (floorOfK 4000 3790 BoxTrial.VBox3790.target) :=
  boxMarginAt_mono marginAt_3790 (by decide +kernel)
open private BoxTrial.VBox3791.whole_ok BoxTrial.VBox3791.node_checks BoxTrial.VBox3791.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3791
/-- archive line 3791: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3791 : BoxMarginAt BoxTrial.VBox3791.target (29/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3791.whole_ok BoxTrial.VBox3791.node_checks (by decide +kernel)
theorem marginK_3791 : BoxMarginAt BoxTrial.VBox3791.target (floorOfK 4000 3791 BoxTrial.VBox3791.target) :=
  boxMarginAt_mono marginAt_3791 (by decide +kernel)
open private BoxTrial.VBox3793.whole_ok BoxTrial.VBox3793.node_checks BoxTrial.VBox3793.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3793
/-- archive line 3793: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3793 : BoxMarginAt BoxTrial.VBox3793.target (43/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3793.whole_ok BoxTrial.VBox3793.node_checks (by decide +kernel)
theorem marginK_3793 : BoxMarginAt BoxTrial.VBox3793.target (floorOfK 4000 3793 BoxTrial.VBox3793.target) :=
  boxMarginAt_mono marginAt_3793 (by decide +kernel)
open private BoxTrial.VBox3795.whole_ok BoxTrial.VBox3795.node_checks BoxTrial.VBox3795.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3795
/-- archive line 3795: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3795 : BoxMarginAt BoxTrial.VBox3795.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3795.whole_ok BoxTrial.VBox3795.node_checks (by decide +kernel)
theorem marginK_3795 : BoxMarginAt BoxTrial.VBox3795.target (floorOfK 4000 3795 BoxTrial.VBox3795.target) :=
  boxMarginAt_mono marginAt_3795 (by decide +kernel)
open private BoxTrial.VBox3796.whole_ok BoxTrial.VBox3796.node_checks BoxTrial.VBox3796.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3796
/-- archive line 3796: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3796 : BoxMarginAt BoxTrial.VBox3796.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox3796.whole_ok BoxTrial.VBox3796.node_checks (by decide +kernel)
theorem marginK_3796 : BoxMarginAt BoxTrial.VBox3796.target (floorOfK 4000 3796 BoxTrial.VBox3796.target) :=
  boxMarginAt_mono marginAt_3796 (by decide +kernel)
open private BoxTrial.VBox3800.whole_ok BoxTrial.VBox3800.node_checks BoxTrial.VBox3800.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3800
/-- archive line 3800: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3800 : BoxMarginAt BoxTrial.VBox3800.target (7/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3800.whole_ok BoxTrial.VBox3800.node_checks (by decide +kernel)
theorem marginK_3800 : BoxMarginAt BoxTrial.VBox3800.target (floorOfK 4000 3800 BoxTrial.VBox3800.target) :=
  boxMarginAt_mono marginAt_3800 (by decide +kernel)
open private BoxTrial.VBox3801.whole_ok BoxTrial.VBox3801.node_checks BoxTrial.VBox3801.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3801
/-- archive line 3801: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3801 : BoxMarginAt BoxTrial.VBox3801.target (7/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3801.whole_ok BoxTrial.VBox3801.node_checks (by decide +kernel)
theorem marginK_3801 : BoxMarginAt BoxTrial.VBox3801.target (floorOfK 4000 3801 BoxTrial.VBox3801.target) :=
  boxMarginAt_mono marginAt_3801 (by decide +kernel)
open private BoxTrial.VBox3803.whole_ok BoxTrial.VBox3803.node_checks BoxTrial.VBox3803.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3803
/-- archive line 3803: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3803 : BoxMarginAt BoxTrial.VBox3803.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3803.whole_ok BoxTrial.VBox3803.node_checks (by decide +kernel)
theorem marginK_3803 : BoxMarginAt BoxTrial.VBox3803.target (floorOfK 4000 3803 BoxTrial.VBox3803.target) :=
  boxMarginAt_mono marginAt_3803 (by decide +kernel)
open private BoxTrial.VBox3804.whole_ok BoxTrial.VBox3804.node_checks BoxTrial.VBox3804.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3804
/-- archive line 3804: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3804 : BoxMarginAt BoxTrial.VBox3804.target (53/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3804.whole_ok BoxTrial.VBox3804.node_checks (by decide +kernel)
theorem marginK_3804 : BoxMarginAt BoxTrial.VBox3804.target (floorOfK 4000 3804 BoxTrial.VBox3804.target) :=
  boxMarginAt_mono marginAt_3804 (by decide +kernel)
open private BoxTrial.VBox3807.whole_ok BoxTrial.VBox3807.node_checks BoxTrial.VBox3807.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3807
/-- archive line 3807: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3807 : BoxMarginAt BoxTrial.VBox3807.target (3/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox3807.whole_ok BoxTrial.VBox3807.node_checks (by decide +kernel)
theorem marginK_3807 : BoxMarginAt BoxTrial.VBox3807.target (floorOfK 4000 3807 BoxTrial.VBox3807.target) :=
  boxMarginAt_mono marginAt_3807 (by decide +kernel)
open private BoxTrial.VBox3808.whole_ok BoxTrial.VBox3808.node_checks BoxTrial.VBox3808.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3808
/-- archive line 3808: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3808 : BoxMarginAt BoxTrial.VBox3808.target (3/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox3808.whole_ok BoxTrial.VBox3808.node_checks (by decide +kernel)
theorem marginK_3808 : BoxMarginAt BoxTrial.VBox3808.target (floorOfK 4000 3808 BoxTrial.VBox3808.target) :=
  boxMarginAt_mono marginAt_3808 (by decide +kernel)
open private BoxTrial.VBox3810.whole_ok BoxTrial.VBox3810.node_checks BoxTrial.VBox3810.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3810
/-- archive line 3810: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3810 : BoxMarginAt BoxTrial.VBox3810.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3810.whole_ok BoxTrial.VBox3810.node_checks (by decide +kernel)
theorem marginK_3810 : BoxMarginAt BoxTrial.VBox3810.target (floorOfK 4000 3810 BoxTrial.VBox3810.target) :=
  boxMarginAt_mono marginAt_3810 (by decide +kernel)
open private BoxTrial.VBox3811.whole_ok BoxTrial.VBox3811.node_checks BoxTrial.VBox3811.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3811
/-- archive line 3811: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3811 : BoxMarginAt BoxTrial.VBox3811.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3811.whole_ok BoxTrial.VBox3811.node_checks (by decide +kernel)
theorem marginK_3811 : BoxMarginAt BoxTrial.VBox3811.target (floorOfK 4000 3811 BoxTrial.VBox3811.target) :=
  boxMarginAt_mono marginAt_3811 (by decide +kernel)
open private BoxTrial.VBox3824.whole_ok BoxTrial.VBox3824.node_checks BoxTrial.VBox3824.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3824
/-- archive line 3824: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3824 : BoxMarginAt BoxTrial.VBox3824.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3824.whole_ok BoxTrial.VBox3824.node_checks (by decide +kernel)
theorem marginK_3824 : BoxMarginAt BoxTrial.VBox3824.target (floorOfK 4000 3824 BoxTrial.VBox3824.target) :=
  boxMarginAt_mono marginAt_3824 (by decide +kernel)
open private BoxTrial.VBox3831.whole_ok BoxTrial.VBox3831.node_checks BoxTrial.VBox3831.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3831
/-- archive line 3831: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3831 : BoxMarginAt BoxTrial.VBox3831.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3831.whole_ok BoxTrial.VBox3831.node_checks (by decide +kernel)
theorem marginK_3831 : BoxMarginAt BoxTrial.VBox3831.target (floorOfK 4000 3831 BoxTrial.VBox3831.target) :=
  boxMarginAt_mono marginAt_3831 (by decide +kernel)
open private BoxTrial.VBox3832.whole_ok BoxTrial.VBox3832.node_checks BoxTrial.VBox3832.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3832
/-- archive line 3832: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3832 : BoxMarginAt BoxTrial.VBox3832.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3832.whole_ok BoxTrial.VBox3832.node_checks (by decide +kernel)
theorem marginK_3832 : BoxMarginAt BoxTrial.VBox3832.target (floorOfK 4000 3832 BoxTrial.VBox3832.target) :=
  boxMarginAt_mono marginAt_3832 (by decide +kernel)
open private BoxTrial.VBox3836.whole_ok BoxTrial.VBox3836.node_checks BoxTrial.VBox3836.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3836
/-- archive line 3836: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3836 : BoxMarginAt BoxTrial.VBox3836.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3836.whole_ok BoxTrial.VBox3836.node_checks (by decide +kernel)
theorem marginK_3836 : BoxMarginAt BoxTrial.VBox3836.target (floorOfK 4000 3836 BoxTrial.VBox3836.target) :=
  boxMarginAt_mono marginAt_3836 (by decide +kernel)
open private BoxTrial.VBox3837.whole_ok BoxTrial.VBox3837.node_checks BoxTrial.VBox3837.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3837
/-- archive line 3837: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3837 : BoxMarginAt BoxTrial.VBox3837.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3837.whole_ok BoxTrial.VBox3837.node_checks (by decide +kernel)
theorem marginK_3837 : BoxMarginAt BoxTrial.VBox3837.target (floorOfK 4000 3837 BoxTrial.VBox3837.target) :=
  boxMarginAt_mono marginAt_3837 (by decide +kernel)
open private BoxTrial.VBox3841.whole_ok BoxTrial.VBox3841.node_checks BoxTrial.VBox3841.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3841
/-- archive line 3841: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3841 : BoxMarginAt BoxTrial.VBox3841.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3841.whole_ok BoxTrial.VBox3841.node_checks (by decide +kernel)
theorem marginK_3841 : BoxMarginAt BoxTrial.VBox3841.target (floorOfK 4000 3841 BoxTrial.VBox3841.target) :=
  boxMarginAt_mono marginAt_3841 (by decide +kernel)
open private BoxTrial.VBox3843.whole_ok BoxTrial.VBox3843.node_checks BoxTrial.VBox3843.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3843
/-- archive line 3843: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3843 : BoxMarginAt BoxTrial.VBox3843.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3843.whole_ok BoxTrial.VBox3843.node_checks (by decide +kernel)
theorem marginK_3843 : BoxMarginAt BoxTrial.VBox3843.target (floorOfK 4000 3843 BoxTrial.VBox3843.target) :=
  boxMarginAt_mono marginAt_3843 (by decide +kernel)
end BoxTrial.VAt_c026
