import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5405
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5406
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5408
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5409
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5412
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5413
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5415
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5416
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5421
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5422
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5424
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5425
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5428
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5429
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5431
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5432
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5436
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5437
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5439
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5443
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5452
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5453
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5455
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5456
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5459
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5461
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5462
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5464
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5466
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5467
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5471
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5473
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5474
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5476
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5478
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5479
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5483
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5484
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5486
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5490
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5491
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5493
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5499
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5500
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5502
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5503
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5507
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5508
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5510
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5511
namespace BoxTrial.VAt_c039
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox5405.whole_ok BoxTrial.VBox5405.node_checks BoxTrial.VBox5405.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5405
/-- archive line 5405: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5405 : BoxMarginAt BoxTrial.VBox5405.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5405.whole_ok BoxTrial.VBox5405.node_checks (by decide +kernel)
theorem marginK_5405 : BoxMarginAt BoxTrial.VBox5405.target (floorOfK 4000 5405 BoxTrial.VBox5405.target) :=
  boxMarginAt_mono marginAt_5405 (by decide +kernel)
open private BoxTrial.VBox5406.whole_ok BoxTrial.VBox5406.node_checks BoxTrial.VBox5406.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5406
/-- archive line 5406: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5406 : BoxMarginAt BoxTrial.VBox5406.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5406.whole_ok BoxTrial.VBox5406.node_checks (by decide +kernel)
theorem marginK_5406 : BoxMarginAt BoxTrial.VBox5406.target (floorOfK 4000 5406 BoxTrial.VBox5406.target) :=
  boxMarginAt_mono marginAt_5406 (by decide +kernel)
open private BoxTrial.VBox5408.whole_ok BoxTrial.VBox5408.node_checks BoxTrial.VBox5408.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5408
/-- archive line 5408: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5408 : BoxMarginAt BoxTrial.VBox5408.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5408.whole_ok BoxTrial.VBox5408.node_checks (by decide +kernel)
theorem marginK_5408 : BoxMarginAt BoxTrial.VBox5408.target (floorOfK 4000 5408 BoxTrial.VBox5408.target) :=
  boxMarginAt_mono marginAt_5408 (by decide +kernel)
open private BoxTrial.VBox5409.whole_ok BoxTrial.VBox5409.node_checks BoxTrial.VBox5409.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5409
/-- archive line 5409: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5409 : BoxMarginAt BoxTrial.VBox5409.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5409.whole_ok BoxTrial.VBox5409.node_checks (by decide +kernel)
theorem marginK_5409 : BoxMarginAt BoxTrial.VBox5409.target (floorOfK 4000 5409 BoxTrial.VBox5409.target) :=
  boxMarginAt_mono marginAt_5409 (by decide +kernel)
open private BoxTrial.VBox5412.whole_ok BoxTrial.VBox5412.node_checks BoxTrial.VBox5412.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5412
/-- archive line 5412: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5412 : BoxMarginAt BoxTrial.VBox5412.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox5412.whole_ok BoxTrial.VBox5412.node_checks (by decide +kernel)
theorem marginK_5412 : BoxMarginAt BoxTrial.VBox5412.target (floorOfK 4000 5412 BoxTrial.VBox5412.target) :=
  boxMarginAt_mono marginAt_5412 (by decide +kernel)
open private BoxTrial.VBox5413.whole_ok BoxTrial.VBox5413.node_checks BoxTrial.VBox5413.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5413
/-- archive line 5413: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5413 : BoxMarginAt BoxTrial.VBox5413.target (99/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5413.whole_ok BoxTrial.VBox5413.node_checks (by decide +kernel)
theorem marginK_5413 : BoxMarginAt BoxTrial.VBox5413.target (floorOfK 4000 5413 BoxTrial.VBox5413.target) :=
  boxMarginAt_mono marginAt_5413 (by decide +kernel)
open private BoxTrial.VBox5415.whole_ok BoxTrial.VBox5415.node_checks BoxTrial.VBox5415.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5415
/-- archive line 5415: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5415 : BoxMarginAt BoxTrial.VBox5415.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox5415.whole_ok BoxTrial.VBox5415.node_checks (by decide +kernel)
theorem marginK_5415 : BoxMarginAt BoxTrial.VBox5415.target (floorOfK 4000 5415 BoxTrial.VBox5415.target) :=
  boxMarginAt_mono marginAt_5415 (by decide +kernel)
open private BoxTrial.VBox5416.whole_ok BoxTrial.VBox5416.node_checks BoxTrial.VBox5416.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5416
/-- archive line 5416: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5416 : BoxMarginAt BoxTrial.VBox5416.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox5416.whole_ok BoxTrial.VBox5416.node_checks (by decide +kernel)
theorem marginK_5416 : BoxMarginAt BoxTrial.VBox5416.target (floorOfK 4000 5416 BoxTrial.VBox5416.target) :=
  boxMarginAt_mono marginAt_5416 (by decide +kernel)
open private BoxTrial.VBox5421.whole_ok BoxTrial.VBox5421.node_checks BoxTrial.VBox5421.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5421
/-- archive line 5421: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5421 : BoxMarginAt BoxTrial.VBox5421.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5421.whole_ok BoxTrial.VBox5421.node_checks (by decide +kernel)
theorem marginK_5421 : BoxMarginAt BoxTrial.VBox5421.target (floorOfK 4000 5421 BoxTrial.VBox5421.target) :=
  boxMarginAt_mono marginAt_5421 (by decide +kernel)
open private BoxTrial.VBox5422.whole_ok BoxTrial.VBox5422.node_checks BoxTrial.VBox5422.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5422
/-- archive line 5422: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5422 : BoxMarginAt BoxTrial.VBox5422.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5422.whole_ok BoxTrial.VBox5422.node_checks (by decide +kernel)
theorem marginK_5422 : BoxMarginAt BoxTrial.VBox5422.target (floorOfK 4000 5422 BoxTrial.VBox5422.target) :=
  boxMarginAt_mono marginAt_5422 (by decide +kernel)
open private BoxTrial.VBox5424.whole_ok BoxTrial.VBox5424.node_checks BoxTrial.VBox5424.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5424
/-- archive line 5424: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5424 : BoxMarginAt BoxTrial.VBox5424.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5424.whole_ok BoxTrial.VBox5424.node_checks (by decide +kernel)
theorem marginK_5424 : BoxMarginAt BoxTrial.VBox5424.target (floorOfK 4000 5424 BoxTrial.VBox5424.target) :=
  boxMarginAt_mono marginAt_5424 (by decide +kernel)
open private BoxTrial.VBox5425.whole_ok BoxTrial.VBox5425.node_checks BoxTrial.VBox5425.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5425
/-- archive line 5425: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5425 : BoxMarginAt BoxTrial.VBox5425.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5425.whole_ok BoxTrial.VBox5425.node_checks (by decide +kernel)
theorem marginK_5425 : BoxMarginAt BoxTrial.VBox5425.target (floorOfK 4000 5425 BoxTrial.VBox5425.target) :=
  boxMarginAt_mono marginAt_5425 (by decide +kernel)
open private BoxTrial.VBox5428.whole_ok BoxTrial.VBox5428.node_checks BoxTrial.VBox5428.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5428
/-- archive line 5428: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5428 : BoxMarginAt BoxTrial.VBox5428.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5428.whole_ok BoxTrial.VBox5428.node_checks (by decide +kernel)
theorem marginK_5428 : BoxMarginAt BoxTrial.VBox5428.target (floorOfK 4000 5428 BoxTrial.VBox5428.target) :=
  boxMarginAt_mono marginAt_5428 (by decide +kernel)
open private BoxTrial.VBox5429.whole_ok BoxTrial.VBox5429.node_checks BoxTrial.VBox5429.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5429
/-- archive line 5429: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5429 : BoxMarginAt BoxTrial.VBox5429.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5429.whole_ok BoxTrial.VBox5429.node_checks (by decide +kernel)
theorem marginK_5429 : BoxMarginAt BoxTrial.VBox5429.target (floorOfK 4000 5429 BoxTrial.VBox5429.target) :=
  boxMarginAt_mono marginAt_5429 (by decide +kernel)
open private BoxTrial.VBox5431.whole_ok BoxTrial.VBox5431.node_checks BoxTrial.VBox5431.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5431
/-- archive line 5431: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5431 : BoxMarginAt BoxTrial.VBox5431.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5431.whole_ok BoxTrial.VBox5431.node_checks (by decide +kernel)
theorem marginK_5431 : BoxMarginAt BoxTrial.VBox5431.target (floorOfK 4000 5431 BoxTrial.VBox5431.target) :=
  boxMarginAt_mono marginAt_5431 (by decide +kernel)
open private BoxTrial.VBox5432.whole_ok BoxTrial.VBox5432.node_checks BoxTrial.VBox5432.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5432
/-- archive line 5432: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5432 : BoxMarginAt BoxTrial.VBox5432.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5432.whole_ok BoxTrial.VBox5432.node_checks (by decide +kernel)
theorem marginK_5432 : BoxMarginAt BoxTrial.VBox5432.target (floorOfK 4000 5432 BoxTrial.VBox5432.target) :=
  boxMarginAt_mono marginAt_5432 (by decide +kernel)
open private BoxTrial.VBox5436.whole_ok BoxTrial.VBox5436.node_checks BoxTrial.VBox5436.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5436
/-- archive line 5436: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5436 : BoxMarginAt BoxTrial.VBox5436.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5436.whole_ok BoxTrial.VBox5436.node_checks (by decide +kernel)
theorem marginK_5436 : BoxMarginAt BoxTrial.VBox5436.target (floorOfK 4000 5436 BoxTrial.VBox5436.target) :=
  boxMarginAt_mono marginAt_5436 (by decide +kernel)
open private BoxTrial.VBox5437.whole_ok BoxTrial.VBox5437.node_checks BoxTrial.VBox5437.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5437
/-- archive line 5437: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5437 : BoxMarginAt BoxTrial.VBox5437.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5437.whole_ok BoxTrial.VBox5437.node_checks (by decide +kernel)
theorem marginK_5437 : BoxMarginAt BoxTrial.VBox5437.target (floorOfK 4000 5437 BoxTrial.VBox5437.target) :=
  boxMarginAt_mono marginAt_5437 (by decide +kernel)
open private BoxTrial.VBox5439.whole_ok BoxTrial.VBox5439.node_checks BoxTrial.VBox5439.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5439
/-- archive line 5439: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5439 : BoxMarginAt BoxTrial.VBox5439.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5439.whole_ok BoxTrial.VBox5439.node_checks (by decide +kernel)
theorem marginK_5439 : BoxMarginAt BoxTrial.VBox5439.target (floorOfK 4000 5439 BoxTrial.VBox5439.target) :=
  boxMarginAt_mono marginAt_5439 (by decide +kernel)
open private BoxTrial.VBox5443.whole_ok BoxTrial.VBox5443.node_checks BoxTrial.VBox5443.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5443
/-- archive line 5443: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5443 : BoxMarginAt BoxTrial.VBox5443.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox5443.whole_ok BoxTrial.VBox5443.node_checks (by decide +kernel)
theorem marginK_5443 : BoxMarginAt BoxTrial.VBox5443.target (floorOfK 4000 5443 BoxTrial.VBox5443.target) :=
  boxMarginAt_mono marginAt_5443 (by decide +kernel)
open private BoxTrial.VBox5452.whole_ok BoxTrial.VBox5452.node_checks BoxTrial.VBox5452.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5452
/-- archive line 5452: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5452 : BoxMarginAt BoxTrial.VBox5452.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5452.whole_ok BoxTrial.VBox5452.node_checks (by decide +kernel)
theorem marginK_5452 : BoxMarginAt BoxTrial.VBox5452.target (floorOfK 4000 5452 BoxTrial.VBox5452.target) :=
  boxMarginAt_mono marginAt_5452 (by decide +kernel)
open private BoxTrial.VBox5453.whole_ok BoxTrial.VBox5453.node_checks BoxTrial.VBox5453.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5453
/-- archive line 5453: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5453 : BoxMarginAt BoxTrial.VBox5453.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5453.whole_ok BoxTrial.VBox5453.node_checks (by decide +kernel)
theorem marginK_5453 : BoxMarginAt BoxTrial.VBox5453.target (floorOfK 4000 5453 BoxTrial.VBox5453.target) :=
  boxMarginAt_mono marginAt_5453 (by decide +kernel)
open private BoxTrial.VBox5455.whole_ok BoxTrial.VBox5455.node_checks BoxTrial.VBox5455.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5455
/-- archive line 5455: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5455 : BoxMarginAt BoxTrial.VBox5455.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5455.whole_ok BoxTrial.VBox5455.node_checks (by decide +kernel)
theorem marginK_5455 : BoxMarginAt BoxTrial.VBox5455.target (floorOfK 4000 5455 BoxTrial.VBox5455.target) :=
  boxMarginAt_mono marginAt_5455 (by decide +kernel)
open private BoxTrial.VBox5456.whole_ok BoxTrial.VBox5456.node_checks BoxTrial.VBox5456.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5456
/-- archive line 5456: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5456 : BoxMarginAt BoxTrial.VBox5456.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5456.whole_ok BoxTrial.VBox5456.node_checks (by decide +kernel)
theorem marginK_5456 : BoxMarginAt BoxTrial.VBox5456.target (floorOfK 4000 5456 BoxTrial.VBox5456.target) :=
  boxMarginAt_mono marginAt_5456 (by decide +kernel)
open private BoxTrial.VBox5459.whole_ok BoxTrial.VBox5459.node_checks BoxTrial.VBox5459.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5459
/-- archive line 5459: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5459 : BoxMarginAt BoxTrial.VBox5459.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5459.whole_ok BoxTrial.VBox5459.node_checks (by decide +kernel)
theorem marginK_5459 : BoxMarginAt BoxTrial.VBox5459.target (floorOfK 4000 5459 BoxTrial.VBox5459.target) :=
  boxMarginAt_mono marginAt_5459 (by decide +kernel)
open private BoxTrial.VBox5461.whole_ok BoxTrial.VBox5461.node_checks BoxTrial.VBox5461.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5461
/-- archive line 5461: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5461 : BoxMarginAt BoxTrial.VBox5461.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5461.whole_ok BoxTrial.VBox5461.node_checks (by decide +kernel)
theorem marginK_5461 : BoxMarginAt BoxTrial.VBox5461.target (floorOfK 4000 5461 BoxTrial.VBox5461.target) :=
  boxMarginAt_mono marginAt_5461 (by decide +kernel)
open private BoxTrial.VBox5462.whole_ok BoxTrial.VBox5462.node_checks BoxTrial.VBox5462.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5462
/-- archive line 5462: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5462 : BoxMarginAt BoxTrial.VBox5462.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5462.whole_ok BoxTrial.VBox5462.node_checks (by decide +kernel)
theorem marginK_5462 : BoxMarginAt BoxTrial.VBox5462.target (floorOfK 4000 5462 BoxTrial.VBox5462.target) :=
  boxMarginAt_mono marginAt_5462 (by decide +kernel)
open private BoxTrial.VBox5464.whole_ok BoxTrial.VBox5464.node_checks BoxTrial.VBox5464.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5464
/-- archive line 5464: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5464 : BoxMarginAt BoxTrial.VBox5464.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5464.whole_ok BoxTrial.VBox5464.node_checks (by decide +kernel)
theorem marginK_5464 : BoxMarginAt BoxTrial.VBox5464.target (floorOfK 4000 5464 BoxTrial.VBox5464.target) :=
  boxMarginAt_mono marginAt_5464 (by decide +kernel)
open private BoxTrial.VBox5466.whole_ok BoxTrial.VBox5466.node_checks BoxTrial.VBox5466.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5466
/-- archive line 5466: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5466 : BoxMarginAt BoxTrial.VBox5466.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5466.whole_ok BoxTrial.VBox5466.node_checks (by decide +kernel)
theorem marginK_5466 : BoxMarginAt BoxTrial.VBox5466.target (floorOfK 4000 5466 BoxTrial.VBox5466.target) :=
  boxMarginAt_mono marginAt_5466 (by decide +kernel)
open private BoxTrial.VBox5467.whole_ok BoxTrial.VBox5467.node_checks BoxTrial.VBox5467.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5467
/-- archive line 5467: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5467 : BoxMarginAt BoxTrial.VBox5467.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5467.whole_ok BoxTrial.VBox5467.node_checks (by decide +kernel)
theorem marginK_5467 : BoxMarginAt BoxTrial.VBox5467.target (floorOfK 4000 5467 BoxTrial.VBox5467.target) :=
  boxMarginAt_mono marginAt_5467 (by decide +kernel)
open private BoxTrial.VBox5471.whole_ok BoxTrial.VBox5471.node_checks BoxTrial.VBox5471.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5471
/-- archive line 5471: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5471 : BoxMarginAt BoxTrial.VBox5471.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5471.whole_ok BoxTrial.VBox5471.node_checks (by decide +kernel)
theorem marginK_5471 : BoxMarginAt BoxTrial.VBox5471.target (floorOfK 4000 5471 BoxTrial.VBox5471.target) :=
  boxMarginAt_mono marginAt_5471 (by decide +kernel)
open private BoxTrial.VBox5473.whole_ok BoxTrial.VBox5473.node_checks BoxTrial.VBox5473.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5473
/-- archive line 5473: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5473 : BoxMarginAt BoxTrial.VBox5473.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5473.whole_ok BoxTrial.VBox5473.node_checks (by decide +kernel)
theorem marginK_5473 : BoxMarginAt BoxTrial.VBox5473.target (floorOfK 4000 5473 BoxTrial.VBox5473.target) :=
  boxMarginAt_mono marginAt_5473 (by decide +kernel)
open private BoxTrial.VBox5474.whole_ok BoxTrial.VBox5474.node_checks BoxTrial.VBox5474.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5474
/-- archive line 5474: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5474 : BoxMarginAt BoxTrial.VBox5474.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5474.whole_ok BoxTrial.VBox5474.node_checks (by decide +kernel)
theorem marginK_5474 : BoxMarginAt BoxTrial.VBox5474.target (floorOfK 4000 5474 BoxTrial.VBox5474.target) :=
  boxMarginAt_mono marginAt_5474 (by decide +kernel)
open private BoxTrial.VBox5476.whole_ok BoxTrial.VBox5476.node_checks BoxTrial.VBox5476.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5476
/-- archive line 5476: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5476 : BoxMarginAt BoxTrial.VBox5476.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5476.whole_ok BoxTrial.VBox5476.node_checks (by decide +kernel)
theorem marginK_5476 : BoxMarginAt BoxTrial.VBox5476.target (floorOfK 4000 5476 BoxTrial.VBox5476.target) :=
  boxMarginAt_mono marginAt_5476 (by decide +kernel)
open private BoxTrial.VBox5478.whole_ok BoxTrial.VBox5478.node_checks BoxTrial.VBox5478.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5478
/-- archive line 5478: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5478 : BoxMarginAt BoxTrial.VBox5478.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5478.whole_ok BoxTrial.VBox5478.node_checks (by decide +kernel)
theorem marginK_5478 : BoxMarginAt BoxTrial.VBox5478.target (floorOfK 4000 5478 BoxTrial.VBox5478.target) :=
  boxMarginAt_mono marginAt_5478 (by decide +kernel)
open private BoxTrial.VBox5479.whole_ok BoxTrial.VBox5479.node_checks BoxTrial.VBox5479.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5479
/-- archive line 5479: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5479 : BoxMarginAt BoxTrial.VBox5479.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5479.whole_ok BoxTrial.VBox5479.node_checks (by decide +kernel)
theorem marginK_5479 : BoxMarginAt BoxTrial.VBox5479.target (floorOfK 4000 5479 BoxTrial.VBox5479.target) :=
  boxMarginAt_mono marginAt_5479 (by decide +kernel)
open private BoxTrial.VBox5483.whole_ok BoxTrial.VBox5483.node_checks BoxTrial.VBox5483.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5483
/-- archive line 5483: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5483 : BoxMarginAt BoxTrial.VBox5483.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5483.whole_ok BoxTrial.VBox5483.node_checks (by decide +kernel)
theorem marginK_5483 : BoxMarginAt BoxTrial.VBox5483.target (floorOfK 4000 5483 BoxTrial.VBox5483.target) :=
  boxMarginAt_mono marginAt_5483 (by decide +kernel)
open private BoxTrial.VBox5484.whole_ok BoxTrial.VBox5484.node_checks BoxTrial.VBox5484.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5484
/-- archive line 5484: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5484 : BoxMarginAt BoxTrial.VBox5484.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5484.whole_ok BoxTrial.VBox5484.node_checks (by decide +kernel)
theorem marginK_5484 : BoxMarginAt BoxTrial.VBox5484.target (floorOfK 4000 5484 BoxTrial.VBox5484.target) :=
  boxMarginAt_mono marginAt_5484 (by decide +kernel)
open private BoxTrial.VBox5486.whole_ok BoxTrial.VBox5486.node_checks BoxTrial.VBox5486.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5486
/-- archive line 5486: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5486 : BoxMarginAt BoxTrial.VBox5486.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5486.whole_ok BoxTrial.VBox5486.node_checks (by decide +kernel)
theorem marginK_5486 : BoxMarginAt BoxTrial.VBox5486.target (floorOfK 4000 5486 BoxTrial.VBox5486.target) :=
  boxMarginAt_mono marginAt_5486 (by decide +kernel)
open private BoxTrial.VBox5490.whole_ok BoxTrial.VBox5490.node_checks BoxTrial.VBox5490.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5490
/-- archive line 5490: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5490 : BoxMarginAt BoxTrial.VBox5490.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5490.whole_ok BoxTrial.VBox5490.node_checks (by decide +kernel)
theorem marginK_5490 : BoxMarginAt BoxTrial.VBox5490.target (floorOfK 4000 5490 BoxTrial.VBox5490.target) :=
  boxMarginAt_mono marginAt_5490 (by decide +kernel)
open private BoxTrial.VBox5491.whole_ok BoxTrial.VBox5491.node_checks BoxTrial.VBox5491.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5491
/-- archive line 5491: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5491 : BoxMarginAt BoxTrial.VBox5491.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5491.whole_ok BoxTrial.VBox5491.node_checks (by decide +kernel)
theorem marginK_5491 : BoxMarginAt BoxTrial.VBox5491.target (floorOfK 4000 5491 BoxTrial.VBox5491.target) :=
  boxMarginAt_mono marginAt_5491 (by decide +kernel)
open private BoxTrial.VBox5493.whole_ok BoxTrial.VBox5493.node_checks BoxTrial.VBox5493.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5493
/-- archive line 5493: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5493 : BoxMarginAt BoxTrial.VBox5493.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5493.whole_ok BoxTrial.VBox5493.node_checks (by decide +kernel)
theorem marginK_5493 : BoxMarginAt BoxTrial.VBox5493.target (floorOfK 4000 5493 BoxTrial.VBox5493.target) :=
  boxMarginAt_mono marginAt_5493 (by decide +kernel)
open private BoxTrial.VBox5499.whole_ok BoxTrial.VBox5499.node_checks BoxTrial.VBox5499.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5499
/-- archive line 5499: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5499 : BoxMarginAt BoxTrial.VBox5499.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5499.whole_ok BoxTrial.VBox5499.node_checks (by decide +kernel)
theorem marginK_5499 : BoxMarginAt BoxTrial.VBox5499.target (floorOfK 4000 5499 BoxTrial.VBox5499.target) :=
  boxMarginAt_mono marginAt_5499 (by decide +kernel)
open private BoxTrial.VBox5500.whole_ok BoxTrial.VBox5500.node_checks BoxTrial.VBox5500.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5500
/-- archive line 5500: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5500 : BoxMarginAt BoxTrial.VBox5500.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5500.whole_ok BoxTrial.VBox5500.node_checks (by decide +kernel)
theorem marginK_5500 : BoxMarginAt BoxTrial.VBox5500.target (floorOfK 4000 5500 BoxTrial.VBox5500.target) :=
  boxMarginAt_mono marginAt_5500 (by decide +kernel)
open private BoxTrial.VBox5502.whole_ok BoxTrial.VBox5502.node_checks BoxTrial.VBox5502.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5502
/-- archive line 5502: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5502 : BoxMarginAt BoxTrial.VBox5502.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5502.whole_ok BoxTrial.VBox5502.node_checks (by decide +kernel)
theorem marginK_5502 : BoxMarginAt BoxTrial.VBox5502.target (floorOfK 4000 5502 BoxTrial.VBox5502.target) :=
  boxMarginAt_mono marginAt_5502 (by decide +kernel)
open private BoxTrial.VBox5503.whole_ok BoxTrial.VBox5503.node_checks BoxTrial.VBox5503.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5503
/-- archive line 5503: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5503 : BoxMarginAt BoxTrial.VBox5503.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5503.whole_ok BoxTrial.VBox5503.node_checks (by decide +kernel)
theorem marginK_5503 : BoxMarginAt BoxTrial.VBox5503.target (floorOfK 4000 5503 BoxTrial.VBox5503.target) :=
  boxMarginAt_mono marginAt_5503 (by decide +kernel)
open private BoxTrial.VBox5507.whole_ok BoxTrial.VBox5507.node_checks BoxTrial.VBox5507.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5507
/-- archive line 5507: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5507 : BoxMarginAt BoxTrial.VBox5507.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5507.whole_ok BoxTrial.VBox5507.node_checks (by decide +kernel)
theorem marginK_5507 : BoxMarginAt BoxTrial.VBox5507.target (floorOfK 4000 5507 BoxTrial.VBox5507.target) :=
  boxMarginAt_mono marginAt_5507 (by decide +kernel)
open private BoxTrial.VBox5508.whole_ok BoxTrial.VBox5508.node_checks BoxTrial.VBox5508.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5508
/-- archive line 5508: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5508 : BoxMarginAt BoxTrial.VBox5508.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5508.whole_ok BoxTrial.VBox5508.node_checks (by decide +kernel)
theorem marginK_5508 : BoxMarginAt BoxTrial.VBox5508.target (floorOfK 4000 5508 BoxTrial.VBox5508.target) :=
  boxMarginAt_mono marginAt_5508 (by decide +kernel)
open private BoxTrial.VBox5510.whole_ok BoxTrial.VBox5510.node_checks BoxTrial.VBox5510.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5510
/-- archive line 5510: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5510 : BoxMarginAt BoxTrial.VBox5510.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5510.whole_ok BoxTrial.VBox5510.node_checks (by decide +kernel)
theorem marginK_5510 : BoxMarginAt BoxTrial.VBox5510.target (floorOfK 4000 5510 BoxTrial.VBox5510.target) :=
  boxMarginAt_mono marginAt_5510 (by decide +kernel)
open private BoxTrial.VBox5511.whole_ok BoxTrial.VBox5511.node_checks BoxTrial.VBox5511.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5511
/-- archive line 5511: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5511 : BoxMarginAt BoxTrial.VBox5511.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5511.whole_ok BoxTrial.VBox5511.node_checks (by decide +kernel)
theorem marginK_5511 : BoxMarginAt BoxTrial.VBox5511.target (floorOfK 4000 5511 BoxTrial.VBox5511.target) :=
  boxMarginAt_mono marginAt_5511 (by decide +kernel)
end BoxTrial.VAt_c039
