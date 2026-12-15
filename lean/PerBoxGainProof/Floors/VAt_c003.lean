import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox529
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox530
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox533
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox534
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox537
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox538
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox540
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox541
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox544
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox546
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox548
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox549
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox552
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox553
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox556
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox557
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox559
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox560
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox566
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox567
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox569
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox570
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox573
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox575
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox576
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox578
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox580
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox581
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox585
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox587
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox588
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox590
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox592
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox593
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox597
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox598
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox600
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox601
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox604
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox605
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox607
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox609
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox610
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox615
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox616
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox618
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox619
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox623
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox624
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox626
namespace BoxTrial.VAt_c003
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox529.whole_ok BoxTrial.VBox529.node_checks BoxTrial.VBox529.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox529
/-- archive line 529: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_529 : BoxMarginAt BoxTrial.VBox529.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox529.whole_ok BoxTrial.VBox529.node_checks (by decide +kernel)
theorem marginK_529 : BoxMarginAt BoxTrial.VBox529.target (floorOfK 4000 529 BoxTrial.VBox529.target) :=
  boxMarginAt_mono marginAt_529 (by decide +kernel)
open private BoxTrial.VBox530.whole_ok BoxTrial.VBox530.node_checks BoxTrial.VBox530.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox530
/-- archive line 530: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_530 : BoxMarginAt BoxTrial.VBox530.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox530.whole_ok BoxTrial.VBox530.node_checks (by decide +kernel)
theorem marginK_530 : BoxMarginAt BoxTrial.VBox530.target (floorOfK 4000 530 BoxTrial.VBox530.target) :=
  boxMarginAt_mono marginAt_530 (by decide +kernel)
open private BoxTrial.VBox533.whole_ok BoxTrial.VBox533.node_checks BoxTrial.VBox533.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox533
/-- archive line 533: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_533 : BoxMarginAt BoxTrial.VBox533.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox533.whole_ok BoxTrial.VBox533.node_checks (by decide +kernel)
theorem marginK_533 : BoxMarginAt BoxTrial.VBox533.target (floorOfK 4000 533 BoxTrial.VBox533.target) :=
  boxMarginAt_mono marginAt_533 (by decide +kernel)
open private BoxTrial.VBox534.whole_ok BoxTrial.VBox534.node_checks BoxTrial.VBox534.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox534
/-- archive line 534: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_534 : BoxMarginAt BoxTrial.VBox534.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox534.whole_ok BoxTrial.VBox534.node_checks (by decide +kernel)
theorem marginK_534 : BoxMarginAt BoxTrial.VBox534.target (floorOfK 4000 534 BoxTrial.VBox534.target) :=
  boxMarginAt_mono marginAt_534 (by decide +kernel)
open private BoxTrial.VBox537.whole_ok BoxTrial.VBox537.node_checks BoxTrial.VBox537.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox537
/-- archive line 537: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_537 : BoxMarginAt BoxTrial.VBox537.target (19/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox537.whole_ok BoxTrial.VBox537.node_checks (by decide +kernel)
theorem marginK_537 : BoxMarginAt BoxTrial.VBox537.target (floorOfK 4000 537 BoxTrial.VBox537.target) :=
  boxMarginAt_mono marginAt_537 (by decide +kernel)
open private BoxTrial.VBox538.whole_ok BoxTrial.VBox538.node_checks BoxTrial.VBox538.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox538
/-- archive line 538: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_538 : BoxMarginAt BoxTrial.VBox538.target (37/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox538.whole_ok BoxTrial.VBox538.node_checks (by decide +kernel)
theorem marginK_538 : BoxMarginAt BoxTrial.VBox538.target (floorOfK 4000 538 BoxTrial.VBox538.target) :=
  boxMarginAt_mono marginAt_538 (by decide +kernel)
open private BoxTrial.VBox540.whole_ok BoxTrial.VBox540.node_checks BoxTrial.VBox540.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox540
/-- archive line 540: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_540 : BoxMarginAt BoxTrial.VBox540.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox540.whole_ok BoxTrial.VBox540.node_checks (by decide +kernel)
theorem marginK_540 : BoxMarginAt BoxTrial.VBox540.target (floorOfK 4000 540 BoxTrial.VBox540.target) :=
  boxMarginAt_mono marginAt_540 (by decide +kernel)
open private BoxTrial.VBox541.whole_ok BoxTrial.VBox541.node_checks BoxTrial.VBox541.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox541
/-- archive line 541: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_541 : BoxMarginAt BoxTrial.VBox541.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox541.whole_ok BoxTrial.VBox541.node_checks (by decide +kernel)
theorem marginK_541 : BoxMarginAt BoxTrial.VBox541.target (floorOfK 4000 541 BoxTrial.VBox541.target) :=
  boxMarginAt_mono marginAt_541 (by decide +kernel)
open private BoxTrial.VBox544.whole_ok BoxTrial.VBox544.node_checks BoxTrial.VBox544.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox544
/-- archive line 544: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_544 : BoxMarginAt BoxTrial.VBox544.target (91/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox544.whole_ok BoxTrial.VBox544.node_checks (by decide +kernel)
theorem marginK_544 : BoxMarginAt BoxTrial.VBox544.target (floorOfK 4000 544 BoxTrial.VBox544.target) :=
  boxMarginAt_mono marginAt_544 (by decide +kernel)
open private BoxTrial.VBox546.whole_ok BoxTrial.VBox546.node_checks BoxTrial.VBox546.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox546
/-- archive line 546: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_546 : BoxMarginAt BoxTrial.VBox546.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox546.whole_ok BoxTrial.VBox546.node_checks (by decide +kernel)
theorem marginK_546 : BoxMarginAt BoxTrial.VBox546.target (floorOfK 4000 546 BoxTrial.VBox546.target) :=
  boxMarginAt_mono marginAt_546 (by decide +kernel)
open private BoxTrial.VBox548.whole_ok BoxTrial.VBox548.node_checks BoxTrial.VBox548.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox548
/-- archive line 548: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_548 : BoxMarginAt BoxTrial.VBox548.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox548.whole_ok BoxTrial.VBox548.node_checks (by decide +kernel)
theorem marginK_548 : BoxMarginAt BoxTrial.VBox548.target (floorOfK 4000 548 BoxTrial.VBox548.target) :=
  boxMarginAt_mono marginAt_548 (by decide +kernel)
open private BoxTrial.VBox549.whole_ok BoxTrial.VBox549.node_checks BoxTrial.VBox549.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox549
/-- archive line 549: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_549 : BoxMarginAt BoxTrial.VBox549.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox549.whole_ok BoxTrial.VBox549.node_checks (by decide +kernel)
theorem marginK_549 : BoxMarginAt BoxTrial.VBox549.target (floorOfK 4000 549 BoxTrial.VBox549.target) :=
  boxMarginAt_mono marginAt_549 (by decide +kernel)
open private BoxTrial.VBox552.whole_ok BoxTrial.VBox552.node_checks BoxTrial.VBox552.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox552
/-- archive line 552: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_552 : BoxMarginAt BoxTrial.VBox552.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox552.whole_ok BoxTrial.VBox552.node_checks (by decide +kernel)
theorem marginK_552 : BoxMarginAt BoxTrial.VBox552.target (floorOfK 4000 552 BoxTrial.VBox552.target) :=
  boxMarginAt_mono marginAt_552 (by decide +kernel)
open private BoxTrial.VBox553.whole_ok BoxTrial.VBox553.node_checks BoxTrial.VBox553.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox553
/-- archive line 553: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_553 : BoxMarginAt BoxTrial.VBox553.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox553.whole_ok BoxTrial.VBox553.node_checks (by decide +kernel)
theorem marginK_553 : BoxMarginAt BoxTrial.VBox553.target (floorOfK 4000 553 BoxTrial.VBox553.target) :=
  boxMarginAt_mono marginAt_553 (by decide +kernel)
open private BoxTrial.VBox556.whole_ok BoxTrial.VBox556.node_checks BoxTrial.VBox556.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox556
/-- archive line 556: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_556 : BoxMarginAt BoxTrial.VBox556.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox556.whole_ok BoxTrial.VBox556.node_checks (by decide +kernel)
theorem marginK_556 : BoxMarginAt BoxTrial.VBox556.target (floorOfK 4000 556 BoxTrial.VBox556.target) :=
  boxMarginAt_mono marginAt_556 (by decide +kernel)
open private BoxTrial.VBox557.whole_ok BoxTrial.VBox557.node_checks BoxTrial.VBox557.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox557
/-- archive line 557: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_557 : BoxMarginAt BoxTrial.VBox557.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox557.whole_ok BoxTrial.VBox557.node_checks (by decide +kernel)
theorem marginK_557 : BoxMarginAt BoxTrial.VBox557.target (floorOfK 4000 557 BoxTrial.VBox557.target) :=
  boxMarginAt_mono marginAt_557 (by decide +kernel)
open private BoxTrial.VBox559.whole_ok BoxTrial.VBox559.node_checks BoxTrial.VBox559.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox559
/-- archive line 559: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_559 : BoxMarginAt BoxTrial.VBox559.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox559.whole_ok BoxTrial.VBox559.node_checks (by decide +kernel)
theorem marginK_559 : BoxMarginAt BoxTrial.VBox559.target (floorOfK 4000 559 BoxTrial.VBox559.target) :=
  boxMarginAt_mono marginAt_559 (by decide +kernel)
open private BoxTrial.VBox560.whole_ok BoxTrial.VBox560.node_checks BoxTrial.VBox560.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox560
/-- archive line 560: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_560 : BoxMarginAt BoxTrial.VBox560.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox560.whole_ok BoxTrial.VBox560.node_checks (by decide +kernel)
theorem marginK_560 : BoxMarginAt BoxTrial.VBox560.target (floorOfK 4000 560 BoxTrial.VBox560.target) :=
  boxMarginAt_mono marginAt_560 (by decide +kernel)
open private BoxTrial.VBox566.whole_ok BoxTrial.VBox566.node_checks BoxTrial.VBox566.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox566
/-- archive line 566: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_566 : BoxMarginAt BoxTrial.VBox566.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox566.whole_ok BoxTrial.VBox566.node_checks (by decide +kernel)
theorem marginK_566 : BoxMarginAt BoxTrial.VBox566.target (floorOfK 4000 566 BoxTrial.VBox566.target) :=
  boxMarginAt_mono marginAt_566 (by decide +kernel)
open private BoxTrial.VBox567.whole_ok BoxTrial.VBox567.node_checks BoxTrial.VBox567.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox567
/-- archive line 567: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_567 : BoxMarginAt BoxTrial.VBox567.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox567.whole_ok BoxTrial.VBox567.node_checks (by decide +kernel)
theorem marginK_567 : BoxMarginAt BoxTrial.VBox567.target (floorOfK 4000 567 BoxTrial.VBox567.target) :=
  boxMarginAt_mono marginAt_567 (by decide +kernel)
open private BoxTrial.VBox569.whole_ok BoxTrial.VBox569.node_checks BoxTrial.VBox569.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox569
/-- archive line 569: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_569 : BoxMarginAt BoxTrial.VBox569.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox569.whole_ok BoxTrial.VBox569.node_checks (by decide +kernel)
theorem marginK_569 : BoxMarginAt BoxTrial.VBox569.target (floorOfK 4000 569 BoxTrial.VBox569.target) :=
  boxMarginAt_mono marginAt_569 (by decide +kernel)
open private BoxTrial.VBox570.whole_ok BoxTrial.VBox570.node_checks BoxTrial.VBox570.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox570
/-- archive line 570: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_570 : BoxMarginAt BoxTrial.VBox570.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox570.whole_ok BoxTrial.VBox570.node_checks (by decide +kernel)
theorem marginK_570 : BoxMarginAt BoxTrial.VBox570.target (floorOfK 4000 570 BoxTrial.VBox570.target) :=
  boxMarginAt_mono marginAt_570 (by decide +kernel)
open private BoxTrial.VBox573.whole_ok BoxTrial.VBox573.node_checks BoxTrial.VBox573.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox573
/-- archive line 573: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_573 : BoxMarginAt BoxTrial.VBox573.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox573.whole_ok BoxTrial.VBox573.node_checks (by decide +kernel)
theorem marginK_573 : BoxMarginAt BoxTrial.VBox573.target (floorOfK 4000 573 BoxTrial.VBox573.target) :=
  boxMarginAt_mono marginAt_573 (by decide +kernel)
open private BoxTrial.VBox575.whole_ok BoxTrial.VBox575.node_checks BoxTrial.VBox575.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox575
/-- archive line 575: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_575 : BoxMarginAt BoxTrial.VBox575.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox575.whole_ok BoxTrial.VBox575.node_checks (by decide +kernel)
theorem marginK_575 : BoxMarginAt BoxTrial.VBox575.target (floorOfK 4000 575 BoxTrial.VBox575.target) :=
  boxMarginAt_mono marginAt_575 (by decide +kernel)
open private BoxTrial.VBox576.whole_ok BoxTrial.VBox576.node_checks BoxTrial.VBox576.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox576
/-- archive line 576: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_576 : BoxMarginAt BoxTrial.VBox576.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox576.whole_ok BoxTrial.VBox576.node_checks (by decide +kernel)
theorem marginK_576 : BoxMarginAt BoxTrial.VBox576.target (floorOfK 4000 576 BoxTrial.VBox576.target) :=
  boxMarginAt_mono marginAt_576 (by decide +kernel)
open private BoxTrial.VBox578.whole_ok BoxTrial.VBox578.node_checks BoxTrial.VBox578.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox578
/-- archive line 578: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_578 : BoxMarginAt BoxTrial.VBox578.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox578.whole_ok BoxTrial.VBox578.node_checks (by decide +kernel)
theorem marginK_578 : BoxMarginAt BoxTrial.VBox578.target (floorOfK 4000 578 BoxTrial.VBox578.target) :=
  boxMarginAt_mono marginAt_578 (by decide +kernel)
open private BoxTrial.VBox580.whole_ok BoxTrial.VBox580.node_checks BoxTrial.VBox580.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox580
/-- archive line 580: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_580 : BoxMarginAt BoxTrial.VBox580.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox580.whole_ok BoxTrial.VBox580.node_checks (by decide +kernel)
theorem marginK_580 : BoxMarginAt BoxTrial.VBox580.target (floorOfK 4000 580 BoxTrial.VBox580.target) :=
  boxMarginAt_mono marginAt_580 (by decide +kernel)
open private BoxTrial.VBox581.whole_ok BoxTrial.VBox581.node_checks BoxTrial.VBox581.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox581
/-- archive line 581: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_581 : BoxMarginAt BoxTrial.VBox581.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox581.whole_ok BoxTrial.VBox581.node_checks (by decide +kernel)
theorem marginK_581 : BoxMarginAt BoxTrial.VBox581.target (floorOfK 4000 581 BoxTrial.VBox581.target) :=
  boxMarginAt_mono marginAt_581 (by decide +kernel)
open private BoxTrial.VBox585.whole_ok BoxTrial.VBox585.node_checks BoxTrial.VBox585.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox585
/-- archive line 585: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_585 : BoxMarginAt BoxTrial.VBox585.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox585.whole_ok BoxTrial.VBox585.node_checks (by decide +kernel)
theorem marginK_585 : BoxMarginAt BoxTrial.VBox585.target (floorOfK 4000 585 BoxTrial.VBox585.target) :=
  boxMarginAt_mono marginAt_585 (by decide +kernel)
open private BoxTrial.VBox587.whole_ok BoxTrial.VBox587.node_checks BoxTrial.VBox587.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox587
/-- archive line 587: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_587 : BoxMarginAt BoxTrial.VBox587.target (1/25 : ℚ) :=
  valueMarginAt BoxTrial.VBox587.whole_ok BoxTrial.VBox587.node_checks (by decide +kernel)
theorem marginK_587 : BoxMarginAt BoxTrial.VBox587.target (floorOfK 4000 587 BoxTrial.VBox587.target) :=
  boxMarginAt_mono marginAt_587 (by decide +kernel)
open private BoxTrial.VBox588.whole_ok BoxTrial.VBox588.node_checks BoxTrial.VBox588.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox588
/-- archive line 588: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_588 : BoxMarginAt BoxTrial.VBox588.target (19/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox588.whole_ok BoxTrial.VBox588.node_checks (by decide +kernel)
theorem marginK_588 : BoxMarginAt BoxTrial.VBox588.target (floorOfK 4000 588 BoxTrial.VBox588.target) :=
  boxMarginAt_mono marginAt_588 (by decide +kernel)
open private BoxTrial.VBox590.whole_ok BoxTrial.VBox590.node_checks BoxTrial.VBox590.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox590
/-- archive line 590: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_590 : BoxMarginAt BoxTrial.VBox590.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox590.whole_ok BoxTrial.VBox590.node_checks (by decide +kernel)
theorem marginK_590 : BoxMarginAt BoxTrial.VBox590.target (floorOfK 4000 590 BoxTrial.VBox590.target) :=
  boxMarginAt_mono marginAt_590 (by decide +kernel)
open private BoxTrial.VBox592.whole_ok BoxTrial.VBox592.node_checks BoxTrial.VBox592.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox592
/-- archive line 592: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_592 : BoxMarginAt BoxTrial.VBox592.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox592.whole_ok BoxTrial.VBox592.node_checks (by decide +kernel)
theorem marginK_592 : BoxMarginAt BoxTrial.VBox592.target (floorOfK 4000 592 BoxTrial.VBox592.target) :=
  boxMarginAt_mono marginAt_592 (by decide +kernel)
open private BoxTrial.VBox593.whole_ok BoxTrial.VBox593.node_checks BoxTrial.VBox593.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox593
/-- archive line 593: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_593 : BoxMarginAt BoxTrial.VBox593.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox593.whole_ok BoxTrial.VBox593.node_checks (by decide +kernel)
theorem marginK_593 : BoxMarginAt BoxTrial.VBox593.target (floorOfK 4000 593 BoxTrial.VBox593.target) :=
  boxMarginAt_mono marginAt_593 (by decide +kernel)
open private BoxTrial.VBox597.whole_ok BoxTrial.VBox597.node_checks BoxTrial.VBox597.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox597
/-- archive line 597: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_597 : BoxMarginAt BoxTrial.VBox597.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox597.whole_ok BoxTrial.VBox597.node_checks (by decide +kernel)
theorem marginK_597 : BoxMarginAt BoxTrial.VBox597.target (floorOfK 4000 597 BoxTrial.VBox597.target) :=
  boxMarginAt_mono marginAt_597 (by decide +kernel)
open private BoxTrial.VBox598.whole_ok BoxTrial.VBox598.node_checks BoxTrial.VBox598.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox598
/-- archive line 598: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_598 : BoxMarginAt BoxTrial.VBox598.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox598.whole_ok BoxTrial.VBox598.node_checks (by decide +kernel)
theorem marginK_598 : BoxMarginAt BoxTrial.VBox598.target (floorOfK 4000 598 BoxTrial.VBox598.target) :=
  boxMarginAt_mono marginAt_598 (by decide +kernel)
open private BoxTrial.VBox600.whole_ok BoxTrial.VBox600.node_checks BoxTrial.VBox600.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox600
/-- archive line 600: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_600 : BoxMarginAt BoxTrial.VBox600.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox600.whole_ok BoxTrial.VBox600.node_checks (by decide +kernel)
theorem marginK_600 : BoxMarginAt BoxTrial.VBox600.target (floorOfK 4000 600 BoxTrial.VBox600.target) :=
  boxMarginAt_mono marginAt_600 (by decide +kernel)
open private BoxTrial.VBox601.whole_ok BoxTrial.VBox601.node_checks BoxTrial.VBox601.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox601
/-- archive line 601: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_601 : BoxMarginAt BoxTrial.VBox601.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox601.whole_ok BoxTrial.VBox601.node_checks (by decide +kernel)
theorem marginK_601 : BoxMarginAt BoxTrial.VBox601.target (floorOfK 4000 601 BoxTrial.VBox601.target) :=
  boxMarginAt_mono marginAt_601 (by decide +kernel)
open private BoxTrial.VBox604.whole_ok BoxTrial.VBox604.node_checks BoxTrial.VBox604.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox604
/-- archive line 604: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_604 : BoxMarginAt BoxTrial.VBox604.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox604.whole_ok BoxTrial.VBox604.node_checks (by decide +kernel)
theorem marginK_604 : BoxMarginAt BoxTrial.VBox604.target (floorOfK 4000 604 BoxTrial.VBox604.target) :=
  boxMarginAt_mono marginAt_604 (by decide +kernel)
open private BoxTrial.VBox605.whole_ok BoxTrial.VBox605.node_checks BoxTrial.VBox605.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox605
/-- archive line 605: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_605 : BoxMarginAt BoxTrial.VBox605.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox605.whole_ok BoxTrial.VBox605.node_checks (by decide +kernel)
theorem marginK_605 : BoxMarginAt BoxTrial.VBox605.target (floorOfK 4000 605 BoxTrial.VBox605.target) :=
  boxMarginAt_mono marginAt_605 (by decide +kernel)
open private BoxTrial.VBox607.whole_ok BoxTrial.VBox607.node_checks BoxTrial.VBox607.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox607
/-- archive line 607: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_607 : BoxMarginAt BoxTrial.VBox607.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox607.whole_ok BoxTrial.VBox607.node_checks (by decide +kernel)
theorem marginK_607 : BoxMarginAt BoxTrial.VBox607.target (floorOfK 4000 607 BoxTrial.VBox607.target) :=
  boxMarginAt_mono marginAt_607 (by decide +kernel)
open private BoxTrial.VBox609.whole_ok BoxTrial.VBox609.node_checks BoxTrial.VBox609.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox609
/-- archive line 609: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_609 : BoxMarginAt BoxTrial.VBox609.target (4/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox609.whole_ok BoxTrial.VBox609.node_checks (by decide +kernel)
theorem marginK_609 : BoxMarginAt BoxTrial.VBox609.target (floorOfK 4000 609 BoxTrial.VBox609.target) :=
  boxMarginAt_mono marginAt_609 (by decide +kernel)
open private BoxTrial.VBox610.whole_ok BoxTrial.VBox610.node_checks BoxTrial.VBox610.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox610
/-- archive line 610: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_610 : BoxMarginAt BoxTrial.VBox610.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox610.whole_ok BoxTrial.VBox610.node_checks (by decide +kernel)
theorem marginK_610 : BoxMarginAt BoxTrial.VBox610.target (floorOfK 4000 610 BoxTrial.VBox610.target) :=
  boxMarginAt_mono marginAt_610 (by decide +kernel)
open private BoxTrial.VBox615.whole_ok BoxTrial.VBox615.node_checks BoxTrial.VBox615.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox615
/-- archive line 615: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_615 : BoxMarginAt BoxTrial.VBox615.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox615.whole_ok BoxTrial.VBox615.node_checks (by decide +kernel)
theorem marginK_615 : BoxMarginAt BoxTrial.VBox615.target (floorOfK 4000 615 BoxTrial.VBox615.target) :=
  boxMarginAt_mono marginAt_615 (by decide +kernel)
open private BoxTrial.VBox616.whole_ok BoxTrial.VBox616.node_checks BoxTrial.VBox616.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox616
/-- archive line 616: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_616 : BoxMarginAt BoxTrial.VBox616.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox616.whole_ok BoxTrial.VBox616.node_checks (by decide +kernel)
theorem marginK_616 : BoxMarginAt BoxTrial.VBox616.target (floorOfK 4000 616 BoxTrial.VBox616.target) :=
  boxMarginAt_mono marginAt_616 (by decide +kernel)
open private BoxTrial.VBox618.whole_ok BoxTrial.VBox618.node_checks BoxTrial.VBox618.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox618
/-- archive line 618: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_618 : BoxMarginAt BoxTrial.VBox618.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox618.whole_ok BoxTrial.VBox618.node_checks (by decide +kernel)
theorem marginK_618 : BoxMarginAt BoxTrial.VBox618.target (floorOfK 4000 618 BoxTrial.VBox618.target) :=
  boxMarginAt_mono marginAt_618 (by decide +kernel)
open private BoxTrial.VBox619.whole_ok BoxTrial.VBox619.node_checks BoxTrial.VBox619.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox619
/-- archive line 619: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_619 : BoxMarginAt BoxTrial.VBox619.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox619.whole_ok BoxTrial.VBox619.node_checks (by decide +kernel)
theorem marginK_619 : BoxMarginAt BoxTrial.VBox619.target (floorOfK 4000 619 BoxTrial.VBox619.target) :=
  boxMarginAt_mono marginAt_619 (by decide +kernel)
open private BoxTrial.VBox623.whole_ok BoxTrial.VBox623.node_checks BoxTrial.VBox623.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox623
/-- archive line 623: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_623 : BoxMarginAt BoxTrial.VBox623.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox623.whole_ok BoxTrial.VBox623.node_checks (by decide +kernel)
theorem marginK_623 : BoxMarginAt BoxTrial.VBox623.target (floorOfK 4000 623 BoxTrial.VBox623.target) :=
  boxMarginAt_mono marginAt_623 (by decide +kernel)
open private BoxTrial.VBox624.whole_ok BoxTrial.VBox624.node_checks BoxTrial.VBox624.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox624
/-- archive line 624: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_624 : BoxMarginAt BoxTrial.VBox624.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox624.whole_ok BoxTrial.VBox624.node_checks (by decide +kernel)
theorem marginK_624 : BoxMarginAt BoxTrial.VBox624.target (floorOfK 4000 624 BoxTrial.VBox624.target) :=
  boxMarginAt_mono marginAt_624 (by decide +kernel)
open private BoxTrial.VBox626.whole_ok BoxTrial.VBox626.node_checks BoxTrial.VBox626.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox626
/-- archive line 626: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_626 : BoxMarginAt BoxTrial.VBox626.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox626.whole_ok BoxTrial.VBox626.node_checks (by decide +kernel)
theorem marginK_626 : BoxMarginAt BoxTrial.VBox626.target (floorOfK 4000 626 BoxTrial.VBox626.target) :=
  boxMarginAt_mono marginAt_626 (by decide +kernel)
end BoxTrial.VAt_c003
