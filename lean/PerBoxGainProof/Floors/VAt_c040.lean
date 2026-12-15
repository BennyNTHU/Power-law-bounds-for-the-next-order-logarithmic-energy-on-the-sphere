import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5514
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5515
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5517
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5518
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5522
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5524
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5525
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5528
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5529
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5531
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5532
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5536
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5537
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5539
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5543
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5552
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5553
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5555
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5559
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5560
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5562
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5571
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5572
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5574
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5578
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5592
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5593
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5595
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5596
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5599
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5600
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5602
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5603
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5607
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5608
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5610
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5614
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5621
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5622
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5625
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5630
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5639
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5640
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5642
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5643
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5646
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5647
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5649
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5650
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5654
namespace BoxTrial.VAt_c040
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox5514.whole_ok BoxTrial.VBox5514.node_checks BoxTrial.VBox5514.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5514
/-- archive line 5514: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5514 : BoxMarginAt BoxTrial.VBox5514.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5514.whole_ok BoxTrial.VBox5514.node_checks (by decide +kernel)
theorem marginK_5514 : BoxMarginAt BoxTrial.VBox5514.target (floorOfK 4000 5514 BoxTrial.VBox5514.target) :=
  boxMarginAt_mono marginAt_5514 (by decide +kernel)
open private BoxTrial.VBox5515.whole_ok BoxTrial.VBox5515.node_checks BoxTrial.VBox5515.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5515
/-- archive line 5515: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5515 : BoxMarginAt BoxTrial.VBox5515.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5515.whole_ok BoxTrial.VBox5515.node_checks (by decide +kernel)
theorem marginK_5515 : BoxMarginAt BoxTrial.VBox5515.target (floorOfK 4000 5515 BoxTrial.VBox5515.target) :=
  boxMarginAt_mono marginAt_5515 (by decide +kernel)
open private BoxTrial.VBox5517.whole_ok BoxTrial.VBox5517.node_checks BoxTrial.VBox5517.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5517
/-- archive line 5517: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5517 : BoxMarginAt BoxTrial.VBox5517.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5517.whole_ok BoxTrial.VBox5517.node_checks (by decide +kernel)
theorem marginK_5517 : BoxMarginAt BoxTrial.VBox5517.target (floorOfK 4000 5517 BoxTrial.VBox5517.target) :=
  boxMarginAt_mono marginAt_5517 (by decide +kernel)
open private BoxTrial.VBox5518.whole_ok BoxTrial.VBox5518.node_checks BoxTrial.VBox5518.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5518
/-- archive line 5518: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5518 : BoxMarginAt BoxTrial.VBox5518.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5518.whole_ok BoxTrial.VBox5518.node_checks (by decide +kernel)
theorem marginK_5518 : BoxMarginAt BoxTrial.VBox5518.target (floorOfK 4000 5518 BoxTrial.VBox5518.target) :=
  boxMarginAt_mono marginAt_5518 (by decide +kernel)
open private BoxTrial.VBox5522.whole_ok BoxTrial.VBox5522.node_checks BoxTrial.VBox5522.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5522
/-- archive line 5522: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5522 : BoxMarginAt BoxTrial.VBox5522.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5522.whole_ok BoxTrial.VBox5522.node_checks (by decide +kernel)
theorem marginK_5522 : BoxMarginAt BoxTrial.VBox5522.target (floorOfK 4000 5522 BoxTrial.VBox5522.target) :=
  boxMarginAt_mono marginAt_5522 (by decide +kernel)
open private BoxTrial.VBox5524.whole_ok BoxTrial.VBox5524.node_checks BoxTrial.VBox5524.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5524
/-- archive line 5524: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5524 : BoxMarginAt BoxTrial.VBox5524.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5524.whole_ok BoxTrial.VBox5524.node_checks (by decide +kernel)
theorem marginK_5524 : BoxMarginAt BoxTrial.VBox5524.target (floorOfK 4000 5524 BoxTrial.VBox5524.target) :=
  boxMarginAt_mono marginAt_5524 (by decide +kernel)
open private BoxTrial.VBox5525.whole_ok BoxTrial.VBox5525.node_checks BoxTrial.VBox5525.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5525
/-- archive line 5525: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5525 : BoxMarginAt BoxTrial.VBox5525.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5525.whole_ok BoxTrial.VBox5525.node_checks (by decide +kernel)
theorem marginK_5525 : BoxMarginAt BoxTrial.VBox5525.target (floorOfK 4000 5525 BoxTrial.VBox5525.target) :=
  boxMarginAt_mono marginAt_5525 (by decide +kernel)
open private BoxTrial.VBox5528.whole_ok BoxTrial.VBox5528.node_checks BoxTrial.VBox5528.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5528
/-- archive line 5528: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5528 : BoxMarginAt BoxTrial.VBox5528.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5528.whole_ok BoxTrial.VBox5528.node_checks (by decide +kernel)
theorem marginK_5528 : BoxMarginAt BoxTrial.VBox5528.target (floorOfK 4000 5528 BoxTrial.VBox5528.target) :=
  boxMarginAt_mono marginAt_5528 (by decide +kernel)
open private BoxTrial.VBox5529.whole_ok BoxTrial.VBox5529.node_checks BoxTrial.VBox5529.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5529
/-- archive line 5529: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5529 : BoxMarginAt BoxTrial.VBox5529.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5529.whole_ok BoxTrial.VBox5529.node_checks (by decide +kernel)
theorem marginK_5529 : BoxMarginAt BoxTrial.VBox5529.target (floorOfK 4000 5529 BoxTrial.VBox5529.target) :=
  boxMarginAt_mono marginAt_5529 (by decide +kernel)
open private BoxTrial.VBox5531.whole_ok BoxTrial.VBox5531.node_checks BoxTrial.VBox5531.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5531
/-- archive line 5531: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5531 : BoxMarginAt BoxTrial.VBox5531.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5531.whole_ok BoxTrial.VBox5531.node_checks (by decide +kernel)
theorem marginK_5531 : BoxMarginAt BoxTrial.VBox5531.target (floorOfK 4000 5531 BoxTrial.VBox5531.target) :=
  boxMarginAt_mono marginAt_5531 (by decide +kernel)
open private BoxTrial.VBox5532.whole_ok BoxTrial.VBox5532.node_checks BoxTrial.VBox5532.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5532
/-- archive line 5532: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5532 : BoxMarginAt BoxTrial.VBox5532.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5532.whole_ok BoxTrial.VBox5532.node_checks (by decide +kernel)
theorem marginK_5532 : BoxMarginAt BoxTrial.VBox5532.target (floorOfK 4000 5532 BoxTrial.VBox5532.target) :=
  boxMarginAt_mono marginAt_5532 (by decide +kernel)
open private BoxTrial.VBox5536.whole_ok BoxTrial.VBox5536.node_checks BoxTrial.VBox5536.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5536
/-- archive line 5536: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5536 : BoxMarginAt BoxTrial.VBox5536.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5536.whole_ok BoxTrial.VBox5536.node_checks (by decide +kernel)
theorem marginK_5536 : BoxMarginAt BoxTrial.VBox5536.target (floorOfK 4000 5536 BoxTrial.VBox5536.target) :=
  boxMarginAt_mono marginAt_5536 (by decide +kernel)
open private BoxTrial.VBox5537.whole_ok BoxTrial.VBox5537.node_checks BoxTrial.VBox5537.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5537
/-- archive line 5537: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5537 : BoxMarginAt BoxTrial.VBox5537.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5537.whole_ok BoxTrial.VBox5537.node_checks (by decide +kernel)
theorem marginK_5537 : BoxMarginAt BoxTrial.VBox5537.target (floorOfK 4000 5537 BoxTrial.VBox5537.target) :=
  boxMarginAt_mono marginAt_5537 (by decide +kernel)
open private BoxTrial.VBox5539.whole_ok BoxTrial.VBox5539.node_checks BoxTrial.VBox5539.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5539
/-- archive line 5539: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5539 : BoxMarginAt BoxTrial.VBox5539.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5539.whole_ok BoxTrial.VBox5539.node_checks (by decide +kernel)
theorem marginK_5539 : BoxMarginAt BoxTrial.VBox5539.target (floorOfK 4000 5539 BoxTrial.VBox5539.target) :=
  boxMarginAt_mono marginAt_5539 (by decide +kernel)
open private BoxTrial.VBox5543.whole_ok BoxTrial.VBox5543.node_checks BoxTrial.VBox5543.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5543
/-- archive line 5543: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5543 : BoxMarginAt BoxTrial.VBox5543.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5543.whole_ok BoxTrial.VBox5543.node_checks (by decide +kernel)
theorem marginK_5543 : BoxMarginAt BoxTrial.VBox5543.target (floorOfK 4000 5543 BoxTrial.VBox5543.target) :=
  boxMarginAt_mono marginAt_5543 (by decide +kernel)
open private BoxTrial.VBox5552.whole_ok BoxTrial.VBox5552.node_checks BoxTrial.VBox5552.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5552
/-- archive line 5552: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5552 : BoxMarginAt BoxTrial.VBox5552.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5552.whole_ok BoxTrial.VBox5552.node_checks (by decide +kernel)
theorem marginK_5552 : BoxMarginAt BoxTrial.VBox5552.target (floorOfK 4000 5552 BoxTrial.VBox5552.target) :=
  boxMarginAt_mono marginAt_5552 (by decide +kernel)
open private BoxTrial.VBox5553.whole_ok BoxTrial.VBox5553.node_checks BoxTrial.VBox5553.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5553
/-- archive line 5553: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5553 : BoxMarginAt BoxTrial.VBox5553.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5553.whole_ok BoxTrial.VBox5553.node_checks (by decide +kernel)
theorem marginK_5553 : BoxMarginAt BoxTrial.VBox5553.target (floorOfK 4000 5553 BoxTrial.VBox5553.target) :=
  boxMarginAt_mono marginAt_5553 (by decide +kernel)
open private BoxTrial.VBox5555.whole_ok BoxTrial.VBox5555.node_checks BoxTrial.VBox5555.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5555
/-- archive line 5555: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5555 : BoxMarginAt BoxTrial.VBox5555.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5555.whole_ok BoxTrial.VBox5555.node_checks (by decide +kernel)
theorem marginK_5555 : BoxMarginAt BoxTrial.VBox5555.target (floorOfK 4000 5555 BoxTrial.VBox5555.target) :=
  boxMarginAt_mono marginAt_5555 (by decide +kernel)
open private BoxTrial.VBox5559.whole_ok BoxTrial.VBox5559.node_checks BoxTrial.VBox5559.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5559
/-- archive line 5559: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5559 : BoxMarginAt BoxTrial.VBox5559.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5559.whole_ok BoxTrial.VBox5559.node_checks (by decide +kernel)
theorem marginK_5559 : BoxMarginAt BoxTrial.VBox5559.target (floorOfK 4000 5559 BoxTrial.VBox5559.target) :=
  boxMarginAt_mono marginAt_5559 (by decide +kernel)
open private BoxTrial.VBox5560.whole_ok BoxTrial.VBox5560.node_checks BoxTrial.VBox5560.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5560
/-- archive line 5560: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5560 : BoxMarginAt BoxTrial.VBox5560.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5560.whole_ok BoxTrial.VBox5560.node_checks (by decide +kernel)
theorem marginK_5560 : BoxMarginAt BoxTrial.VBox5560.target (floorOfK 4000 5560 BoxTrial.VBox5560.target) :=
  boxMarginAt_mono marginAt_5560 (by decide +kernel)
open private BoxTrial.VBox5562.whole_ok BoxTrial.VBox5562.node_checks BoxTrial.VBox5562.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5562
/-- archive line 5562: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5562 : BoxMarginAt BoxTrial.VBox5562.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5562.whole_ok BoxTrial.VBox5562.node_checks (by decide +kernel)
theorem marginK_5562 : BoxMarginAt BoxTrial.VBox5562.target (floorOfK 4000 5562 BoxTrial.VBox5562.target) :=
  boxMarginAt_mono marginAt_5562 (by decide +kernel)
open private BoxTrial.VBox5571.whole_ok BoxTrial.VBox5571.node_checks BoxTrial.VBox5571.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5571
/-- archive line 5571: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5571 : BoxMarginAt BoxTrial.VBox5571.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5571.whole_ok BoxTrial.VBox5571.node_checks (by decide +kernel)
theorem marginK_5571 : BoxMarginAt BoxTrial.VBox5571.target (floorOfK 4000 5571 BoxTrial.VBox5571.target) :=
  boxMarginAt_mono marginAt_5571 (by decide +kernel)
open private BoxTrial.VBox5572.whole_ok BoxTrial.VBox5572.node_checks BoxTrial.VBox5572.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5572
/-- archive line 5572: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5572 : BoxMarginAt BoxTrial.VBox5572.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5572.whole_ok BoxTrial.VBox5572.node_checks (by decide +kernel)
theorem marginK_5572 : BoxMarginAt BoxTrial.VBox5572.target (floorOfK 4000 5572 BoxTrial.VBox5572.target) :=
  boxMarginAt_mono marginAt_5572 (by decide +kernel)
open private BoxTrial.VBox5574.whole_ok BoxTrial.VBox5574.node_checks BoxTrial.VBox5574.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5574
/-- archive line 5574: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5574 : BoxMarginAt BoxTrial.VBox5574.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5574.whole_ok BoxTrial.VBox5574.node_checks (by decide +kernel)
theorem marginK_5574 : BoxMarginAt BoxTrial.VBox5574.target (floorOfK 4000 5574 BoxTrial.VBox5574.target) :=
  boxMarginAt_mono marginAt_5574 (by decide +kernel)
open private BoxTrial.VBox5578.whole_ok BoxTrial.VBox5578.node_checks BoxTrial.VBox5578.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5578
/-- archive line 5578: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5578 : BoxMarginAt BoxTrial.VBox5578.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5578.whole_ok BoxTrial.VBox5578.node_checks (by decide +kernel)
theorem marginK_5578 : BoxMarginAt BoxTrial.VBox5578.target (floorOfK 4000 5578 BoxTrial.VBox5578.target) :=
  boxMarginAt_mono marginAt_5578 (by decide +kernel)
open private BoxTrial.VBox5592.whole_ok BoxTrial.VBox5592.node_checks BoxTrial.VBox5592.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5592
/-- archive line 5592: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5592 : BoxMarginAt BoxTrial.VBox5592.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5592.whole_ok BoxTrial.VBox5592.node_checks (by decide +kernel)
theorem marginK_5592 : BoxMarginAt BoxTrial.VBox5592.target (floorOfK 4000 5592 BoxTrial.VBox5592.target) :=
  boxMarginAt_mono marginAt_5592 (by decide +kernel)
open private BoxTrial.VBox5593.whole_ok BoxTrial.VBox5593.node_checks BoxTrial.VBox5593.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5593
/-- archive line 5593: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5593 : BoxMarginAt BoxTrial.VBox5593.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5593.whole_ok BoxTrial.VBox5593.node_checks (by decide +kernel)
theorem marginK_5593 : BoxMarginAt BoxTrial.VBox5593.target (floorOfK 4000 5593 BoxTrial.VBox5593.target) :=
  boxMarginAt_mono marginAt_5593 (by decide +kernel)
open private BoxTrial.VBox5595.whole_ok BoxTrial.VBox5595.node_checks BoxTrial.VBox5595.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5595
/-- archive line 5595: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5595 : BoxMarginAt BoxTrial.VBox5595.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5595.whole_ok BoxTrial.VBox5595.node_checks (by decide +kernel)
theorem marginK_5595 : BoxMarginAt BoxTrial.VBox5595.target (floorOfK 4000 5595 BoxTrial.VBox5595.target) :=
  boxMarginAt_mono marginAt_5595 (by decide +kernel)
open private BoxTrial.VBox5596.whole_ok BoxTrial.VBox5596.node_checks BoxTrial.VBox5596.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5596
/-- archive line 5596: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5596 : BoxMarginAt BoxTrial.VBox5596.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5596.whole_ok BoxTrial.VBox5596.node_checks (by decide +kernel)
theorem marginK_5596 : BoxMarginAt BoxTrial.VBox5596.target (floorOfK 4000 5596 BoxTrial.VBox5596.target) :=
  boxMarginAt_mono marginAt_5596 (by decide +kernel)
open private BoxTrial.VBox5599.whole_ok BoxTrial.VBox5599.node_checks BoxTrial.VBox5599.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5599
/-- archive line 5599: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5599 : BoxMarginAt BoxTrial.VBox5599.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5599.whole_ok BoxTrial.VBox5599.node_checks (by decide +kernel)
theorem marginK_5599 : BoxMarginAt BoxTrial.VBox5599.target (floorOfK 4000 5599 BoxTrial.VBox5599.target) :=
  boxMarginAt_mono marginAt_5599 (by decide +kernel)
open private BoxTrial.VBox5600.whole_ok BoxTrial.VBox5600.node_checks BoxTrial.VBox5600.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5600
/-- archive line 5600: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5600 : BoxMarginAt BoxTrial.VBox5600.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5600.whole_ok BoxTrial.VBox5600.node_checks (by decide +kernel)
theorem marginK_5600 : BoxMarginAt BoxTrial.VBox5600.target (floorOfK 4000 5600 BoxTrial.VBox5600.target) :=
  boxMarginAt_mono marginAt_5600 (by decide +kernel)
open private BoxTrial.VBox5602.whole_ok BoxTrial.VBox5602.node_checks BoxTrial.VBox5602.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5602
/-- archive line 5602: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5602 : BoxMarginAt BoxTrial.VBox5602.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5602.whole_ok BoxTrial.VBox5602.node_checks (by decide +kernel)
theorem marginK_5602 : BoxMarginAt BoxTrial.VBox5602.target (floorOfK 4000 5602 BoxTrial.VBox5602.target) :=
  boxMarginAt_mono marginAt_5602 (by decide +kernel)
open private BoxTrial.VBox5603.whole_ok BoxTrial.VBox5603.node_checks BoxTrial.VBox5603.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5603
/-- archive line 5603: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5603 : BoxMarginAt BoxTrial.VBox5603.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5603.whole_ok BoxTrial.VBox5603.node_checks (by decide +kernel)
theorem marginK_5603 : BoxMarginAt BoxTrial.VBox5603.target (floorOfK 4000 5603 BoxTrial.VBox5603.target) :=
  boxMarginAt_mono marginAt_5603 (by decide +kernel)
open private BoxTrial.VBox5607.whole_ok BoxTrial.VBox5607.node_checks BoxTrial.VBox5607.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5607
/-- archive line 5607: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5607 : BoxMarginAt BoxTrial.VBox5607.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5607.whole_ok BoxTrial.VBox5607.node_checks (by decide +kernel)
theorem marginK_5607 : BoxMarginAt BoxTrial.VBox5607.target (floorOfK 4000 5607 BoxTrial.VBox5607.target) :=
  boxMarginAt_mono marginAt_5607 (by decide +kernel)
open private BoxTrial.VBox5608.whole_ok BoxTrial.VBox5608.node_checks BoxTrial.VBox5608.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5608
/-- archive line 5608: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5608 : BoxMarginAt BoxTrial.VBox5608.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5608.whole_ok BoxTrial.VBox5608.node_checks (by decide +kernel)
theorem marginK_5608 : BoxMarginAt BoxTrial.VBox5608.target (floorOfK 4000 5608 BoxTrial.VBox5608.target) :=
  boxMarginAt_mono marginAt_5608 (by decide +kernel)
open private BoxTrial.VBox5610.whole_ok BoxTrial.VBox5610.node_checks BoxTrial.VBox5610.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5610
/-- archive line 5610: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5610 : BoxMarginAt BoxTrial.VBox5610.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5610.whole_ok BoxTrial.VBox5610.node_checks (by decide +kernel)
theorem marginK_5610 : BoxMarginAt BoxTrial.VBox5610.target (floorOfK 4000 5610 BoxTrial.VBox5610.target) :=
  boxMarginAt_mono marginAt_5610 (by decide +kernel)
open private BoxTrial.VBox5614.whole_ok BoxTrial.VBox5614.node_checks BoxTrial.VBox5614.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5614
/-- archive line 5614: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5614 : BoxMarginAt BoxTrial.VBox5614.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5614.whole_ok BoxTrial.VBox5614.node_checks (by decide +kernel)
theorem marginK_5614 : BoxMarginAt BoxTrial.VBox5614.target (floorOfK 4000 5614 BoxTrial.VBox5614.target) :=
  boxMarginAt_mono marginAt_5614 (by decide +kernel)
open private BoxTrial.VBox5621.whole_ok BoxTrial.VBox5621.node_checks BoxTrial.VBox5621.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5621
/-- archive line 5621: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5621 : BoxMarginAt BoxTrial.VBox5621.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5621.whole_ok BoxTrial.VBox5621.node_checks (by decide +kernel)
theorem marginK_5621 : BoxMarginAt BoxTrial.VBox5621.target (floorOfK 4000 5621 BoxTrial.VBox5621.target) :=
  boxMarginAt_mono marginAt_5621 (by decide +kernel)
open private BoxTrial.VBox5622.whole_ok BoxTrial.VBox5622.node_checks BoxTrial.VBox5622.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5622
/-- archive line 5622: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5622 : BoxMarginAt BoxTrial.VBox5622.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5622.whole_ok BoxTrial.VBox5622.node_checks (by decide +kernel)
theorem marginK_5622 : BoxMarginAt BoxTrial.VBox5622.target (floorOfK 4000 5622 BoxTrial.VBox5622.target) :=
  boxMarginAt_mono marginAt_5622 (by decide +kernel)
open private BoxTrial.VBox5625.whole_ok BoxTrial.VBox5625.node_checks BoxTrial.VBox5625.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5625
/-- archive line 5625: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5625 : BoxMarginAt BoxTrial.VBox5625.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5625.whole_ok BoxTrial.VBox5625.node_checks (by decide +kernel)
theorem marginK_5625 : BoxMarginAt BoxTrial.VBox5625.target (floorOfK 4000 5625 BoxTrial.VBox5625.target) :=
  boxMarginAt_mono marginAt_5625 (by decide +kernel)
open private BoxTrial.VBox5630.whole_ok BoxTrial.VBox5630.node_checks BoxTrial.VBox5630.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5630
/-- archive line 5630: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5630 : BoxMarginAt BoxTrial.VBox5630.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5630.whole_ok BoxTrial.VBox5630.node_checks (by decide +kernel)
theorem marginK_5630 : BoxMarginAt BoxTrial.VBox5630.target (floorOfK 4000 5630 BoxTrial.VBox5630.target) :=
  boxMarginAt_mono marginAt_5630 (by decide +kernel)
open private BoxTrial.VBox5639.whole_ok BoxTrial.VBox5639.node_checks BoxTrial.VBox5639.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5639
/-- archive line 5639: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5639 : BoxMarginAt BoxTrial.VBox5639.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5639.whole_ok BoxTrial.VBox5639.node_checks (by decide +kernel)
theorem marginK_5639 : BoxMarginAt BoxTrial.VBox5639.target (floorOfK 4000 5639 BoxTrial.VBox5639.target) :=
  boxMarginAt_mono marginAt_5639 (by decide +kernel)
open private BoxTrial.VBox5640.whole_ok BoxTrial.VBox5640.node_checks BoxTrial.VBox5640.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5640
/-- archive line 5640: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5640 : BoxMarginAt BoxTrial.VBox5640.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5640.whole_ok BoxTrial.VBox5640.node_checks (by decide +kernel)
theorem marginK_5640 : BoxMarginAt BoxTrial.VBox5640.target (floorOfK 4000 5640 BoxTrial.VBox5640.target) :=
  boxMarginAt_mono marginAt_5640 (by decide +kernel)
open private BoxTrial.VBox5642.whole_ok BoxTrial.VBox5642.node_checks BoxTrial.VBox5642.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5642
/-- archive line 5642: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5642 : BoxMarginAt BoxTrial.VBox5642.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5642.whole_ok BoxTrial.VBox5642.node_checks (by decide +kernel)
theorem marginK_5642 : BoxMarginAt BoxTrial.VBox5642.target (floorOfK 4000 5642 BoxTrial.VBox5642.target) :=
  boxMarginAt_mono marginAt_5642 (by decide +kernel)
open private BoxTrial.VBox5643.whole_ok BoxTrial.VBox5643.node_checks BoxTrial.VBox5643.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5643
/-- archive line 5643: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5643 : BoxMarginAt BoxTrial.VBox5643.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5643.whole_ok BoxTrial.VBox5643.node_checks (by decide +kernel)
theorem marginK_5643 : BoxMarginAt BoxTrial.VBox5643.target (floorOfK 4000 5643 BoxTrial.VBox5643.target) :=
  boxMarginAt_mono marginAt_5643 (by decide +kernel)
open private BoxTrial.VBox5646.whole_ok BoxTrial.VBox5646.node_checks BoxTrial.VBox5646.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5646
/-- archive line 5646: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5646 : BoxMarginAt BoxTrial.VBox5646.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5646.whole_ok BoxTrial.VBox5646.node_checks (by decide +kernel)
theorem marginK_5646 : BoxMarginAt BoxTrial.VBox5646.target (floorOfK 4000 5646 BoxTrial.VBox5646.target) :=
  boxMarginAt_mono marginAt_5646 (by decide +kernel)
open private BoxTrial.VBox5647.whole_ok BoxTrial.VBox5647.node_checks BoxTrial.VBox5647.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5647
/-- archive line 5647: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5647 : BoxMarginAt BoxTrial.VBox5647.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5647.whole_ok BoxTrial.VBox5647.node_checks (by decide +kernel)
theorem marginK_5647 : BoxMarginAt BoxTrial.VBox5647.target (floorOfK 4000 5647 BoxTrial.VBox5647.target) :=
  boxMarginAt_mono marginAt_5647 (by decide +kernel)
open private BoxTrial.VBox5649.whole_ok BoxTrial.VBox5649.node_checks BoxTrial.VBox5649.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5649
/-- archive line 5649: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5649 : BoxMarginAt BoxTrial.VBox5649.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5649.whole_ok BoxTrial.VBox5649.node_checks (by decide +kernel)
theorem marginK_5649 : BoxMarginAt BoxTrial.VBox5649.target (floorOfK 4000 5649 BoxTrial.VBox5649.target) :=
  boxMarginAt_mono marginAt_5649 (by decide +kernel)
open private BoxTrial.VBox5650.whole_ok BoxTrial.VBox5650.node_checks BoxTrial.VBox5650.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5650
/-- archive line 5650: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5650 : BoxMarginAt BoxTrial.VBox5650.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5650.whole_ok BoxTrial.VBox5650.node_checks (by decide +kernel)
theorem marginK_5650 : BoxMarginAt BoxTrial.VBox5650.target (floorOfK 4000 5650 BoxTrial.VBox5650.target) :=
  boxMarginAt_mono marginAt_5650 (by decide +kernel)
open private BoxTrial.VBox5654.whole_ok BoxTrial.VBox5654.node_checks BoxTrial.VBox5654.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5654
/-- archive line 5654: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5654 : BoxMarginAt BoxTrial.VBox5654.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5654.whole_ok BoxTrial.VBox5654.node_checks (by decide +kernel)
theorem marginK_5654 : BoxMarginAt BoxTrial.VBox5654.target (floorOfK 4000 5654 BoxTrial.VBox5654.target) :=
  boxMarginAt_mono marginAt_5654 (by decide +kernel)
end BoxTrial.VAt_c040
