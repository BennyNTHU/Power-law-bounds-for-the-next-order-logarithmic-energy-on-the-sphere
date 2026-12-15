import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16579
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16581
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16582
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16587
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16588
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16590
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16591
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16594
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16595
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16597
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16598
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16602
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16603
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16605
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16606
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16609
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16610
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16612
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16613
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16618
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16619
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16621
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16622
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16625
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16627
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16628
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16630
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16632
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16633
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16638
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16639
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16641
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16642
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16645
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16646
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16648
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16649
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16653
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16654
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16656
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16657
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16660
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16661
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16663
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16671
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16672
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16674
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16675
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16678
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16679
namespace BoxTrial.VAt_c101
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox16579.whole_ok BoxTrial.VBox16579.node_checks BoxTrial.VBox16579.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16579
/-- archive line 16579: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16579 : BoxMarginAt BoxTrial.VBox16579.target (3/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox16579.whole_ok BoxTrial.VBox16579.node_checks (by decide +kernel)
theorem marginK_16579 : BoxMarginAt BoxTrial.VBox16579.target (floorOfK 4000 16579 BoxTrial.VBox16579.target) :=
  boxMarginAt_mono marginAt_16579 (by decide +kernel)
open private BoxTrial.VBox16581.whole_ok BoxTrial.VBox16581.node_checks BoxTrial.VBox16581.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16581
/-- archive line 16581: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16581 : BoxMarginAt BoxTrial.VBox16581.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16581.whole_ok BoxTrial.VBox16581.node_checks (by decide +kernel)
theorem marginK_16581 : BoxMarginAt BoxTrial.VBox16581.target (floorOfK 4000 16581 BoxTrial.VBox16581.target) :=
  boxMarginAt_mono marginAt_16581 (by decide +kernel)
open private BoxTrial.VBox16582.whole_ok BoxTrial.VBox16582.node_checks BoxTrial.VBox16582.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16582
/-- archive line 16582: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16582 : BoxMarginAt BoxTrial.VBox16582.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox16582.whole_ok BoxTrial.VBox16582.node_checks (by decide +kernel)
theorem marginK_16582 : BoxMarginAt BoxTrial.VBox16582.target (floorOfK 4000 16582 BoxTrial.VBox16582.target) :=
  boxMarginAt_mono marginAt_16582 (by decide +kernel)
open private BoxTrial.VBox16587.whole_ok BoxTrial.VBox16587.node_checks BoxTrial.VBox16587.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16587
/-- archive line 16587: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16587 : BoxMarginAt BoxTrial.VBox16587.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16587.whole_ok BoxTrial.VBox16587.node_checks (by decide +kernel)
theorem marginK_16587 : BoxMarginAt BoxTrial.VBox16587.target (floorOfK 4000 16587 BoxTrial.VBox16587.target) :=
  boxMarginAt_mono marginAt_16587 (by decide +kernel)
open private BoxTrial.VBox16588.whole_ok BoxTrial.VBox16588.node_checks BoxTrial.VBox16588.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16588
/-- archive line 16588: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16588 : BoxMarginAt BoxTrial.VBox16588.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16588.whole_ok BoxTrial.VBox16588.node_checks (by decide +kernel)
theorem marginK_16588 : BoxMarginAt BoxTrial.VBox16588.target (floorOfK 4000 16588 BoxTrial.VBox16588.target) :=
  boxMarginAt_mono marginAt_16588 (by decide +kernel)
open private BoxTrial.VBox16590.whole_ok BoxTrial.VBox16590.node_checks BoxTrial.VBox16590.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16590
/-- archive line 16590: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16590 : BoxMarginAt BoxTrial.VBox16590.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox16590.whole_ok BoxTrial.VBox16590.node_checks (by decide +kernel)
theorem marginK_16590 : BoxMarginAt BoxTrial.VBox16590.target (floorOfK 4000 16590 BoxTrial.VBox16590.target) :=
  boxMarginAt_mono marginAt_16590 (by decide +kernel)
open private BoxTrial.VBox16591.whole_ok BoxTrial.VBox16591.node_checks BoxTrial.VBox16591.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16591
/-- archive line 16591: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16591 : BoxMarginAt BoxTrial.VBox16591.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16591.whole_ok BoxTrial.VBox16591.node_checks (by decide +kernel)
theorem marginK_16591 : BoxMarginAt BoxTrial.VBox16591.target (floorOfK 4000 16591 BoxTrial.VBox16591.target) :=
  boxMarginAt_mono marginAt_16591 (by decide +kernel)
open private BoxTrial.VBox16594.whole_ok BoxTrial.VBox16594.node_checks BoxTrial.VBox16594.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16594
/-- archive line 16594: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16594 : BoxMarginAt BoxTrial.VBox16594.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16594.whole_ok BoxTrial.VBox16594.node_checks (by decide +kernel)
theorem marginK_16594 : BoxMarginAt BoxTrial.VBox16594.target (floorOfK 4000 16594 BoxTrial.VBox16594.target) :=
  boxMarginAt_mono marginAt_16594 (by decide +kernel)
open private BoxTrial.VBox16595.whole_ok BoxTrial.VBox16595.node_checks BoxTrial.VBox16595.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16595
/-- archive line 16595: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16595 : BoxMarginAt BoxTrial.VBox16595.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16595.whole_ok BoxTrial.VBox16595.node_checks (by decide +kernel)
theorem marginK_16595 : BoxMarginAt BoxTrial.VBox16595.target (floorOfK 4000 16595 BoxTrial.VBox16595.target) :=
  boxMarginAt_mono marginAt_16595 (by decide +kernel)
open private BoxTrial.VBox16597.whole_ok BoxTrial.VBox16597.node_checks BoxTrial.VBox16597.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16597
/-- archive line 16597: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16597 : BoxMarginAt BoxTrial.VBox16597.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16597.whole_ok BoxTrial.VBox16597.node_checks (by decide +kernel)
theorem marginK_16597 : BoxMarginAt BoxTrial.VBox16597.target (floorOfK 4000 16597 BoxTrial.VBox16597.target) :=
  boxMarginAt_mono marginAt_16597 (by decide +kernel)
open private BoxTrial.VBox16598.whole_ok BoxTrial.VBox16598.node_checks BoxTrial.VBox16598.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16598
/-- archive line 16598: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16598 : BoxMarginAt BoxTrial.VBox16598.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16598.whole_ok BoxTrial.VBox16598.node_checks (by decide +kernel)
theorem marginK_16598 : BoxMarginAt BoxTrial.VBox16598.target (floorOfK 4000 16598 BoxTrial.VBox16598.target) :=
  boxMarginAt_mono marginAt_16598 (by decide +kernel)
open private BoxTrial.VBox16602.whole_ok BoxTrial.VBox16602.node_checks BoxTrial.VBox16602.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16602
/-- archive line 16602: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16602 : BoxMarginAt BoxTrial.VBox16602.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16602.whole_ok BoxTrial.VBox16602.node_checks (by decide +kernel)
theorem marginK_16602 : BoxMarginAt BoxTrial.VBox16602.target (floorOfK 4000 16602 BoxTrial.VBox16602.target) :=
  boxMarginAt_mono marginAt_16602 (by decide +kernel)
open private BoxTrial.VBox16603.whole_ok BoxTrial.VBox16603.node_checks BoxTrial.VBox16603.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16603
/-- archive line 16603: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16603 : BoxMarginAt BoxTrial.VBox16603.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox16603.whole_ok BoxTrial.VBox16603.node_checks (by decide +kernel)
theorem marginK_16603 : BoxMarginAt BoxTrial.VBox16603.target (floorOfK 4000 16603 BoxTrial.VBox16603.target) :=
  boxMarginAt_mono marginAt_16603 (by decide +kernel)
open private BoxTrial.VBox16605.whole_ok BoxTrial.VBox16605.node_checks BoxTrial.VBox16605.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16605
/-- archive line 16605: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16605 : BoxMarginAt BoxTrial.VBox16605.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16605.whole_ok BoxTrial.VBox16605.node_checks (by decide +kernel)
theorem marginK_16605 : BoxMarginAt BoxTrial.VBox16605.target (floorOfK 4000 16605 BoxTrial.VBox16605.target) :=
  boxMarginAt_mono marginAt_16605 (by decide +kernel)
open private BoxTrial.VBox16606.whole_ok BoxTrial.VBox16606.node_checks BoxTrial.VBox16606.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16606
/-- archive line 16606: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16606 : BoxMarginAt BoxTrial.VBox16606.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16606.whole_ok BoxTrial.VBox16606.node_checks (by decide +kernel)
theorem marginK_16606 : BoxMarginAt BoxTrial.VBox16606.target (floorOfK 4000 16606 BoxTrial.VBox16606.target) :=
  boxMarginAt_mono marginAt_16606 (by decide +kernel)
open private BoxTrial.VBox16609.whole_ok BoxTrial.VBox16609.node_checks BoxTrial.VBox16609.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16609
/-- archive line 16609: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16609 : BoxMarginAt BoxTrial.VBox16609.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16609.whole_ok BoxTrial.VBox16609.node_checks (by decide +kernel)
theorem marginK_16609 : BoxMarginAt BoxTrial.VBox16609.target (floorOfK 4000 16609 BoxTrial.VBox16609.target) :=
  boxMarginAt_mono marginAt_16609 (by decide +kernel)
open private BoxTrial.VBox16610.whole_ok BoxTrial.VBox16610.node_checks BoxTrial.VBox16610.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16610
/-- archive line 16610: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16610 : BoxMarginAt BoxTrial.VBox16610.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16610.whole_ok BoxTrial.VBox16610.node_checks (by decide +kernel)
theorem marginK_16610 : BoxMarginAt BoxTrial.VBox16610.target (floorOfK 4000 16610 BoxTrial.VBox16610.target) :=
  boxMarginAt_mono marginAt_16610 (by decide +kernel)
open private BoxTrial.VBox16612.whole_ok BoxTrial.VBox16612.node_checks BoxTrial.VBox16612.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16612
/-- archive line 16612: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16612 : BoxMarginAt BoxTrial.VBox16612.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16612.whole_ok BoxTrial.VBox16612.node_checks (by decide +kernel)
theorem marginK_16612 : BoxMarginAt BoxTrial.VBox16612.target (floorOfK 4000 16612 BoxTrial.VBox16612.target) :=
  boxMarginAt_mono marginAt_16612 (by decide +kernel)
open private BoxTrial.VBox16613.whole_ok BoxTrial.VBox16613.node_checks BoxTrial.VBox16613.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16613
/-- archive line 16613: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16613 : BoxMarginAt BoxTrial.VBox16613.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16613.whole_ok BoxTrial.VBox16613.node_checks (by decide +kernel)
theorem marginK_16613 : BoxMarginAt BoxTrial.VBox16613.target (floorOfK 4000 16613 BoxTrial.VBox16613.target) :=
  boxMarginAt_mono marginAt_16613 (by decide +kernel)
open private BoxTrial.VBox16618.whole_ok BoxTrial.VBox16618.node_checks BoxTrial.VBox16618.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16618
/-- archive line 16618: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16618 : BoxMarginAt BoxTrial.VBox16618.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16618.whole_ok BoxTrial.VBox16618.node_checks (by decide +kernel)
theorem marginK_16618 : BoxMarginAt BoxTrial.VBox16618.target (floorOfK 4000 16618 BoxTrial.VBox16618.target) :=
  boxMarginAt_mono marginAt_16618 (by decide +kernel)
open private BoxTrial.VBox16619.whole_ok BoxTrial.VBox16619.node_checks BoxTrial.VBox16619.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16619
/-- archive line 16619: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16619 : BoxMarginAt BoxTrial.VBox16619.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16619.whole_ok BoxTrial.VBox16619.node_checks (by decide +kernel)
theorem marginK_16619 : BoxMarginAt BoxTrial.VBox16619.target (floorOfK 4000 16619 BoxTrial.VBox16619.target) :=
  boxMarginAt_mono marginAt_16619 (by decide +kernel)
open private BoxTrial.VBox16621.whole_ok BoxTrial.VBox16621.node_checks BoxTrial.VBox16621.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16621
/-- archive line 16621: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16621 : BoxMarginAt BoxTrial.VBox16621.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16621.whole_ok BoxTrial.VBox16621.node_checks (by decide +kernel)
theorem marginK_16621 : BoxMarginAt BoxTrial.VBox16621.target (floorOfK 4000 16621 BoxTrial.VBox16621.target) :=
  boxMarginAt_mono marginAt_16621 (by decide +kernel)
open private BoxTrial.VBox16622.whole_ok BoxTrial.VBox16622.node_checks BoxTrial.VBox16622.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16622
/-- archive line 16622: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16622 : BoxMarginAt BoxTrial.VBox16622.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16622.whole_ok BoxTrial.VBox16622.node_checks (by decide +kernel)
theorem marginK_16622 : BoxMarginAt BoxTrial.VBox16622.target (floorOfK 4000 16622 BoxTrial.VBox16622.target) :=
  boxMarginAt_mono marginAt_16622 (by decide +kernel)
open private BoxTrial.VBox16625.whole_ok BoxTrial.VBox16625.node_checks BoxTrial.VBox16625.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16625
/-- archive line 16625: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16625 : BoxMarginAt BoxTrial.VBox16625.target (49/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16625.whole_ok BoxTrial.VBox16625.node_checks (by decide +kernel)
theorem marginK_16625 : BoxMarginAt BoxTrial.VBox16625.target (floorOfK 4000 16625 BoxTrial.VBox16625.target) :=
  boxMarginAt_mono marginAt_16625 (by decide +kernel)
open private BoxTrial.VBox16627.whole_ok BoxTrial.VBox16627.node_checks BoxTrial.VBox16627.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16627
/-- archive line 16627: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16627 : BoxMarginAt BoxTrial.VBox16627.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox16627.whole_ok BoxTrial.VBox16627.node_checks (by decide +kernel)
theorem marginK_16627 : BoxMarginAt BoxTrial.VBox16627.target (floorOfK 4000 16627 BoxTrial.VBox16627.target) :=
  boxMarginAt_mono marginAt_16627 (by decide +kernel)
open private BoxTrial.VBox16628.whole_ok BoxTrial.VBox16628.node_checks BoxTrial.VBox16628.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16628
/-- archive line 16628: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16628 : BoxMarginAt BoxTrial.VBox16628.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16628.whole_ok BoxTrial.VBox16628.node_checks (by decide +kernel)
theorem marginK_16628 : BoxMarginAt BoxTrial.VBox16628.target (floorOfK 4000 16628 BoxTrial.VBox16628.target) :=
  boxMarginAt_mono marginAt_16628 (by decide +kernel)
open private BoxTrial.VBox16630.whole_ok BoxTrial.VBox16630.node_checks BoxTrial.VBox16630.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16630
/-- archive line 16630: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16630 : BoxMarginAt BoxTrial.VBox16630.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16630.whole_ok BoxTrial.VBox16630.node_checks (by decide +kernel)
theorem marginK_16630 : BoxMarginAt BoxTrial.VBox16630.target (floorOfK 4000 16630 BoxTrial.VBox16630.target) :=
  boxMarginAt_mono marginAt_16630 (by decide +kernel)
open private BoxTrial.VBox16632.whole_ok BoxTrial.VBox16632.node_checks BoxTrial.VBox16632.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16632
/-- archive line 16632: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16632 : BoxMarginAt BoxTrial.VBox16632.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16632.whole_ok BoxTrial.VBox16632.node_checks (by decide +kernel)
theorem marginK_16632 : BoxMarginAt BoxTrial.VBox16632.target (floorOfK 4000 16632 BoxTrial.VBox16632.target) :=
  boxMarginAt_mono marginAt_16632 (by decide +kernel)
open private BoxTrial.VBox16633.whole_ok BoxTrial.VBox16633.node_checks BoxTrial.VBox16633.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16633
/-- archive line 16633: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16633 : BoxMarginAt BoxTrial.VBox16633.target (19/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16633.whole_ok BoxTrial.VBox16633.node_checks (by decide +kernel)
theorem marginK_16633 : BoxMarginAt BoxTrial.VBox16633.target (floorOfK 4000 16633 BoxTrial.VBox16633.target) :=
  boxMarginAt_mono marginAt_16633 (by decide +kernel)
open private BoxTrial.VBox16638.whole_ok BoxTrial.VBox16638.node_checks BoxTrial.VBox16638.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16638
/-- archive line 16638: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16638 : BoxMarginAt BoxTrial.VBox16638.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16638.whole_ok BoxTrial.VBox16638.node_checks (by decide +kernel)
theorem marginK_16638 : BoxMarginAt BoxTrial.VBox16638.target (floorOfK 4000 16638 BoxTrial.VBox16638.target) :=
  boxMarginAt_mono marginAt_16638 (by decide +kernel)
open private BoxTrial.VBox16639.whole_ok BoxTrial.VBox16639.node_checks BoxTrial.VBox16639.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16639
/-- archive line 16639: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16639 : BoxMarginAt BoxTrial.VBox16639.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16639.whole_ok BoxTrial.VBox16639.node_checks (by decide +kernel)
theorem marginK_16639 : BoxMarginAt BoxTrial.VBox16639.target (floorOfK 4000 16639 BoxTrial.VBox16639.target) :=
  boxMarginAt_mono marginAt_16639 (by decide +kernel)
open private BoxTrial.VBox16641.whole_ok BoxTrial.VBox16641.node_checks BoxTrial.VBox16641.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16641
/-- archive line 16641: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16641 : BoxMarginAt BoxTrial.VBox16641.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16641.whole_ok BoxTrial.VBox16641.node_checks (by decide +kernel)
theorem marginK_16641 : BoxMarginAt BoxTrial.VBox16641.target (floorOfK 4000 16641 BoxTrial.VBox16641.target) :=
  boxMarginAt_mono marginAt_16641 (by decide +kernel)
open private BoxTrial.VBox16642.whole_ok BoxTrial.VBox16642.node_checks BoxTrial.VBox16642.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16642
/-- archive line 16642: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16642 : BoxMarginAt BoxTrial.VBox16642.target (63/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16642.whole_ok BoxTrial.VBox16642.node_checks (by decide +kernel)
theorem marginK_16642 : BoxMarginAt BoxTrial.VBox16642.target (floorOfK 4000 16642 BoxTrial.VBox16642.target) :=
  boxMarginAt_mono marginAt_16642 (by decide +kernel)
open private BoxTrial.VBox16645.whole_ok BoxTrial.VBox16645.node_checks BoxTrial.VBox16645.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16645
/-- archive line 16645: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16645 : BoxMarginAt BoxTrial.VBox16645.target (3/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16645.whole_ok BoxTrial.VBox16645.node_checks (by decide +kernel)
theorem marginK_16645 : BoxMarginAt BoxTrial.VBox16645.target (floorOfK 4000 16645 BoxTrial.VBox16645.target) :=
  boxMarginAt_mono marginAt_16645 (by decide +kernel)
open private BoxTrial.VBox16646.whole_ok BoxTrial.VBox16646.node_checks BoxTrial.VBox16646.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16646
/-- archive line 16646: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16646 : BoxMarginAt BoxTrial.VBox16646.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16646.whole_ok BoxTrial.VBox16646.node_checks (by decide +kernel)
theorem marginK_16646 : BoxMarginAt BoxTrial.VBox16646.target (floorOfK 4000 16646 BoxTrial.VBox16646.target) :=
  boxMarginAt_mono marginAt_16646 (by decide +kernel)
open private BoxTrial.VBox16648.whole_ok BoxTrial.VBox16648.node_checks BoxTrial.VBox16648.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16648
/-- archive line 16648: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16648 : BoxMarginAt BoxTrial.VBox16648.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16648.whole_ok BoxTrial.VBox16648.node_checks (by decide +kernel)
theorem marginK_16648 : BoxMarginAt BoxTrial.VBox16648.target (floorOfK 4000 16648 BoxTrial.VBox16648.target) :=
  boxMarginAt_mono marginAt_16648 (by decide +kernel)
open private BoxTrial.VBox16649.whole_ok BoxTrial.VBox16649.node_checks BoxTrial.VBox16649.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16649
/-- archive line 16649: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16649 : BoxMarginAt BoxTrial.VBox16649.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16649.whole_ok BoxTrial.VBox16649.node_checks (by decide +kernel)
theorem marginK_16649 : BoxMarginAt BoxTrial.VBox16649.target (floorOfK 4000 16649 BoxTrial.VBox16649.target) :=
  boxMarginAt_mono marginAt_16649 (by decide +kernel)
open private BoxTrial.VBox16653.whole_ok BoxTrial.VBox16653.node_checks BoxTrial.VBox16653.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16653
/-- archive line 16653: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16653 : BoxMarginAt BoxTrial.VBox16653.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16653.whole_ok BoxTrial.VBox16653.node_checks (by decide +kernel)
theorem marginK_16653 : BoxMarginAt BoxTrial.VBox16653.target (floorOfK 4000 16653 BoxTrial.VBox16653.target) :=
  boxMarginAt_mono marginAt_16653 (by decide +kernel)
open private BoxTrial.VBox16654.whole_ok BoxTrial.VBox16654.node_checks BoxTrial.VBox16654.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16654
/-- archive line 16654: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16654 : BoxMarginAt BoxTrial.VBox16654.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16654.whole_ok BoxTrial.VBox16654.node_checks (by decide +kernel)
theorem marginK_16654 : BoxMarginAt BoxTrial.VBox16654.target (floorOfK 4000 16654 BoxTrial.VBox16654.target) :=
  boxMarginAt_mono marginAt_16654 (by decide +kernel)
open private BoxTrial.VBox16656.whole_ok BoxTrial.VBox16656.node_checks BoxTrial.VBox16656.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16656
/-- archive line 16656: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16656 : BoxMarginAt BoxTrial.VBox16656.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16656.whole_ok BoxTrial.VBox16656.node_checks (by decide +kernel)
theorem marginK_16656 : BoxMarginAt BoxTrial.VBox16656.target (floorOfK 4000 16656 BoxTrial.VBox16656.target) :=
  boxMarginAt_mono marginAt_16656 (by decide +kernel)
open private BoxTrial.VBox16657.whole_ok BoxTrial.VBox16657.node_checks BoxTrial.VBox16657.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16657
/-- archive line 16657: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16657 : BoxMarginAt BoxTrial.VBox16657.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16657.whole_ok BoxTrial.VBox16657.node_checks (by decide +kernel)
theorem marginK_16657 : BoxMarginAt BoxTrial.VBox16657.target (floorOfK 4000 16657 BoxTrial.VBox16657.target) :=
  boxMarginAt_mono marginAt_16657 (by decide +kernel)
open private BoxTrial.VBox16660.whole_ok BoxTrial.VBox16660.node_checks BoxTrial.VBox16660.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16660
/-- archive line 16660: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16660 : BoxMarginAt BoxTrial.VBox16660.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16660.whole_ok BoxTrial.VBox16660.node_checks (by decide +kernel)
theorem marginK_16660 : BoxMarginAt BoxTrial.VBox16660.target (floorOfK 4000 16660 BoxTrial.VBox16660.target) :=
  boxMarginAt_mono marginAt_16660 (by decide +kernel)
open private BoxTrial.VBox16661.whole_ok BoxTrial.VBox16661.node_checks BoxTrial.VBox16661.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16661
/-- archive line 16661: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16661 : BoxMarginAt BoxTrial.VBox16661.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16661.whole_ok BoxTrial.VBox16661.node_checks (by decide +kernel)
theorem marginK_16661 : BoxMarginAt BoxTrial.VBox16661.target (floorOfK 4000 16661 BoxTrial.VBox16661.target) :=
  boxMarginAt_mono marginAt_16661 (by decide +kernel)
open private BoxTrial.VBox16663.whole_ok BoxTrial.VBox16663.node_checks BoxTrial.VBox16663.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16663
/-- archive line 16663: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16663 : BoxMarginAt BoxTrial.VBox16663.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16663.whole_ok BoxTrial.VBox16663.node_checks (by decide +kernel)
theorem marginK_16663 : BoxMarginAt BoxTrial.VBox16663.target (floorOfK 4000 16663 BoxTrial.VBox16663.target) :=
  boxMarginAt_mono marginAt_16663 (by decide +kernel)
open private BoxTrial.VBox16671.whole_ok BoxTrial.VBox16671.node_checks BoxTrial.VBox16671.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16671
/-- archive line 16671: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16671 : BoxMarginAt BoxTrial.VBox16671.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16671.whole_ok BoxTrial.VBox16671.node_checks (by decide +kernel)
theorem marginK_16671 : BoxMarginAt BoxTrial.VBox16671.target (floorOfK 4000 16671 BoxTrial.VBox16671.target) :=
  boxMarginAt_mono marginAt_16671 (by decide +kernel)
open private BoxTrial.VBox16672.whole_ok BoxTrial.VBox16672.node_checks BoxTrial.VBox16672.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16672
/-- archive line 16672: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16672 : BoxMarginAt BoxTrial.VBox16672.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16672.whole_ok BoxTrial.VBox16672.node_checks (by decide +kernel)
theorem marginK_16672 : BoxMarginAt BoxTrial.VBox16672.target (floorOfK 4000 16672 BoxTrial.VBox16672.target) :=
  boxMarginAt_mono marginAt_16672 (by decide +kernel)
open private BoxTrial.VBox16674.whole_ok BoxTrial.VBox16674.node_checks BoxTrial.VBox16674.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16674
/-- archive line 16674: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16674 : BoxMarginAt BoxTrial.VBox16674.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16674.whole_ok BoxTrial.VBox16674.node_checks (by decide +kernel)
theorem marginK_16674 : BoxMarginAt BoxTrial.VBox16674.target (floorOfK 4000 16674 BoxTrial.VBox16674.target) :=
  boxMarginAt_mono marginAt_16674 (by decide +kernel)
open private BoxTrial.VBox16675.whole_ok BoxTrial.VBox16675.node_checks BoxTrial.VBox16675.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16675
/-- archive line 16675: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16675 : BoxMarginAt BoxTrial.VBox16675.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16675.whole_ok BoxTrial.VBox16675.node_checks (by decide +kernel)
theorem marginK_16675 : BoxMarginAt BoxTrial.VBox16675.target (floorOfK 4000 16675 BoxTrial.VBox16675.target) :=
  boxMarginAt_mono marginAt_16675 (by decide +kernel)
open private BoxTrial.VBox16678.whole_ok BoxTrial.VBox16678.node_checks BoxTrial.VBox16678.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16678
/-- archive line 16678: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16678 : BoxMarginAt BoxTrial.VBox16678.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16678.whole_ok BoxTrial.VBox16678.node_checks (by decide +kernel)
theorem marginK_16678 : BoxMarginAt BoxTrial.VBox16678.target (floorOfK 4000 16678 BoxTrial.VBox16678.target) :=
  boxMarginAt_mono marginAt_16678 (by decide +kernel)
open private BoxTrial.VBox16679.whole_ok BoxTrial.VBox16679.node_checks BoxTrial.VBox16679.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16679
/-- archive line 16679: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16679 : BoxMarginAt BoxTrial.VBox16679.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox16679.whole_ok BoxTrial.VBox16679.node_checks (by decide +kernel)
theorem marginK_16679 : BoxMarginAt BoxTrial.VBox16679.target (floorOfK 4000 16679 BoxTrial.VBox16679.target) :=
  boxMarginAt_mono marginAt_16679 (by decide +kernel)
end BoxTrial.VAt_c101
