import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3629
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3632
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3634
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3635
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3637
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3639
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3640
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3646
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3647
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3649
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3650
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3653
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3654
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3656
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3657
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3661
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3662
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3665
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3666
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3668
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3670
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3671
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3674
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3676
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3677
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3680
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3682
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3683
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3686
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3687
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3689
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3690
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3695
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3696
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3699
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3700
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3703
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3704
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3706
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3707
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3710
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3712
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3713
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3716
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3718
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3719
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3722
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3723
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3725
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3726
namespace BoxTrial.VAt_c025
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox3629.whole_ok BoxTrial.VBox3629.node_checks BoxTrial.VBox3629.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3629
/-- archive line 3629: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3629 : BoxMarginAt BoxTrial.VBox3629.target (4/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox3629.whole_ok BoxTrial.VBox3629.node_checks (by decide +kernel)
theorem marginK_3629 : BoxMarginAt BoxTrial.VBox3629.target (floorOfK 4000 3629 BoxTrial.VBox3629.target) :=
  boxMarginAt_mono marginAt_3629 (by decide +kernel)
open private BoxTrial.VBox3632.whole_ok BoxTrial.VBox3632.node_checks BoxTrial.VBox3632.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3632
/-- archive line 3632: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3632 : BoxMarginAt BoxTrial.VBox3632.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3632.whole_ok BoxTrial.VBox3632.node_checks (by decide +kernel)
theorem marginK_3632 : BoxMarginAt BoxTrial.VBox3632.target (floorOfK 4000 3632 BoxTrial.VBox3632.target) :=
  boxMarginAt_mono marginAt_3632 (by decide +kernel)
open private BoxTrial.VBox3634.whole_ok BoxTrial.VBox3634.node_checks BoxTrial.VBox3634.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3634
/-- archive line 3634: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3634 : BoxMarginAt BoxTrial.VBox3634.target (37/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3634.whole_ok BoxTrial.VBox3634.node_checks (by decide +kernel)
theorem marginK_3634 : BoxMarginAt BoxTrial.VBox3634.target (floorOfK 4000 3634 BoxTrial.VBox3634.target) :=
  boxMarginAt_mono marginAt_3634 (by decide +kernel)
open private BoxTrial.VBox3635.whole_ok BoxTrial.VBox3635.node_checks BoxTrial.VBox3635.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3635
/-- archive line 3635: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3635 : BoxMarginAt BoxTrial.VBox3635.target (19/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3635.whole_ok BoxTrial.VBox3635.node_checks (by decide +kernel)
theorem marginK_3635 : BoxMarginAt BoxTrial.VBox3635.target (floorOfK 4000 3635 BoxTrial.VBox3635.target) :=
  boxMarginAt_mono marginAt_3635 (by decide +kernel)
open private BoxTrial.VBox3637.whole_ok BoxTrial.VBox3637.node_checks BoxTrial.VBox3637.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3637
/-- archive line 3637: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3637 : BoxMarginAt BoxTrial.VBox3637.target (31/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3637.whole_ok BoxTrial.VBox3637.node_checks (by decide +kernel)
theorem marginK_3637 : BoxMarginAt BoxTrial.VBox3637.target (floorOfK 4000 3637 BoxTrial.VBox3637.target) :=
  boxMarginAt_mono marginAt_3637 (by decide +kernel)
open private BoxTrial.VBox3639.whole_ok BoxTrial.VBox3639.node_checks BoxTrial.VBox3639.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3639
/-- archive line 3639: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3639 : BoxMarginAt BoxTrial.VBox3639.target (4/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox3639.whole_ok BoxTrial.VBox3639.node_checks (by decide +kernel)
theorem marginK_3639 : BoxMarginAt BoxTrial.VBox3639.target (floorOfK 4000 3639 BoxTrial.VBox3639.target) :=
  boxMarginAt_mono marginAt_3639 (by decide +kernel)
open private BoxTrial.VBox3640.whole_ok BoxTrial.VBox3640.node_checks BoxTrial.VBox3640.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3640
/-- archive line 3640: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3640 : BoxMarginAt BoxTrial.VBox3640.target (33/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3640.whole_ok BoxTrial.VBox3640.node_checks (by decide +kernel)
theorem marginK_3640 : BoxMarginAt BoxTrial.VBox3640.target (floorOfK 4000 3640 BoxTrial.VBox3640.target) :=
  boxMarginAt_mono marginAt_3640 (by decide +kernel)
open private BoxTrial.VBox3646.whole_ok BoxTrial.VBox3646.node_checks BoxTrial.VBox3646.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3646
/-- archive line 3646: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3646 : BoxMarginAt BoxTrial.VBox3646.target (67/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3646.whole_ok BoxTrial.VBox3646.node_checks (by decide +kernel)
theorem marginK_3646 : BoxMarginAt BoxTrial.VBox3646.target (floorOfK 4000 3646 BoxTrial.VBox3646.target) :=
  boxMarginAt_mono marginAt_3646 (by decide +kernel)
open private BoxTrial.VBox3647.whole_ok BoxTrial.VBox3647.node_checks BoxTrial.VBox3647.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3647
/-- archive line 3647: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3647 : BoxMarginAt BoxTrial.VBox3647.target (67/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3647.whole_ok BoxTrial.VBox3647.node_checks (by decide +kernel)
theorem marginK_3647 : BoxMarginAt BoxTrial.VBox3647.target (floorOfK 4000 3647 BoxTrial.VBox3647.target) :=
  boxMarginAt_mono marginAt_3647 (by decide +kernel)
open private BoxTrial.VBox3649.whole_ok BoxTrial.VBox3649.node_checks BoxTrial.VBox3649.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3649
/-- archive line 3649: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3649 : BoxMarginAt BoxTrial.VBox3649.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3649.whole_ok BoxTrial.VBox3649.node_checks (by decide +kernel)
theorem marginK_3649 : BoxMarginAt BoxTrial.VBox3649.target (floorOfK 4000 3649 BoxTrial.VBox3649.target) :=
  boxMarginAt_mono marginAt_3649 (by decide +kernel)
open private BoxTrial.VBox3650.whole_ok BoxTrial.VBox3650.node_checks BoxTrial.VBox3650.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3650
/-- archive line 3650: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3650 : BoxMarginAt BoxTrial.VBox3650.target (31/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3650.whole_ok BoxTrial.VBox3650.node_checks (by decide +kernel)
theorem marginK_3650 : BoxMarginAt BoxTrial.VBox3650.target (floorOfK 4000 3650 BoxTrial.VBox3650.target) :=
  boxMarginAt_mono marginAt_3650 (by decide +kernel)
open private BoxTrial.VBox3653.whole_ok BoxTrial.VBox3653.node_checks BoxTrial.VBox3653.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3653
/-- archive line 3653: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3653 : BoxMarginAt BoxTrial.VBox3653.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3653.whole_ok BoxTrial.VBox3653.node_checks (by decide +kernel)
theorem marginK_3653 : BoxMarginAt BoxTrial.VBox3653.target (floorOfK 4000 3653 BoxTrial.VBox3653.target) :=
  boxMarginAt_mono marginAt_3653 (by decide +kernel)
open private BoxTrial.VBox3654.whole_ok BoxTrial.VBox3654.node_checks BoxTrial.VBox3654.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3654
/-- archive line 3654: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3654 : BoxMarginAt BoxTrial.VBox3654.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3654.whole_ok BoxTrial.VBox3654.node_checks (by decide +kernel)
theorem marginK_3654 : BoxMarginAt BoxTrial.VBox3654.target (floorOfK 4000 3654 BoxTrial.VBox3654.target) :=
  boxMarginAt_mono marginAt_3654 (by decide +kernel)
open private BoxTrial.VBox3656.whole_ok BoxTrial.VBox3656.node_checks BoxTrial.VBox3656.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3656
/-- archive line 3656: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3656 : BoxMarginAt BoxTrial.VBox3656.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3656.whole_ok BoxTrial.VBox3656.node_checks (by decide +kernel)
theorem marginK_3656 : BoxMarginAt BoxTrial.VBox3656.target (floorOfK 4000 3656 BoxTrial.VBox3656.target) :=
  boxMarginAt_mono marginAt_3656 (by decide +kernel)
open private BoxTrial.VBox3657.whole_ok BoxTrial.VBox3657.node_checks BoxTrial.VBox3657.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3657
/-- archive line 3657: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3657 : BoxMarginAt BoxTrial.VBox3657.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3657.whole_ok BoxTrial.VBox3657.node_checks (by decide +kernel)
theorem marginK_3657 : BoxMarginAt BoxTrial.VBox3657.target (floorOfK 4000 3657 BoxTrial.VBox3657.target) :=
  boxMarginAt_mono marginAt_3657 (by decide +kernel)
open private BoxTrial.VBox3661.whole_ok BoxTrial.VBox3661.node_checks BoxTrial.VBox3661.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3661
/-- archive line 3661: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3661 : BoxMarginAt BoxTrial.VBox3661.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3661.whole_ok BoxTrial.VBox3661.node_checks (by decide +kernel)
theorem marginK_3661 : BoxMarginAt BoxTrial.VBox3661.target (floorOfK 4000 3661 BoxTrial.VBox3661.target) :=
  boxMarginAt_mono marginAt_3661 (by decide +kernel)
open private BoxTrial.VBox3662.whole_ok BoxTrial.VBox3662.node_checks BoxTrial.VBox3662.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3662
/-- archive line 3662: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3662 : BoxMarginAt BoxTrial.VBox3662.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3662.whole_ok BoxTrial.VBox3662.node_checks (by decide +kernel)
theorem marginK_3662 : BoxMarginAt BoxTrial.VBox3662.target (floorOfK 4000 3662 BoxTrial.VBox3662.target) :=
  boxMarginAt_mono marginAt_3662 (by decide +kernel)
open private BoxTrial.VBox3665.whole_ok BoxTrial.VBox3665.node_checks BoxTrial.VBox3665.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3665
/-- archive line 3665: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3665 : BoxMarginAt BoxTrial.VBox3665.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3665.whole_ok BoxTrial.VBox3665.node_checks (by decide +kernel)
theorem marginK_3665 : BoxMarginAt BoxTrial.VBox3665.target (floorOfK 4000 3665 BoxTrial.VBox3665.target) :=
  boxMarginAt_mono marginAt_3665 (by decide +kernel)
open private BoxTrial.VBox3666.whole_ok BoxTrial.VBox3666.node_checks BoxTrial.VBox3666.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3666
/-- archive line 3666: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3666 : BoxMarginAt BoxTrial.VBox3666.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3666.whole_ok BoxTrial.VBox3666.node_checks (by decide +kernel)
theorem marginK_3666 : BoxMarginAt BoxTrial.VBox3666.target (floorOfK 4000 3666 BoxTrial.VBox3666.target) :=
  boxMarginAt_mono marginAt_3666 (by decide +kernel)
open private BoxTrial.VBox3668.whole_ok BoxTrial.VBox3668.node_checks BoxTrial.VBox3668.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3668
/-- archive line 3668: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3668 : BoxMarginAt BoxTrial.VBox3668.target (29/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3668.whole_ok BoxTrial.VBox3668.node_checks (by decide +kernel)
theorem marginK_3668 : BoxMarginAt BoxTrial.VBox3668.target (floorOfK 4000 3668 BoxTrial.VBox3668.target) :=
  boxMarginAt_mono marginAt_3668 (by decide +kernel)
open private BoxTrial.VBox3670.whole_ok BoxTrial.VBox3670.node_checks BoxTrial.VBox3670.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3670
/-- archive line 3670: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3670 : BoxMarginAt BoxTrial.VBox3670.target (13/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3670.whole_ok BoxTrial.VBox3670.node_checks (by decide +kernel)
theorem marginK_3670 : BoxMarginAt BoxTrial.VBox3670.target (floorOfK 4000 3670 BoxTrial.VBox3670.target) :=
  boxMarginAt_mono marginAt_3670 (by decide +kernel)
open private BoxTrial.VBox3671.whole_ok BoxTrial.VBox3671.node_checks BoxTrial.VBox3671.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3671
/-- archive line 3671: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3671 : BoxMarginAt BoxTrial.VBox3671.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3671.whole_ok BoxTrial.VBox3671.node_checks (by decide +kernel)
theorem marginK_3671 : BoxMarginAt BoxTrial.VBox3671.target (floorOfK 4000 3671 BoxTrial.VBox3671.target) :=
  boxMarginAt_mono marginAt_3671 (by decide +kernel)
open private BoxTrial.VBox3674.whole_ok BoxTrial.VBox3674.node_checks BoxTrial.VBox3674.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3674
/-- archive line 3674: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3674 : BoxMarginAt BoxTrial.VBox3674.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3674.whole_ok BoxTrial.VBox3674.node_checks (by decide +kernel)
theorem marginK_3674 : BoxMarginAt BoxTrial.VBox3674.target (floorOfK 4000 3674 BoxTrial.VBox3674.target) :=
  boxMarginAt_mono marginAt_3674 (by decide +kernel)
open private BoxTrial.VBox3676.whole_ok BoxTrial.VBox3676.node_checks BoxTrial.VBox3676.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3676
/-- archive line 3676: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3676 : BoxMarginAt BoxTrial.VBox3676.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3676.whole_ok BoxTrial.VBox3676.node_checks (by decide +kernel)
theorem marginK_3676 : BoxMarginAt BoxTrial.VBox3676.target (floorOfK 4000 3676 BoxTrial.VBox3676.target) :=
  boxMarginAt_mono marginAt_3676 (by decide +kernel)
open private BoxTrial.VBox3677.whole_ok BoxTrial.VBox3677.node_checks BoxTrial.VBox3677.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3677
/-- archive line 3677: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3677 : BoxMarginAt BoxTrial.VBox3677.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3677.whole_ok BoxTrial.VBox3677.node_checks (by decide +kernel)
theorem marginK_3677 : BoxMarginAt BoxTrial.VBox3677.target (floorOfK 4000 3677 BoxTrial.VBox3677.target) :=
  boxMarginAt_mono marginAt_3677 (by decide +kernel)
open private BoxTrial.VBox3680.whole_ok BoxTrial.VBox3680.node_checks BoxTrial.VBox3680.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3680
/-- archive line 3680: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3680 : BoxMarginAt BoxTrial.VBox3680.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3680.whole_ok BoxTrial.VBox3680.node_checks (by decide +kernel)
theorem marginK_3680 : BoxMarginAt BoxTrial.VBox3680.target (floorOfK 4000 3680 BoxTrial.VBox3680.target) :=
  boxMarginAt_mono marginAt_3680 (by decide +kernel)
open private BoxTrial.VBox3682.whole_ok BoxTrial.VBox3682.node_checks BoxTrial.VBox3682.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3682
/-- archive line 3682: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3682 : BoxMarginAt BoxTrial.VBox3682.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3682.whole_ok BoxTrial.VBox3682.node_checks (by decide +kernel)
theorem marginK_3682 : BoxMarginAt BoxTrial.VBox3682.target (floorOfK 4000 3682 BoxTrial.VBox3682.target) :=
  boxMarginAt_mono marginAt_3682 (by decide +kernel)
open private BoxTrial.VBox3683.whole_ok BoxTrial.VBox3683.node_checks BoxTrial.VBox3683.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3683
/-- archive line 3683: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3683 : BoxMarginAt BoxTrial.VBox3683.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3683.whole_ok BoxTrial.VBox3683.node_checks (by decide +kernel)
theorem marginK_3683 : BoxMarginAt BoxTrial.VBox3683.target (floorOfK 4000 3683 BoxTrial.VBox3683.target) :=
  boxMarginAt_mono marginAt_3683 (by decide +kernel)
open private BoxTrial.VBox3686.whole_ok BoxTrial.VBox3686.node_checks BoxTrial.VBox3686.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3686
/-- archive line 3686: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3686 : BoxMarginAt BoxTrial.VBox3686.target (7/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3686.whole_ok BoxTrial.VBox3686.node_checks (by decide +kernel)
theorem marginK_3686 : BoxMarginAt BoxTrial.VBox3686.target (floorOfK 4000 3686 BoxTrial.VBox3686.target) :=
  boxMarginAt_mono marginAt_3686 (by decide +kernel)
open private BoxTrial.VBox3687.whole_ok BoxTrial.VBox3687.node_checks BoxTrial.VBox3687.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3687
/-- archive line 3687: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3687 : BoxMarginAt BoxTrial.VBox3687.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3687.whole_ok BoxTrial.VBox3687.node_checks (by decide +kernel)
theorem marginK_3687 : BoxMarginAt BoxTrial.VBox3687.target (floorOfK 4000 3687 BoxTrial.VBox3687.target) :=
  boxMarginAt_mono marginAt_3687 (by decide +kernel)
open private BoxTrial.VBox3689.whole_ok BoxTrial.VBox3689.node_checks BoxTrial.VBox3689.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3689
/-- archive line 3689: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3689 : BoxMarginAt BoxTrial.VBox3689.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3689.whole_ok BoxTrial.VBox3689.node_checks (by decide +kernel)
theorem marginK_3689 : BoxMarginAt BoxTrial.VBox3689.target (floorOfK 4000 3689 BoxTrial.VBox3689.target) :=
  boxMarginAt_mono marginAt_3689 (by decide +kernel)
open private BoxTrial.VBox3690.whole_ok BoxTrial.VBox3690.node_checks BoxTrial.VBox3690.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3690
/-- archive line 3690: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3690 : BoxMarginAt BoxTrial.VBox3690.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3690.whole_ok BoxTrial.VBox3690.node_checks (by decide +kernel)
theorem marginK_3690 : BoxMarginAt BoxTrial.VBox3690.target (floorOfK 4000 3690 BoxTrial.VBox3690.target) :=
  boxMarginAt_mono marginAt_3690 (by decide +kernel)
open private BoxTrial.VBox3695.whole_ok BoxTrial.VBox3695.node_checks BoxTrial.VBox3695.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3695
/-- archive line 3695: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3695 : BoxMarginAt BoxTrial.VBox3695.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3695.whole_ok BoxTrial.VBox3695.node_checks (by decide +kernel)
theorem marginK_3695 : BoxMarginAt BoxTrial.VBox3695.target (floorOfK 4000 3695 BoxTrial.VBox3695.target) :=
  boxMarginAt_mono marginAt_3695 (by decide +kernel)
open private BoxTrial.VBox3696.whole_ok BoxTrial.VBox3696.node_checks BoxTrial.VBox3696.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3696
/-- archive line 3696: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3696 : BoxMarginAt BoxTrial.VBox3696.target (53/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3696.whole_ok BoxTrial.VBox3696.node_checks (by decide +kernel)
theorem marginK_3696 : BoxMarginAt BoxTrial.VBox3696.target (floorOfK 4000 3696 BoxTrial.VBox3696.target) :=
  boxMarginAt_mono marginAt_3696 (by decide +kernel)
open private BoxTrial.VBox3699.whole_ok BoxTrial.VBox3699.node_checks BoxTrial.VBox3699.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3699
/-- archive line 3699: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3699 : BoxMarginAt BoxTrial.VBox3699.target (43/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3699.whole_ok BoxTrial.VBox3699.node_checks (by decide +kernel)
theorem marginK_3699 : BoxMarginAt BoxTrial.VBox3699.target (floorOfK 4000 3699 BoxTrial.VBox3699.target) :=
  boxMarginAt_mono marginAt_3699 (by decide +kernel)
open private BoxTrial.VBox3700.whole_ok BoxTrial.VBox3700.node_checks BoxTrial.VBox3700.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3700
/-- archive line 3700: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3700 : BoxMarginAt BoxTrial.VBox3700.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3700.whole_ok BoxTrial.VBox3700.node_checks (by decide +kernel)
theorem marginK_3700 : BoxMarginAt BoxTrial.VBox3700.target (floorOfK 4000 3700 BoxTrial.VBox3700.target) :=
  boxMarginAt_mono marginAt_3700 (by decide +kernel)
open private BoxTrial.VBox3703.whole_ok BoxTrial.VBox3703.node_checks BoxTrial.VBox3703.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3703
/-- archive line 3703: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3703 : BoxMarginAt BoxTrial.VBox3703.target (7/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3703.whole_ok BoxTrial.VBox3703.node_checks (by decide +kernel)
theorem marginK_3703 : BoxMarginAt BoxTrial.VBox3703.target (floorOfK 4000 3703 BoxTrial.VBox3703.target) :=
  boxMarginAt_mono marginAt_3703 (by decide +kernel)
open private BoxTrial.VBox3704.whole_ok BoxTrial.VBox3704.node_checks BoxTrial.VBox3704.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3704
/-- archive line 3704: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3704 : BoxMarginAt BoxTrial.VBox3704.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3704.whole_ok BoxTrial.VBox3704.node_checks (by decide +kernel)
theorem marginK_3704 : BoxMarginAt BoxTrial.VBox3704.target (floorOfK 4000 3704 BoxTrial.VBox3704.target) :=
  boxMarginAt_mono marginAt_3704 (by decide +kernel)
open private BoxTrial.VBox3706.whole_ok BoxTrial.VBox3706.node_checks BoxTrial.VBox3706.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3706
/-- archive line 3706: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3706 : BoxMarginAt BoxTrial.VBox3706.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3706.whole_ok BoxTrial.VBox3706.node_checks (by decide +kernel)
theorem marginK_3706 : BoxMarginAt BoxTrial.VBox3706.target (floorOfK 4000 3706 BoxTrial.VBox3706.target) :=
  boxMarginAt_mono marginAt_3706 (by decide +kernel)
open private BoxTrial.VBox3707.whole_ok BoxTrial.VBox3707.node_checks BoxTrial.VBox3707.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3707
/-- archive line 3707: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3707 : BoxMarginAt BoxTrial.VBox3707.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3707.whole_ok BoxTrial.VBox3707.node_checks (by decide +kernel)
theorem marginK_3707 : BoxMarginAt BoxTrial.VBox3707.target (floorOfK 4000 3707 BoxTrial.VBox3707.target) :=
  boxMarginAt_mono marginAt_3707 (by decide +kernel)
open private BoxTrial.VBox3710.whole_ok BoxTrial.VBox3710.node_checks BoxTrial.VBox3710.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3710
/-- archive line 3710: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3710 : BoxMarginAt BoxTrial.VBox3710.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3710.whole_ok BoxTrial.VBox3710.node_checks (by decide +kernel)
theorem marginK_3710 : BoxMarginAt BoxTrial.VBox3710.target (floorOfK 4000 3710 BoxTrial.VBox3710.target) :=
  boxMarginAt_mono marginAt_3710 (by decide +kernel)
open private BoxTrial.VBox3712.whole_ok BoxTrial.VBox3712.node_checks BoxTrial.VBox3712.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3712
/-- archive line 3712: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3712 : BoxMarginAt BoxTrial.VBox3712.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox3712.whole_ok BoxTrial.VBox3712.node_checks (by decide +kernel)
theorem marginK_3712 : BoxMarginAt BoxTrial.VBox3712.target (floorOfK 4000 3712 BoxTrial.VBox3712.target) :=
  boxMarginAt_mono marginAt_3712 (by decide +kernel)
open private BoxTrial.VBox3713.whole_ok BoxTrial.VBox3713.node_checks BoxTrial.VBox3713.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3713
/-- archive line 3713: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3713 : BoxMarginAt BoxTrial.VBox3713.target (43/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3713.whole_ok BoxTrial.VBox3713.node_checks (by decide +kernel)
theorem marginK_3713 : BoxMarginAt BoxTrial.VBox3713.target (floorOfK 4000 3713 BoxTrial.VBox3713.target) :=
  boxMarginAt_mono marginAt_3713 (by decide +kernel)
open private BoxTrial.VBox3716.whole_ok BoxTrial.VBox3716.node_checks BoxTrial.VBox3716.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3716
/-- archive line 3716: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3716 : BoxMarginAt BoxTrial.VBox3716.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3716.whole_ok BoxTrial.VBox3716.node_checks (by decide +kernel)
theorem marginK_3716 : BoxMarginAt BoxTrial.VBox3716.target (floorOfK 4000 3716 BoxTrial.VBox3716.target) :=
  boxMarginAt_mono marginAt_3716 (by decide +kernel)
open private BoxTrial.VBox3718.whole_ok BoxTrial.VBox3718.node_checks BoxTrial.VBox3718.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3718
/-- archive line 3718: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3718 : BoxMarginAt BoxTrial.VBox3718.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3718.whole_ok BoxTrial.VBox3718.node_checks (by decide +kernel)
theorem marginK_3718 : BoxMarginAt BoxTrial.VBox3718.target (floorOfK 4000 3718 BoxTrial.VBox3718.target) :=
  boxMarginAt_mono marginAt_3718 (by decide +kernel)
open private BoxTrial.VBox3719.whole_ok BoxTrial.VBox3719.node_checks BoxTrial.VBox3719.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3719
/-- archive line 3719: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3719 : BoxMarginAt BoxTrial.VBox3719.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3719.whole_ok BoxTrial.VBox3719.node_checks (by decide +kernel)
theorem marginK_3719 : BoxMarginAt BoxTrial.VBox3719.target (floorOfK 4000 3719 BoxTrial.VBox3719.target) :=
  boxMarginAt_mono marginAt_3719 (by decide +kernel)
open private BoxTrial.VBox3722.whole_ok BoxTrial.VBox3722.node_checks BoxTrial.VBox3722.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3722
/-- archive line 3722: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3722 : BoxMarginAt BoxTrial.VBox3722.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3722.whole_ok BoxTrial.VBox3722.node_checks (by decide +kernel)
theorem marginK_3722 : BoxMarginAt BoxTrial.VBox3722.target (floorOfK 4000 3722 BoxTrial.VBox3722.target) :=
  boxMarginAt_mono marginAt_3722 (by decide +kernel)
open private BoxTrial.VBox3723.whole_ok BoxTrial.VBox3723.node_checks BoxTrial.VBox3723.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3723
/-- archive line 3723: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3723 : BoxMarginAt BoxTrial.VBox3723.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3723.whole_ok BoxTrial.VBox3723.node_checks (by decide +kernel)
theorem marginK_3723 : BoxMarginAt BoxTrial.VBox3723.target (floorOfK 4000 3723 BoxTrial.VBox3723.target) :=
  boxMarginAt_mono marginAt_3723 (by decide +kernel)
open private BoxTrial.VBox3725.whole_ok BoxTrial.VBox3725.node_checks BoxTrial.VBox3725.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3725
/-- archive line 3725: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3725 : BoxMarginAt BoxTrial.VBox3725.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3725.whole_ok BoxTrial.VBox3725.node_checks (by decide +kernel)
theorem marginK_3725 : BoxMarginAt BoxTrial.VBox3725.target (floorOfK 4000 3725 BoxTrial.VBox3725.target) :=
  boxMarginAt_mono marginAt_3725 (by decide +kernel)
open private BoxTrial.VBox3726.whole_ok BoxTrial.VBox3726.node_checks BoxTrial.VBox3726.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3726
/-- archive line 3726: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3726 : BoxMarginAt BoxTrial.VBox3726.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3726.whole_ok BoxTrial.VBox3726.node_checks (by decide +kernel)
theorem marginK_3726 : BoxMarginAt BoxTrial.VBox3726.target (floorOfK 4000 3726 BoxTrial.VBox3726.target) :=
  boxMarginAt_mono marginAt_3726 (by decide +kernel)
end BoxTrial.VAt_c025
