import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6346
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6349
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6350
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6352
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6353
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6357
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6358
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6360
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6364
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6371
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6372
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6374
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6378
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6387
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6388
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6390
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6391
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6394
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6395
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6397
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6398
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6402
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6407
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6414
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6419
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6433
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6439
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6440
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6459
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6464
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6532
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6535
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6539
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6542
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6546
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6547
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6549
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6550
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6553
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6554
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6556
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6557
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6565
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6570
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6573
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6575
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6576
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6582
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6585
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6586
namespace BoxTrial.VAt_c046
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox6346.whole_ok BoxTrial.VBox6346.node_checks BoxTrial.VBox6346.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6346
/-- archive line 6346: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6346 : BoxMarginAt BoxTrial.VBox6346.target (67/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6346.whole_ok BoxTrial.VBox6346.node_checks (by decide +kernel)
theorem marginK_6346 : BoxMarginAt BoxTrial.VBox6346.target (floorOfK 4000 6346 BoxTrial.VBox6346.target) :=
  boxMarginAt_mono marginAt_6346 (by decide +kernel)
open private BoxTrial.VBox6349.whole_ok BoxTrial.VBox6349.node_checks BoxTrial.VBox6349.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6349
/-- archive line 6349: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6349 : BoxMarginAt BoxTrial.VBox6349.target (67/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6349.whole_ok BoxTrial.VBox6349.node_checks (by decide +kernel)
theorem marginK_6349 : BoxMarginAt BoxTrial.VBox6349.target (floorOfK 4000 6349 BoxTrial.VBox6349.target) :=
  boxMarginAt_mono marginAt_6349 (by decide +kernel)
open private BoxTrial.VBox6350.whole_ok BoxTrial.VBox6350.node_checks BoxTrial.VBox6350.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6350
/-- archive line 6350: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6350 : BoxMarginAt BoxTrial.VBox6350.target (33/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6350.whole_ok BoxTrial.VBox6350.node_checks (by decide +kernel)
theorem marginK_6350 : BoxMarginAt BoxTrial.VBox6350.target (floorOfK 4000 6350 BoxTrial.VBox6350.target) :=
  boxMarginAt_mono marginAt_6350 (by decide +kernel)
open private BoxTrial.VBox6352.whole_ok BoxTrial.VBox6352.node_checks BoxTrial.VBox6352.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6352
/-- archive line 6352: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6352 : BoxMarginAt BoxTrial.VBox6352.target (4/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6352.whole_ok BoxTrial.VBox6352.node_checks (by decide +kernel)
theorem marginK_6352 : BoxMarginAt BoxTrial.VBox6352.target (floorOfK 4000 6352 BoxTrial.VBox6352.target) :=
  boxMarginAt_mono marginAt_6352 (by decide +kernel)
open private BoxTrial.VBox6353.whole_ok BoxTrial.VBox6353.node_checks BoxTrial.VBox6353.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6353
/-- archive line 6353: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6353 : BoxMarginAt BoxTrial.VBox6353.target (4/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6353.whole_ok BoxTrial.VBox6353.node_checks (by decide +kernel)
theorem marginK_6353 : BoxMarginAt BoxTrial.VBox6353.target (floorOfK 4000 6353 BoxTrial.VBox6353.target) :=
  boxMarginAt_mono marginAt_6353 (by decide +kernel)
open private BoxTrial.VBox6357.whole_ok BoxTrial.VBox6357.node_checks BoxTrial.VBox6357.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6357
/-- archive line 6357: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6357 : BoxMarginAt BoxTrial.VBox6357.target (33/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6357.whole_ok BoxTrial.VBox6357.node_checks (by decide +kernel)
theorem marginK_6357 : BoxMarginAt BoxTrial.VBox6357.target (floorOfK 4000 6357 BoxTrial.VBox6357.target) :=
  boxMarginAt_mono marginAt_6357 (by decide +kernel)
open private BoxTrial.VBox6358.whole_ok BoxTrial.VBox6358.node_checks BoxTrial.VBox6358.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6358
/-- archive line 6358: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6358 : BoxMarginAt BoxTrial.VBox6358.target (63/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6358.whole_ok BoxTrial.VBox6358.node_checks (by decide +kernel)
theorem marginK_6358 : BoxMarginAt BoxTrial.VBox6358.target (floorOfK 4000 6358 BoxTrial.VBox6358.target) :=
  boxMarginAt_mono marginAt_6358 (by decide +kernel)
open private BoxTrial.VBox6360.whole_ok BoxTrial.VBox6360.node_checks BoxTrial.VBox6360.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6360
/-- archive line 6360: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6360 : BoxMarginAt BoxTrial.VBox6360.target (33/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6360.whole_ok BoxTrial.VBox6360.node_checks (by decide +kernel)
theorem marginK_6360 : BoxMarginAt BoxTrial.VBox6360.target (floorOfK 4000 6360 BoxTrial.VBox6360.target) :=
  boxMarginAt_mono marginAt_6360 (by decide +kernel)
open private BoxTrial.VBox6364.whole_ok BoxTrial.VBox6364.node_checks BoxTrial.VBox6364.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6364
/-- archive line 6364: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6364 : BoxMarginAt BoxTrial.VBox6364.target (4/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6364.whole_ok BoxTrial.VBox6364.node_checks (by decide +kernel)
theorem marginK_6364 : BoxMarginAt BoxTrial.VBox6364.target (floorOfK 4000 6364 BoxTrial.VBox6364.target) :=
  boxMarginAt_mono marginAt_6364 (by decide +kernel)
open private BoxTrial.VBox6371.whole_ok BoxTrial.VBox6371.node_checks BoxTrial.VBox6371.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6371
/-- archive line 6371: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6371 : BoxMarginAt BoxTrial.VBox6371.target (13/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6371.whole_ok BoxTrial.VBox6371.node_checks (by decide +kernel)
theorem marginK_6371 : BoxMarginAt BoxTrial.VBox6371.target (floorOfK 4000 6371 BoxTrial.VBox6371.target) :=
  boxMarginAt_mono marginAt_6371 (by decide +kernel)
open private BoxTrial.VBox6372.whole_ok BoxTrial.VBox6372.node_checks BoxTrial.VBox6372.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6372
/-- archive line 6372: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6372 : BoxMarginAt BoxTrial.VBox6372.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6372.whole_ok BoxTrial.VBox6372.node_checks (by decide +kernel)
theorem marginK_6372 : BoxMarginAt BoxTrial.VBox6372.target (floorOfK 4000 6372 BoxTrial.VBox6372.target) :=
  boxMarginAt_mono marginAt_6372 (by decide +kernel)
open private BoxTrial.VBox6374.whole_ok BoxTrial.VBox6374.node_checks BoxTrial.VBox6374.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6374
/-- archive line 6374: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6374 : BoxMarginAt BoxTrial.VBox6374.target (13/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6374.whole_ok BoxTrial.VBox6374.node_checks (by decide +kernel)
theorem marginK_6374 : BoxMarginAt BoxTrial.VBox6374.target (floorOfK 4000 6374 BoxTrial.VBox6374.target) :=
  boxMarginAt_mono marginAt_6374 (by decide +kernel)
open private BoxTrial.VBox6378.whole_ok BoxTrial.VBox6378.node_checks BoxTrial.VBox6378.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6378
/-- archive line 6378: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6378 : BoxMarginAt BoxTrial.VBox6378.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6378.whole_ok BoxTrial.VBox6378.node_checks (by decide +kernel)
theorem marginK_6378 : BoxMarginAt BoxTrial.VBox6378.target (floorOfK 4000 6378 BoxTrial.VBox6378.target) :=
  boxMarginAt_mono marginAt_6378 (by decide +kernel)
open private BoxTrial.VBox6387.whole_ok BoxTrial.VBox6387.node_checks BoxTrial.VBox6387.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6387
/-- archive line 6387: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6387 : BoxMarginAt BoxTrial.VBox6387.target (29/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6387.whole_ok BoxTrial.VBox6387.node_checks (by decide +kernel)
theorem marginK_6387 : BoxMarginAt BoxTrial.VBox6387.target (floorOfK 4000 6387 BoxTrial.VBox6387.target) :=
  boxMarginAt_mono marginAt_6387 (by decide +kernel)
open private BoxTrial.VBox6388.whole_ok BoxTrial.VBox6388.node_checks BoxTrial.VBox6388.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6388
/-- archive line 6388: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6388 : BoxMarginAt BoxTrial.VBox6388.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6388.whole_ok BoxTrial.VBox6388.node_checks (by decide +kernel)
theorem marginK_6388 : BoxMarginAt BoxTrial.VBox6388.target (floorOfK 4000 6388 BoxTrial.VBox6388.target) :=
  boxMarginAt_mono marginAt_6388 (by decide +kernel)
open private BoxTrial.VBox6390.whole_ok BoxTrial.VBox6390.node_checks BoxTrial.VBox6390.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6390
/-- archive line 6390: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6390 : BoxMarginAt BoxTrial.VBox6390.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6390.whole_ok BoxTrial.VBox6390.node_checks (by decide +kernel)
theorem marginK_6390 : BoxMarginAt BoxTrial.VBox6390.target (floorOfK 4000 6390 BoxTrial.VBox6390.target) :=
  boxMarginAt_mono marginAt_6390 (by decide +kernel)
open private BoxTrial.VBox6391.whole_ok BoxTrial.VBox6391.node_checks BoxTrial.VBox6391.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6391
/-- archive line 6391: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6391 : BoxMarginAt BoxTrial.VBox6391.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6391.whole_ok BoxTrial.VBox6391.node_checks (by decide +kernel)
theorem marginK_6391 : BoxMarginAt BoxTrial.VBox6391.target (floorOfK 4000 6391 BoxTrial.VBox6391.target) :=
  boxMarginAt_mono marginAt_6391 (by decide +kernel)
open private BoxTrial.VBox6394.whole_ok BoxTrial.VBox6394.node_checks BoxTrial.VBox6394.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6394
/-- archive line 6394: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6394 : BoxMarginAt BoxTrial.VBox6394.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6394.whole_ok BoxTrial.VBox6394.node_checks (by decide +kernel)
theorem marginK_6394 : BoxMarginAt BoxTrial.VBox6394.target (floorOfK 4000 6394 BoxTrial.VBox6394.target) :=
  boxMarginAt_mono marginAt_6394 (by decide +kernel)
open private BoxTrial.VBox6395.whole_ok BoxTrial.VBox6395.node_checks BoxTrial.VBox6395.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6395
/-- archive line 6395: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6395 : BoxMarginAt BoxTrial.VBox6395.target (3/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6395.whole_ok BoxTrial.VBox6395.node_checks (by decide +kernel)
theorem marginK_6395 : BoxMarginAt BoxTrial.VBox6395.target (floorOfK 4000 6395 BoxTrial.VBox6395.target) :=
  boxMarginAt_mono marginAt_6395 (by decide +kernel)
open private BoxTrial.VBox6397.whole_ok BoxTrial.VBox6397.node_checks BoxTrial.VBox6397.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6397
/-- archive line 6397: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6397 : BoxMarginAt BoxTrial.VBox6397.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6397.whole_ok BoxTrial.VBox6397.node_checks (by decide +kernel)
theorem marginK_6397 : BoxMarginAt BoxTrial.VBox6397.target (floorOfK 4000 6397 BoxTrial.VBox6397.target) :=
  boxMarginAt_mono marginAt_6397 (by decide +kernel)
open private BoxTrial.VBox6398.whole_ok BoxTrial.VBox6398.node_checks BoxTrial.VBox6398.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6398
/-- archive line 6398: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6398 : BoxMarginAt BoxTrial.VBox6398.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6398.whole_ok BoxTrial.VBox6398.node_checks (by decide +kernel)
theorem marginK_6398 : BoxMarginAt BoxTrial.VBox6398.target (floorOfK 4000 6398 BoxTrial.VBox6398.target) :=
  boxMarginAt_mono marginAt_6398 (by decide +kernel)
open private BoxTrial.VBox6402.whole_ok BoxTrial.VBox6402.node_checks BoxTrial.VBox6402.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6402
/-- archive line 6402: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6402 : BoxMarginAt BoxTrial.VBox6402.target (7/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6402.whole_ok BoxTrial.VBox6402.node_checks (by decide +kernel)
theorem marginK_6402 : BoxMarginAt BoxTrial.VBox6402.target (floorOfK 4000 6402 BoxTrial.VBox6402.target) :=
  boxMarginAt_mono marginAt_6402 (by decide +kernel)
open private BoxTrial.VBox6407.whole_ok BoxTrial.VBox6407.node_checks BoxTrial.VBox6407.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6407
/-- archive line 6407: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6407 : BoxMarginAt BoxTrial.VBox6407.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6407.whole_ok BoxTrial.VBox6407.node_checks (by decide +kernel)
theorem marginK_6407 : BoxMarginAt BoxTrial.VBox6407.target (floorOfK 4000 6407 BoxTrial.VBox6407.target) :=
  boxMarginAt_mono marginAt_6407 (by decide +kernel)
open private BoxTrial.VBox6414.whole_ok BoxTrial.VBox6414.node_checks BoxTrial.VBox6414.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6414
/-- archive line 6414: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6414 : BoxMarginAt BoxTrial.VBox6414.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6414.whole_ok BoxTrial.VBox6414.node_checks (by decide +kernel)
theorem marginK_6414 : BoxMarginAt BoxTrial.VBox6414.target (floorOfK 4000 6414 BoxTrial.VBox6414.target) :=
  boxMarginAt_mono marginAt_6414 (by decide +kernel)
open private BoxTrial.VBox6419.whole_ok BoxTrial.VBox6419.node_checks BoxTrial.VBox6419.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6419
/-- archive line 6419: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6419 : BoxMarginAt BoxTrial.VBox6419.target (43/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6419.whole_ok BoxTrial.VBox6419.node_checks (by decide +kernel)
theorem marginK_6419 : BoxMarginAt BoxTrial.VBox6419.target (floorOfK 4000 6419 BoxTrial.VBox6419.target) :=
  boxMarginAt_mono marginAt_6419 (by decide +kernel)
open private BoxTrial.VBox6433.whole_ok BoxTrial.VBox6433.node_checks BoxTrial.VBox6433.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6433
/-- archive line 6433: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6433 : BoxMarginAt BoxTrial.VBox6433.target (39/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6433.whole_ok BoxTrial.VBox6433.node_checks (by decide +kernel)
theorem marginK_6433 : BoxMarginAt BoxTrial.VBox6433.target (floorOfK 4000 6433 BoxTrial.VBox6433.target) :=
  boxMarginAt_mono marginAt_6433 (by decide +kernel)
open private BoxTrial.VBox6439.whole_ok BoxTrial.VBox6439.node_checks BoxTrial.VBox6439.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6439
/-- archive line 6439: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6439 : BoxMarginAt BoxTrial.VBox6439.target (19/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6439.whole_ok BoxTrial.VBox6439.node_checks (by decide +kernel)
theorem marginK_6439 : BoxMarginAt BoxTrial.VBox6439.target (floorOfK 4000 6439 BoxTrial.VBox6439.target) :=
  boxMarginAt_mono marginAt_6439 (by decide +kernel)
open private BoxTrial.VBox6440.whole_ok BoxTrial.VBox6440.node_checks BoxTrial.VBox6440.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6440
/-- archive line 6440: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6440 : BoxMarginAt BoxTrial.VBox6440.target (69/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6440.whole_ok BoxTrial.VBox6440.node_checks (by decide +kernel)
theorem marginK_6440 : BoxMarginAt BoxTrial.VBox6440.target (floorOfK 4000 6440 BoxTrial.VBox6440.target) :=
  boxMarginAt_mono marginAt_6440 (by decide +kernel)
open private BoxTrial.VBox6459.whole_ok BoxTrial.VBox6459.node_checks BoxTrial.VBox6459.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6459
/-- archive line 6459: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6459 : BoxMarginAt BoxTrial.VBox6459.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox6459.whole_ok BoxTrial.VBox6459.node_checks (by decide +kernel)
theorem marginK_6459 : BoxMarginAt BoxTrial.VBox6459.target (floorOfK 4000 6459 BoxTrial.VBox6459.target) :=
  boxMarginAt_mono marginAt_6459 (by decide +kernel)
open private BoxTrial.VBox6464.whole_ok BoxTrial.VBox6464.node_checks BoxTrial.VBox6464.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6464
/-- archive line 6464: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6464 : BoxMarginAt BoxTrial.VBox6464.target (17/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6464.whole_ok BoxTrial.VBox6464.node_checks (by decide +kernel)
theorem marginK_6464 : BoxMarginAt BoxTrial.VBox6464.target (floorOfK 4000 6464 BoxTrial.VBox6464.target) :=
  boxMarginAt_mono marginAt_6464 (by decide +kernel)
open private BoxTrial.VBox6532.whole_ok BoxTrial.VBox6532.node_checks BoxTrial.VBox6532.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6532
/-- archive line 6532: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6532 : BoxMarginAt BoxTrial.VBox6532.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6532.whole_ok BoxTrial.VBox6532.node_checks (by decide +kernel)
theorem marginK_6532 : BoxMarginAt BoxTrial.VBox6532.target (floorOfK 4000 6532 BoxTrial.VBox6532.target) :=
  boxMarginAt_mono marginAt_6532 (by decide +kernel)
open private BoxTrial.VBox6535.whole_ok BoxTrial.VBox6535.node_checks BoxTrial.VBox6535.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6535
/-- archive line 6535: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6535 : BoxMarginAt BoxTrial.VBox6535.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6535.whole_ok BoxTrial.VBox6535.node_checks (by decide +kernel)
theorem marginK_6535 : BoxMarginAt BoxTrial.VBox6535.target (floorOfK 4000 6535 BoxTrial.VBox6535.target) :=
  boxMarginAt_mono marginAt_6535 (by decide +kernel)
open private BoxTrial.VBox6539.whole_ok BoxTrial.VBox6539.node_checks BoxTrial.VBox6539.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6539
/-- archive line 6539: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6539 : BoxMarginAt BoxTrial.VBox6539.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6539.whole_ok BoxTrial.VBox6539.node_checks (by decide +kernel)
theorem marginK_6539 : BoxMarginAt BoxTrial.VBox6539.target (floorOfK 4000 6539 BoxTrial.VBox6539.target) :=
  boxMarginAt_mono marginAt_6539 (by decide +kernel)
open private BoxTrial.VBox6542.whole_ok BoxTrial.VBox6542.node_checks BoxTrial.VBox6542.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6542
/-- archive line 6542: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6542 : BoxMarginAt BoxTrial.VBox6542.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6542.whole_ok BoxTrial.VBox6542.node_checks (by decide +kernel)
theorem marginK_6542 : BoxMarginAt BoxTrial.VBox6542.target (floorOfK 4000 6542 BoxTrial.VBox6542.target) :=
  boxMarginAt_mono marginAt_6542 (by decide +kernel)
open private BoxTrial.VBox6546.whole_ok BoxTrial.VBox6546.node_checks BoxTrial.VBox6546.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6546
/-- archive line 6546: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6546 : BoxMarginAt BoxTrial.VBox6546.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6546.whole_ok BoxTrial.VBox6546.node_checks (by decide +kernel)
theorem marginK_6546 : BoxMarginAt BoxTrial.VBox6546.target (floorOfK 4000 6546 BoxTrial.VBox6546.target) :=
  boxMarginAt_mono marginAt_6546 (by decide +kernel)
open private BoxTrial.VBox6547.whole_ok BoxTrial.VBox6547.node_checks BoxTrial.VBox6547.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6547
/-- archive line 6547: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6547 : BoxMarginAt BoxTrial.VBox6547.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6547.whole_ok BoxTrial.VBox6547.node_checks (by decide +kernel)
theorem marginK_6547 : BoxMarginAt BoxTrial.VBox6547.target (floorOfK 4000 6547 BoxTrial.VBox6547.target) :=
  boxMarginAt_mono marginAt_6547 (by decide +kernel)
open private BoxTrial.VBox6549.whole_ok BoxTrial.VBox6549.node_checks BoxTrial.VBox6549.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6549
/-- archive line 6549: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6549 : BoxMarginAt BoxTrial.VBox6549.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6549.whole_ok BoxTrial.VBox6549.node_checks (by decide +kernel)
theorem marginK_6549 : BoxMarginAt BoxTrial.VBox6549.target (floorOfK 4000 6549 BoxTrial.VBox6549.target) :=
  boxMarginAt_mono marginAt_6549 (by decide +kernel)
open private BoxTrial.VBox6550.whole_ok BoxTrial.VBox6550.node_checks BoxTrial.VBox6550.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6550
/-- archive line 6550: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6550 : BoxMarginAt BoxTrial.VBox6550.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6550.whole_ok BoxTrial.VBox6550.node_checks (by decide +kernel)
theorem marginK_6550 : BoxMarginAt BoxTrial.VBox6550.target (floorOfK 4000 6550 BoxTrial.VBox6550.target) :=
  boxMarginAt_mono marginAt_6550 (by decide +kernel)
open private BoxTrial.VBox6553.whole_ok BoxTrial.VBox6553.node_checks BoxTrial.VBox6553.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6553
/-- archive line 6553: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6553 : BoxMarginAt BoxTrial.VBox6553.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6553.whole_ok BoxTrial.VBox6553.node_checks (by decide +kernel)
theorem marginK_6553 : BoxMarginAt BoxTrial.VBox6553.target (floorOfK 4000 6553 BoxTrial.VBox6553.target) :=
  boxMarginAt_mono marginAt_6553 (by decide +kernel)
open private BoxTrial.VBox6554.whole_ok BoxTrial.VBox6554.node_checks BoxTrial.VBox6554.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6554
/-- archive line 6554: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6554 : BoxMarginAt BoxTrial.VBox6554.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6554.whole_ok BoxTrial.VBox6554.node_checks (by decide +kernel)
theorem marginK_6554 : BoxMarginAt BoxTrial.VBox6554.target (floorOfK 4000 6554 BoxTrial.VBox6554.target) :=
  boxMarginAt_mono marginAt_6554 (by decide +kernel)
open private BoxTrial.VBox6556.whole_ok BoxTrial.VBox6556.node_checks BoxTrial.VBox6556.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6556
/-- archive line 6556: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6556 : BoxMarginAt BoxTrial.VBox6556.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6556.whole_ok BoxTrial.VBox6556.node_checks (by decide +kernel)
theorem marginK_6556 : BoxMarginAt BoxTrial.VBox6556.target (floorOfK 4000 6556 BoxTrial.VBox6556.target) :=
  boxMarginAt_mono marginAt_6556 (by decide +kernel)
open private BoxTrial.VBox6557.whole_ok BoxTrial.VBox6557.node_checks BoxTrial.VBox6557.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6557
/-- archive line 6557: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6557 : BoxMarginAt BoxTrial.VBox6557.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6557.whole_ok BoxTrial.VBox6557.node_checks (by decide +kernel)
theorem marginK_6557 : BoxMarginAt BoxTrial.VBox6557.target (floorOfK 4000 6557 BoxTrial.VBox6557.target) :=
  boxMarginAt_mono marginAt_6557 (by decide +kernel)
open private BoxTrial.VBox6565.whole_ok BoxTrial.VBox6565.node_checks BoxTrial.VBox6565.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6565
/-- archive line 6565: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6565 : BoxMarginAt BoxTrial.VBox6565.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6565.whole_ok BoxTrial.VBox6565.node_checks (by decide +kernel)
theorem marginK_6565 : BoxMarginAt BoxTrial.VBox6565.target (floorOfK 4000 6565 BoxTrial.VBox6565.target) :=
  boxMarginAt_mono marginAt_6565 (by decide +kernel)
open private BoxTrial.VBox6570.whole_ok BoxTrial.VBox6570.node_checks BoxTrial.VBox6570.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6570
/-- archive line 6570: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6570 : BoxMarginAt BoxTrial.VBox6570.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6570.whole_ok BoxTrial.VBox6570.node_checks (by decide +kernel)
theorem marginK_6570 : BoxMarginAt BoxTrial.VBox6570.target (floorOfK 4000 6570 BoxTrial.VBox6570.target) :=
  boxMarginAt_mono marginAt_6570 (by decide +kernel)
open private BoxTrial.VBox6573.whole_ok BoxTrial.VBox6573.node_checks BoxTrial.VBox6573.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6573
/-- archive line 6573: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6573 : BoxMarginAt BoxTrial.VBox6573.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6573.whole_ok BoxTrial.VBox6573.node_checks (by decide +kernel)
theorem marginK_6573 : BoxMarginAt BoxTrial.VBox6573.target (floorOfK 4000 6573 BoxTrial.VBox6573.target) :=
  boxMarginAt_mono marginAt_6573 (by decide +kernel)
open private BoxTrial.VBox6575.whole_ok BoxTrial.VBox6575.node_checks BoxTrial.VBox6575.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6575
/-- archive line 6575: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6575 : BoxMarginAt BoxTrial.VBox6575.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6575.whole_ok BoxTrial.VBox6575.node_checks (by decide +kernel)
theorem marginK_6575 : BoxMarginAt BoxTrial.VBox6575.target (floorOfK 4000 6575 BoxTrial.VBox6575.target) :=
  boxMarginAt_mono marginAt_6575 (by decide +kernel)
open private BoxTrial.VBox6576.whole_ok BoxTrial.VBox6576.node_checks BoxTrial.VBox6576.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6576
/-- archive line 6576: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6576 : BoxMarginAt BoxTrial.VBox6576.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6576.whole_ok BoxTrial.VBox6576.node_checks (by decide +kernel)
theorem marginK_6576 : BoxMarginAt BoxTrial.VBox6576.target (floorOfK 4000 6576 BoxTrial.VBox6576.target) :=
  boxMarginAt_mono marginAt_6576 (by decide +kernel)
open private BoxTrial.VBox6582.whole_ok BoxTrial.VBox6582.node_checks BoxTrial.VBox6582.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6582
/-- archive line 6582: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6582 : BoxMarginAt BoxTrial.VBox6582.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6582.whole_ok BoxTrial.VBox6582.node_checks (by decide +kernel)
theorem marginK_6582 : BoxMarginAt BoxTrial.VBox6582.target (floorOfK 4000 6582 BoxTrial.VBox6582.target) :=
  boxMarginAt_mono marginAt_6582 (by decide +kernel)
open private BoxTrial.VBox6585.whole_ok BoxTrial.VBox6585.node_checks BoxTrial.VBox6585.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6585
/-- archive line 6585: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6585 : BoxMarginAt BoxTrial.VBox6585.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6585.whole_ok BoxTrial.VBox6585.node_checks (by decide +kernel)
theorem marginK_6585 : BoxMarginAt BoxTrial.VBox6585.target (floorOfK 4000 6585 BoxTrial.VBox6585.target) :=
  boxMarginAt_mono marginAt_6585 (by decide +kernel)
open private BoxTrial.VBox6586.whole_ok BoxTrial.VBox6586.node_checks BoxTrial.VBox6586.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6586
/-- archive line 6586: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6586 : BoxMarginAt BoxTrial.VBox6586.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6586.whole_ok BoxTrial.VBox6586.node_checks (by decide +kernel)
theorem marginK_6586 : BoxMarginAt BoxTrial.VBox6586.target (floorOfK 4000 6586 BoxTrial.VBox6586.target) :=
  boxMarginAt_mono marginAt_6586 (by decide +kernel)
end BoxTrial.VAt_c046
