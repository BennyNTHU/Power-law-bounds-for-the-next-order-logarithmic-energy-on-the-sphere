import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox627
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox630
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox631
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox633
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox634
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox639
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox640
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox642
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox643
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox646
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox647
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox649
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox650
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox654
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox655
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox657
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox661
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox662
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox664
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox674
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox675
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox677
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox678
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox681
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox683
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox684
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox686
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox688
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox689
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox694
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox695
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox697
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox698
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox701
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox702
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox704
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox705
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox709
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox710
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox712
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox713
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox716
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox717
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox719
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox720
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox725
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox726
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox728
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox729
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox732
namespace BoxTrial.VAt_c004
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox627.whole_ok BoxTrial.VBox627.node_checks BoxTrial.VBox627.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox627
/-- archive line 627: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_627 : BoxMarginAt BoxTrial.VBox627.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox627.whole_ok BoxTrial.VBox627.node_checks (by decide +kernel)
theorem marginK_627 : BoxMarginAt BoxTrial.VBox627.target (floorOfK 4000 627 BoxTrial.VBox627.target) :=
  boxMarginAt_mono marginAt_627 (by decide +kernel)
open private BoxTrial.VBox630.whole_ok BoxTrial.VBox630.node_checks BoxTrial.VBox630.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox630
/-- archive line 630: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_630 : BoxMarginAt BoxTrial.VBox630.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox630.whole_ok BoxTrial.VBox630.node_checks (by decide +kernel)
theorem marginK_630 : BoxMarginAt BoxTrial.VBox630.target (floorOfK 4000 630 BoxTrial.VBox630.target) :=
  boxMarginAt_mono marginAt_630 (by decide +kernel)
open private BoxTrial.VBox631.whole_ok BoxTrial.VBox631.node_checks BoxTrial.VBox631.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox631
/-- archive line 631: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_631 : BoxMarginAt BoxTrial.VBox631.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox631.whole_ok BoxTrial.VBox631.node_checks (by decide +kernel)
theorem marginK_631 : BoxMarginAt BoxTrial.VBox631.target (floorOfK 4000 631 BoxTrial.VBox631.target) :=
  boxMarginAt_mono marginAt_631 (by decide +kernel)
open private BoxTrial.VBox633.whole_ok BoxTrial.VBox633.node_checks BoxTrial.VBox633.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox633
/-- archive line 633: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_633 : BoxMarginAt BoxTrial.VBox633.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox633.whole_ok BoxTrial.VBox633.node_checks (by decide +kernel)
theorem marginK_633 : BoxMarginAt BoxTrial.VBox633.target (floorOfK 4000 633 BoxTrial.VBox633.target) :=
  boxMarginAt_mono marginAt_633 (by decide +kernel)
open private BoxTrial.VBox634.whole_ok BoxTrial.VBox634.node_checks BoxTrial.VBox634.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox634
/-- archive line 634: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_634 : BoxMarginAt BoxTrial.VBox634.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox634.whole_ok BoxTrial.VBox634.node_checks (by decide +kernel)
theorem marginK_634 : BoxMarginAt BoxTrial.VBox634.target (floorOfK 4000 634 BoxTrial.VBox634.target) :=
  boxMarginAt_mono marginAt_634 (by decide +kernel)
open private BoxTrial.VBox639.whole_ok BoxTrial.VBox639.node_checks BoxTrial.VBox639.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox639
/-- archive line 639: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_639 : BoxMarginAt BoxTrial.VBox639.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox639.whole_ok BoxTrial.VBox639.node_checks (by decide +kernel)
theorem marginK_639 : BoxMarginAt BoxTrial.VBox639.target (floorOfK 4000 639 BoxTrial.VBox639.target) :=
  boxMarginAt_mono marginAt_639 (by decide +kernel)
open private BoxTrial.VBox640.whole_ok BoxTrial.VBox640.node_checks BoxTrial.VBox640.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox640
/-- archive line 640: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_640 : BoxMarginAt BoxTrial.VBox640.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox640.whole_ok BoxTrial.VBox640.node_checks (by decide +kernel)
theorem marginK_640 : BoxMarginAt BoxTrial.VBox640.target (floorOfK 4000 640 BoxTrial.VBox640.target) :=
  boxMarginAt_mono marginAt_640 (by decide +kernel)
open private BoxTrial.VBox642.whole_ok BoxTrial.VBox642.node_checks BoxTrial.VBox642.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox642
/-- archive line 642: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_642 : BoxMarginAt BoxTrial.VBox642.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox642.whole_ok BoxTrial.VBox642.node_checks (by decide +kernel)
theorem marginK_642 : BoxMarginAt BoxTrial.VBox642.target (floorOfK 4000 642 BoxTrial.VBox642.target) :=
  boxMarginAt_mono marginAt_642 (by decide +kernel)
open private BoxTrial.VBox643.whole_ok BoxTrial.VBox643.node_checks BoxTrial.VBox643.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox643
/-- archive line 643: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_643 : BoxMarginAt BoxTrial.VBox643.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox643.whole_ok BoxTrial.VBox643.node_checks (by decide +kernel)
theorem marginK_643 : BoxMarginAt BoxTrial.VBox643.target (floorOfK 4000 643 BoxTrial.VBox643.target) :=
  boxMarginAt_mono marginAt_643 (by decide +kernel)
open private BoxTrial.VBox646.whole_ok BoxTrial.VBox646.node_checks BoxTrial.VBox646.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox646
/-- archive line 646: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_646 : BoxMarginAt BoxTrial.VBox646.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox646.whole_ok BoxTrial.VBox646.node_checks (by decide +kernel)
theorem marginK_646 : BoxMarginAt BoxTrial.VBox646.target (floorOfK 4000 646 BoxTrial.VBox646.target) :=
  boxMarginAt_mono marginAt_646 (by decide +kernel)
open private BoxTrial.VBox647.whole_ok BoxTrial.VBox647.node_checks BoxTrial.VBox647.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox647
/-- archive line 647: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_647 : BoxMarginAt BoxTrial.VBox647.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox647.whole_ok BoxTrial.VBox647.node_checks (by decide +kernel)
theorem marginK_647 : BoxMarginAt BoxTrial.VBox647.target (floorOfK 4000 647 BoxTrial.VBox647.target) :=
  boxMarginAt_mono marginAt_647 (by decide +kernel)
open private BoxTrial.VBox649.whole_ok BoxTrial.VBox649.node_checks BoxTrial.VBox649.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox649
/-- archive line 649: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_649 : BoxMarginAt BoxTrial.VBox649.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox649.whole_ok BoxTrial.VBox649.node_checks (by decide +kernel)
theorem marginK_649 : BoxMarginAt BoxTrial.VBox649.target (floorOfK 4000 649 BoxTrial.VBox649.target) :=
  boxMarginAt_mono marginAt_649 (by decide +kernel)
open private BoxTrial.VBox650.whole_ok BoxTrial.VBox650.node_checks BoxTrial.VBox650.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox650
/-- archive line 650: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_650 : BoxMarginAt BoxTrial.VBox650.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox650.whole_ok BoxTrial.VBox650.node_checks (by decide +kernel)
theorem marginK_650 : BoxMarginAt BoxTrial.VBox650.target (floorOfK 4000 650 BoxTrial.VBox650.target) :=
  boxMarginAt_mono marginAt_650 (by decide +kernel)
open private BoxTrial.VBox654.whole_ok BoxTrial.VBox654.node_checks BoxTrial.VBox654.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox654
/-- archive line 654: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_654 : BoxMarginAt BoxTrial.VBox654.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox654.whole_ok BoxTrial.VBox654.node_checks (by decide +kernel)
theorem marginK_654 : BoxMarginAt BoxTrial.VBox654.target (floorOfK 4000 654 BoxTrial.VBox654.target) :=
  boxMarginAt_mono marginAt_654 (by decide +kernel)
open private BoxTrial.VBox655.whole_ok BoxTrial.VBox655.node_checks BoxTrial.VBox655.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox655
/-- archive line 655: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_655 : BoxMarginAt BoxTrial.VBox655.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox655.whole_ok BoxTrial.VBox655.node_checks (by decide +kernel)
theorem marginK_655 : BoxMarginAt BoxTrial.VBox655.target (floorOfK 4000 655 BoxTrial.VBox655.target) :=
  boxMarginAt_mono marginAt_655 (by decide +kernel)
open private BoxTrial.VBox657.whole_ok BoxTrial.VBox657.node_checks BoxTrial.VBox657.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox657
/-- archive line 657: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_657 : BoxMarginAt BoxTrial.VBox657.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox657.whole_ok BoxTrial.VBox657.node_checks (by decide +kernel)
theorem marginK_657 : BoxMarginAt BoxTrial.VBox657.target (floorOfK 4000 657 BoxTrial.VBox657.target) :=
  boxMarginAt_mono marginAt_657 (by decide +kernel)
open private BoxTrial.VBox661.whole_ok BoxTrial.VBox661.node_checks BoxTrial.VBox661.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox661
/-- archive line 661: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_661 : BoxMarginAt BoxTrial.VBox661.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox661.whole_ok BoxTrial.VBox661.node_checks (by decide +kernel)
theorem marginK_661 : BoxMarginAt BoxTrial.VBox661.target (floorOfK 4000 661 BoxTrial.VBox661.target) :=
  boxMarginAt_mono marginAt_661 (by decide +kernel)
open private BoxTrial.VBox662.whole_ok BoxTrial.VBox662.node_checks BoxTrial.VBox662.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox662
/-- archive line 662: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_662 : BoxMarginAt BoxTrial.VBox662.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox662.whole_ok BoxTrial.VBox662.node_checks (by decide +kernel)
theorem marginK_662 : BoxMarginAt BoxTrial.VBox662.target (floorOfK 4000 662 BoxTrial.VBox662.target) :=
  boxMarginAt_mono marginAt_662 (by decide +kernel)
open private BoxTrial.VBox664.whole_ok BoxTrial.VBox664.node_checks BoxTrial.VBox664.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox664
/-- archive line 664: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_664 : BoxMarginAt BoxTrial.VBox664.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox664.whole_ok BoxTrial.VBox664.node_checks (by decide +kernel)
theorem marginK_664 : BoxMarginAt BoxTrial.VBox664.target (floorOfK 4000 664 BoxTrial.VBox664.target) :=
  boxMarginAt_mono marginAt_664 (by decide +kernel)
open private BoxTrial.VBox674.whole_ok BoxTrial.VBox674.node_checks BoxTrial.VBox674.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox674
/-- archive line 674: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_674 : BoxMarginAt BoxTrial.VBox674.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox674.whole_ok BoxTrial.VBox674.node_checks (by decide +kernel)
theorem marginK_674 : BoxMarginAt BoxTrial.VBox674.target (floorOfK 4000 674 BoxTrial.VBox674.target) :=
  boxMarginAt_mono marginAt_674 (by decide +kernel)
open private BoxTrial.VBox675.whole_ok BoxTrial.VBox675.node_checks BoxTrial.VBox675.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox675
/-- archive line 675: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_675 : BoxMarginAt BoxTrial.VBox675.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox675.whole_ok BoxTrial.VBox675.node_checks (by decide +kernel)
theorem marginK_675 : BoxMarginAt BoxTrial.VBox675.target (floorOfK 4000 675 BoxTrial.VBox675.target) :=
  boxMarginAt_mono marginAt_675 (by decide +kernel)
open private BoxTrial.VBox677.whole_ok BoxTrial.VBox677.node_checks BoxTrial.VBox677.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox677
/-- archive line 677: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_677 : BoxMarginAt BoxTrial.VBox677.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox677.whole_ok BoxTrial.VBox677.node_checks (by decide +kernel)
theorem marginK_677 : BoxMarginAt BoxTrial.VBox677.target (floorOfK 4000 677 BoxTrial.VBox677.target) :=
  boxMarginAt_mono marginAt_677 (by decide +kernel)
open private BoxTrial.VBox678.whole_ok BoxTrial.VBox678.node_checks BoxTrial.VBox678.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox678
/-- archive line 678: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_678 : BoxMarginAt BoxTrial.VBox678.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox678.whole_ok BoxTrial.VBox678.node_checks (by decide +kernel)
theorem marginK_678 : BoxMarginAt BoxTrial.VBox678.target (floorOfK 4000 678 BoxTrial.VBox678.target) :=
  boxMarginAt_mono marginAt_678 (by decide +kernel)
open private BoxTrial.VBox681.whole_ok BoxTrial.VBox681.node_checks BoxTrial.VBox681.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox681
/-- archive line 681: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_681 : BoxMarginAt BoxTrial.VBox681.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox681.whole_ok BoxTrial.VBox681.node_checks (by decide +kernel)
theorem marginK_681 : BoxMarginAt BoxTrial.VBox681.target (floorOfK 4000 681 BoxTrial.VBox681.target) :=
  boxMarginAt_mono marginAt_681 (by decide +kernel)
open private BoxTrial.VBox683.whole_ok BoxTrial.VBox683.node_checks BoxTrial.VBox683.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox683
/-- archive line 683: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_683 : BoxMarginAt BoxTrial.VBox683.target (19/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox683.whole_ok BoxTrial.VBox683.node_checks (by decide +kernel)
theorem marginK_683 : BoxMarginAt BoxTrial.VBox683.target (floorOfK 4000 683 BoxTrial.VBox683.target) :=
  boxMarginAt_mono marginAt_683 (by decide +kernel)
open private BoxTrial.VBox684.whole_ok BoxTrial.VBox684.node_checks BoxTrial.VBox684.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox684
/-- archive line 684: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_684 : BoxMarginAt BoxTrial.VBox684.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox684.whole_ok BoxTrial.VBox684.node_checks (by decide +kernel)
theorem marginK_684 : BoxMarginAt BoxTrial.VBox684.target (floorOfK 4000 684 BoxTrial.VBox684.target) :=
  boxMarginAt_mono marginAt_684 (by decide +kernel)
open private BoxTrial.VBox686.whole_ok BoxTrial.VBox686.node_checks BoxTrial.VBox686.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox686
/-- archive line 686: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_686 : BoxMarginAt BoxTrial.VBox686.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox686.whole_ok BoxTrial.VBox686.node_checks (by decide +kernel)
theorem marginK_686 : BoxMarginAt BoxTrial.VBox686.target (floorOfK 4000 686 BoxTrial.VBox686.target) :=
  boxMarginAt_mono marginAt_686 (by decide +kernel)
open private BoxTrial.VBox688.whole_ok BoxTrial.VBox688.node_checks BoxTrial.VBox688.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox688
/-- archive line 688: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_688 : BoxMarginAt BoxTrial.VBox688.target (37/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox688.whole_ok BoxTrial.VBox688.node_checks (by decide +kernel)
theorem marginK_688 : BoxMarginAt BoxTrial.VBox688.target (floorOfK 4000 688 BoxTrial.VBox688.target) :=
  boxMarginAt_mono marginAt_688 (by decide +kernel)
open private BoxTrial.VBox689.whole_ok BoxTrial.VBox689.node_checks BoxTrial.VBox689.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox689
/-- archive line 689: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_689 : BoxMarginAt BoxTrial.VBox689.target (33/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox689.whole_ok BoxTrial.VBox689.node_checks (by decide +kernel)
theorem marginK_689 : BoxMarginAt BoxTrial.VBox689.target (floorOfK 4000 689 BoxTrial.VBox689.target) :=
  boxMarginAt_mono marginAt_689 (by decide +kernel)
open private BoxTrial.VBox694.whole_ok BoxTrial.VBox694.node_checks BoxTrial.VBox694.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox694
/-- archive line 694: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_694 : BoxMarginAt BoxTrial.VBox694.target (4/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox694.whole_ok BoxTrial.VBox694.node_checks (by decide +kernel)
theorem marginK_694 : BoxMarginAt BoxTrial.VBox694.target (floorOfK 4000 694 BoxTrial.VBox694.target) :=
  boxMarginAt_mono marginAt_694 (by decide +kernel)
open private BoxTrial.VBox695.whole_ok BoxTrial.VBox695.node_checks BoxTrial.VBox695.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox695
/-- archive line 695: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_695 : BoxMarginAt BoxTrial.VBox695.target (33/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox695.whole_ok BoxTrial.VBox695.node_checks (by decide +kernel)
theorem marginK_695 : BoxMarginAt BoxTrial.VBox695.target (floorOfK 4000 695 BoxTrial.VBox695.target) :=
  boxMarginAt_mono marginAt_695 (by decide +kernel)
open private BoxTrial.VBox697.whole_ok BoxTrial.VBox697.node_checks BoxTrial.VBox697.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox697
/-- archive line 697: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_697 : BoxMarginAt BoxTrial.VBox697.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox697.whole_ok BoxTrial.VBox697.node_checks (by decide +kernel)
theorem marginK_697 : BoxMarginAt BoxTrial.VBox697.target (floorOfK 4000 697 BoxTrial.VBox697.target) :=
  boxMarginAt_mono marginAt_697 (by decide +kernel)
open private BoxTrial.VBox698.whole_ok BoxTrial.VBox698.node_checks BoxTrial.VBox698.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox698
/-- archive line 698: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_698 : BoxMarginAt BoxTrial.VBox698.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox698.whole_ok BoxTrial.VBox698.node_checks (by decide +kernel)
theorem marginK_698 : BoxMarginAt BoxTrial.VBox698.target (floorOfK 4000 698 BoxTrial.VBox698.target) :=
  boxMarginAt_mono marginAt_698 (by decide +kernel)
open private BoxTrial.VBox701.whole_ok BoxTrial.VBox701.node_checks BoxTrial.VBox701.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox701
/-- archive line 701: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_701 : BoxMarginAt BoxTrial.VBox701.target (33/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox701.whole_ok BoxTrial.VBox701.node_checks (by decide +kernel)
theorem marginK_701 : BoxMarginAt BoxTrial.VBox701.target (floorOfK 4000 701 BoxTrial.VBox701.target) :=
  boxMarginAt_mono marginAt_701 (by decide +kernel)
open private BoxTrial.VBox702.whole_ok BoxTrial.VBox702.node_checks BoxTrial.VBox702.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox702
/-- archive line 702: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_702 : BoxMarginAt BoxTrial.VBox702.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox702.whole_ok BoxTrial.VBox702.node_checks (by decide +kernel)
theorem marginK_702 : BoxMarginAt BoxTrial.VBox702.target (floorOfK 4000 702 BoxTrial.VBox702.target) :=
  boxMarginAt_mono marginAt_702 (by decide +kernel)
open private BoxTrial.VBox704.whole_ok BoxTrial.VBox704.node_checks BoxTrial.VBox704.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox704
/-- archive line 704: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_704 : BoxMarginAt BoxTrial.VBox704.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox704.whole_ok BoxTrial.VBox704.node_checks (by decide +kernel)
theorem marginK_704 : BoxMarginAt BoxTrial.VBox704.target (floorOfK 4000 704 BoxTrial.VBox704.target) :=
  boxMarginAt_mono marginAt_704 (by decide +kernel)
open private BoxTrial.VBox705.whole_ok BoxTrial.VBox705.node_checks BoxTrial.VBox705.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox705
/-- archive line 705: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_705 : BoxMarginAt BoxTrial.VBox705.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox705.whole_ok BoxTrial.VBox705.node_checks (by decide +kernel)
theorem marginK_705 : BoxMarginAt BoxTrial.VBox705.target (floorOfK 4000 705 BoxTrial.VBox705.target) :=
  boxMarginAt_mono marginAt_705 (by decide +kernel)
open private BoxTrial.VBox709.whole_ok BoxTrial.VBox709.node_checks BoxTrial.VBox709.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox709
/-- archive line 709: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_709 : BoxMarginAt BoxTrial.VBox709.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox709.whole_ok BoxTrial.VBox709.node_checks (by decide +kernel)
theorem marginK_709 : BoxMarginAt BoxTrial.VBox709.target (floorOfK 4000 709 BoxTrial.VBox709.target) :=
  boxMarginAt_mono marginAt_709 (by decide +kernel)
open private BoxTrial.VBox710.whole_ok BoxTrial.VBox710.node_checks BoxTrial.VBox710.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox710
/-- archive line 710: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_710 : BoxMarginAt BoxTrial.VBox710.target (17/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox710.whole_ok BoxTrial.VBox710.node_checks (by decide +kernel)
theorem marginK_710 : BoxMarginAt BoxTrial.VBox710.target (floorOfK 4000 710 BoxTrial.VBox710.target) :=
  boxMarginAt_mono marginAt_710 (by decide +kernel)
open private BoxTrial.VBox712.whole_ok BoxTrial.VBox712.node_checks BoxTrial.VBox712.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox712
/-- archive line 712: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_712 : BoxMarginAt BoxTrial.VBox712.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox712.whole_ok BoxTrial.VBox712.node_checks (by decide +kernel)
theorem marginK_712 : BoxMarginAt BoxTrial.VBox712.target (floorOfK 4000 712 BoxTrial.VBox712.target) :=
  boxMarginAt_mono marginAt_712 (by decide +kernel)
open private BoxTrial.VBox713.whole_ok BoxTrial.VBox713.node_checks BoxTrial.VBox713.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox713
/-- archive line 713: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_713 : BoxMarginAt BoxTrial.VBox713.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox713.whole_ok BoxTrial.VBox713.node_checks (by decide +kernel)
theorem marginK_713 : BoxMarginAt BoxTrial.VBox713.target (floorOfK 4000 713 BoxTrial.VBox713.target) :=
  boxMarginAt_mono marginAt_713 (by decide +kernel)
open private BoxTrial.VBox716.whole_ok BoxTrial.VBox716.node_checks BoxTrial.VBox716.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox716
/-- archive line 716: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_716 : BoxMarginAt BoxTrial.VBox716.target (4/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox716.whole_ok BoxTrial.VBox716.node_checks (by decide +kernel)
theorem marginK_716 : BoxMarginAt BoxTrial.VBox716.target (floorOfK 4000 716 BoxTrial.VBox716.target) :=
  boxMarginAt_mono marginAt_716 (by decide +kernel)
open private BoxTrial.VBox717.whole_ok BoxTrial.VBox717.node_checks BoxTrial.VBox717.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox717
/-- archive line 717: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_717 : BoxMarginAt BoxTrial.VBox717.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox717.whole_ok BoxTrial.VBox717.node_checks (by decide +kernel)
theorem marginK_717 : BoxMarginAt BoxTrial.VBox717.target (floorOfK 4000 717 BoxTrial.VBox717.target) :=
  boxMarginAt_mono marginAt_717 (by decide +kernel)
open private BoxTrial.VBox719.whole_ok BoxTrial.VBox719.node_checks BoxTrial.VBox719.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox719
/-- archive line 719: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_719 : BoxMarginAt BoxTrial.VBox719.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox719.whole_ok BoxTrial.VBox719.node_checks (by decide +kernel)
theorem marginK_719 : BoxMarginAt BoxTrial.VBox719.target (floorOfK 4000 719 BoxTrial.VBox719.target) :=
  boxMarginAt_mono marginAt_719 (by decide +kernel)
open private BoxTrial.VBox720.whole_ok BoxTrial.VBox720.node_checks BoxTrial.VBox720.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox720
/-- archive line 720: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_720 : BoxMarginAt BoxTrial.VBox720.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox720.whole_ok BoxTrial.VBox720.node_checks (by decide +kernel)
theorem marginK_720 : BoxMarginAt BoxTrial.VBox720.target (floorOfK 4000 720 BoxTrial.VBox720.target) :=
  boxMarginAt_mono marginAt_720 (by decide +kernel)
open private BoxTrial.VBox725.whole_ok BoxTrial.VBox725.node_checks BoxTrial.VBox725.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox725
/-- archive line 725: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_725 : BoxMarginAt BoxTrial.VBox725.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox725.whole_ok BoxTrial.VBox725.node_checks (by decide +kernel)
theorem marginK_725 : BoxMarginAt BoxTrial.VBox725.target (floorOfK 4000 725 BoxTrial.VBox725.target) :=
  boxMarginAt_mono marginAt_725 (by decide +kernel)
open private BoxTrial.VBox726.whole_ok BoxTrial.VBox726.node_checks BoxTrial.VBox726.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox726
/-- archive line 726: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_726 : BoxMarginAt BoxTrial.VBox726.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox726.whole_ok BoxTrial.VBox726.node_checks (by decide +kernel)
theorem marginK_726 : BoxMarginAt BoxTrial.VBox726.target (floorOfK 4000 726 BoxTrial.VBox726.target) :=
  boxMarginAt_mono marginAt_726 (by decide +kernel)
open private BoxTrial.VBox728.whole_ok BoxTrial.VBox728.node_checks BoxTrial.VBox728.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox728
/-- archive line 728: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_728 : BoxMarginAt BoxTrial.VBox728.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox728.whole_ok BoxTrial.VBox728.node_checks (by decide +kernel)
theorem marginK_728 : BoxMarginAt BoxTrial.VBox728.target (floorOfK 4000 728 BoxTrial.VBox728.target) :=
  boxMarginAt_mono marginAt_728 (by decide +kernel)
open private BoxTrial.VBox729.whole_ok BoxTrial.VBox729.node_checks BoxTrial.VBox729.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox729
/-- archive line 729: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_729 : BoxMarginAt BoxTrial.VBox729.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox729.whole_ok BoxTrial.VBox729.node_checks (by decide +kernel)
theorem marginK_729 : BoxMarginAt BoxTrial.VBox729.target (floorOfK 4000 729 BoxTrial.VBox729.target) :=
  boxMarginAt_mono marginAt_729 (by decide +kernel)
open private BoxTrial.VBox732.whole_ok BoxTrial.VBox732.node_checks BoxTrial.VBox732.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox732
/-- archive line 732: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_732 : BoxMarginAt BoxTrial.VBox732.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox732.whole_ok BoxTrial.VBox732.node_checks (by decide +kernel)
theorem marginK_732 : BoxMarginAt BoxTrial.VBox732.target (floorOfK 4000 732 BoxTrial.VBox732.target) :=
  boxMarginAt_mono marginAt_732 (by decide +kernel)
end BoxTrial.VAt_c004
