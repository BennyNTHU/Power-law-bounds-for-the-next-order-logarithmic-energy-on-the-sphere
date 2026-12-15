import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13402
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13403
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13415
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13416
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13420
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13422
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13423
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13426
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13427
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13432
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13433
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13435
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13440
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13449
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13453
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13454
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13456
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13460
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13462
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13469
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13470
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13482
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13495
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13498
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13513
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13860
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13864
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13865
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13886
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13889
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13890
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13896
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13899
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13900
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13903
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13904
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13906
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13907
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13917
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13919
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13920
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13925
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13928
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13930
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13931
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13933
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13935
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13936
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13942
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13943
namespace BoxTrial.VAt_c092
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox13402.whole_ok BoxTrial.VBox13402.node_checks BoxTrial.VBox13402.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13402
/-- archive line 13402: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13402 : BoxMarginAt BoxTrial.VBox13402.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13402.whole_ok BoxTrial.VBox13402.node_checks (by decide +kernel)
theorem marginK_13402 : BoxMarginAt BoxTrial.VBox13402.target (floorOfK 4000 13402 BoxTrial.VBox13402.target) :=
  boxMarginAt_mono marginAt_13402 (by decide +kernel)
open private BoxTrial.VBox13403.whole_ok BoxTrial.VBox13403.node_checks BoxTrial.VBox13403.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13403
/-- archive line 13403: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13403 : BoxMarginAt BoxTrial.VBox13403.target (9/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13403.whole_ok BoxTrial.VBox13403.node_checks (by decide +kernel)
theorem marginK_13403 : BoxMarginAt BoxTrial.VBox13403.target (floorOfK 4000 13403 BoxTrial.VBox13403.target) :=
  boxMarginAt_mono marginAt_13403 (by decide +kernel)
open private BoxTrial.VBox13415.whole_ok BoxTrial.VBox13415.node_checks BoxTrial.VBox13415.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13415
/-- archive line 13415: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13415 : BoxMarginAt BoxTrial.VBox13415.target (9/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13415.whole_ok BoxTrial.VBox13415.node_checks (by decide +kernel)
theorem marginK_13415 : BoxMarginAt BoxTrial.VBox13415.target (floorOfK 4000 13415 BoxTrial.VBox13415.target) :=
  boxMarginAt_mono marginAt_13415 (by decide +kernel)
open private BoxTrial.VBox13416.whole_ok BoxTrial.VBox13416.node_checks BoxTrial.VBox13416.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13416
/-- archive line 13416: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13416 : BoxMarginAt BoxTrial.VBox13416.target (69/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13416.whole_ok BoxTrial.VBox13416.node_checks (by decide +kernel)
theorem marginK_13416 : BoxMarginAt BoxTrial.VBox13416.target (floorOfK 4000 13416 BoxTrial.VBox13416.target) :=
  boxMarginAt_mono marginAt_13416 (by decide +kernel)
open private BoxTrial.VBox13420.whole_ok BoxTrial.VBox13420.node_checks BoxTrial.VBox13420.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13420
/-- archive line 13420: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13420 : BoxMarginAt BoxTrial.VBox13420.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13420.whole_ok BoxTrial.VBox13420.node_checks (by decide +kernel)
theorem marginK_13420 : BoxMarginAt BoxTrial.VBox13420.target (floorOfK 4000 13420 BoxTrial.VBox13420.target) :=
  boxMarginAt_mono marginAt_13420 (by decide +kernel)
open private BoxTrial.VBox13422.whole_ok BoxTrial.VBox13422.node_checks BoxTrial.VBox13422.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13422
/-- archive line 13422: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13422 : BoxMarginAt BoxTrial.VBox13422.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13422.whole_ok BoxTrial.VBox13422.node_checks (by decide +kernel)
theorem marginK_13422 : BoxMarginAt BoxTrial.VBox13422.target (floorOfK 4000 13422 BoxTrial.VBox13422.target) :=
  boxMarginAt_mono marginAt_13422 (by decide +kernel)
open private BoxTrial.VBox13423.whole_ok BoxTrial.VBox13423.node_checks BoxTrial.VBox13423.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13423
/-- archive line 13423: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13423 : BoxMarginAt BoxTrial.VBox13423.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13423.whole_ok BoxTrial.VBox13423.node_checks (by decide +kernel)
theorem marginK_13423 : BoxMarginAt BoxTrial.VBox13423.target (floorOfK 4000 13423 BoxTrial.VBox13423.target) :=
  boxMarginAt_mono marginAt_13423 (by decide +kernel)
open private BoxTrial.VBox13426.whole_ok BoxTrial.VBox13426.node_checks BoxTrial.VBox13426.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13426
/-- archive line 13426: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13426 : BoxMarginAt BoxTrial.VBox13426.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13426.whole_ok BoxTrial.VBox13426.node_checks (by decide +kernel)
theorem marginK_13426 : BoxMarginAt BoxTrial.VBox13426.target (floorOfK 4000 13426 BoxTrial.VBox13426.target) :=
  boxMarginAt_mono marginAt_13426 (by decide +kernel)
open private BoxTrial.VBox13427.whole_ok BoxTrial.VBox13427.node_checks BoxTrial.VBox13427.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13427
/-- archive line 13427: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13427 : BoxMarginAt BoxTrial.VBox13427.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13427.whole_ok BoxTrial.VBox13427.node_checks (by decide +kernel)
theorem marginK_13427 : BoxMarginAt BoxTrial.VBox13427.target (floorOfK 4000 13427 BoxTrial.VBox13427.target) :=
  boxMarginAt_mono marginAt_13427 (by decide +kernel)
open private BoxTrial.VBox13432.whole_ok BoxTrial.VBox13432.node_checks BoxTrial.VBox13432.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13432
/-- archive line 13432: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13432 : BoxMarginAt BoxTrial.VBox13432.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13432.whole_ok BoxTrial.VBox13432.node_checks (by decide +kernel)
theorem marginK_13432 : BoxMarginAt BoxTrial.VBox13432.target (floorOfK 4000 13432 BoxTrial.VBox13432.target) :=
  boxMarginAt_mono marginAt_13432 (by decide +kernel)
open private BoxTrial.VBox13433.whole_ok BoxTrial.VBox13433.node_checks BoxTrial.VBox13433.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13433
/-- archive line 13433: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13433 : BoxMarginAt BoxTrial.VBox13433.target (27/5000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13433.whole_ok BoxTrial.VBox13433.node_checks (by decide +kernel)
theorem marginK_13433 : BoxMarginAt BoxTrial.VBox13433.target (floorOfK 4000 13433 BoxTrial.VBox13433.target) :=
  boxMarginAt_mono marginAt_13433 (by decide +kernel)
open private BoxTrial.VBox13435.whole_ok BoxTrial.VBox13435.node_checks BoxTrial.VBox13435.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13435
/-- archive line 13435: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13435 : BoxMarginAt BoxTrial.VBox13435.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13435.whole_ok BoxTrial.VBox13435.node_checks (by decide +kernel)
theorem marginK_13435 : BoxMarginAt BoxTrial.VBox13435.target (floorOfK 4000 13435 BoxTrial.VBox13435.target) :=
  boxMarginAt_mono marginAt_13435 (by decide +kernel)
open private BoxTrial.VBox13440.whole_ok BoxTrial.VBox13440.node_checks BoxTrial.VBox13440.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13440
/-- archive line 13440: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13440 : BoxMarginAt BoxTrial.VBox13440.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13440.whole_ok BoxTrial.VBox13440.node_checks (by decide +kernel)
theorem marginK_13440 : BoxMarginAt BoxTrial.VBox13440.target (floorOfK 4000 13440 BoxTrial.VBox13440.target) :=
  boxMarginAt_mono marginAt_13440 (by decide +kernel)
open private BoxTrial.VBox13449.whole_ok BoxTrial.VBox13449.node_checks BoxTrial.VBox13449.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13449
/-- archive line 13449: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13449 : BoxMarginAt BoxTrial.VBox13449.target (11/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13449.whole_ok BoxTrial.VBox13449.node_checks (by decide +kernel)
theorem marginK_13449 : BoxMarginAt BoxTrial.VBox13449.target (floorOfK 4000 13449 BoxTrial.VBox13449.target) :=
  boxMarginAt_mono marginAt_13449 (by decide +kernel)
open private BoxTrial.VBox13453.whole_ok BoxTrial.VBox13453.node_checks BoxTrial.VBox13453.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13453
/-- archive line 13453: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13453 : BoxMarginAt BoxTrial.VBox13453.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13453.whole_ok BoxTrial.VBox13453.node_checks (by decide +kernel)
theorem marginK_13453 : BoxMarginAt BoxTrial.VBox13453.target (floorOfK 4000 13453 BoxTrial.VBox13453.target) :=
  boxMarginAt_mono marginAt_13453 (by decide +kernel)
open private BoxTrial.VBox13454.whole_ok BoxTrial.VBox13454.node_checks BoxTrial.VBox13454.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13454
/-- archive line 13454: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13454 : BoxMarginAt BoxTrial.VBox13454.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13454.whole_ok BoxTrial.VBox13454.node_checks (by decide +kernel)
theorem marginK_13454 : BoxMarginAt BoxTrial.VBox13454.target (floorOfK 4000 13454 BoxTrial.VBox13454.target) :=
  boxMarginAt_mono marginAt_13454 (by decide +kernel)
open private BoxTrial.VBox13456.whole_ok BoxTrial.VBox13456.node_checks BoxTrial.VBox13456.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13456
/-- archive line 13456: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13456 : BoxMarginAt BoxTrial.VBox13456.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13456.whole_ok BoxTrial.VBox13456.node_checks (by decide +kernel)
theorem marginK_13456 : BoxMarginAt BoxTrial.VBox13456.target (floorOfK 4000 13456 BoxTrial.VBox13456.target) :=
  boxMarginAt_mono marginAt_13456 (by decide +kernel)
open private BoxTrial.VBox13460.whole_ok BoxTrial.VBox13460.node_checks BoxTrial.VBox13460.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13460
/-- archive line 13460: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13460 : BoxMarginAt BoxTrial.VBox13460.target (81/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13460.whole_ok BoxTrial.VBox13460.node_checks (by decide +kernel)
theorem marginK_13460 : BoxMarginAt BoxTrial.VBox13460.target (floorOfK 4000 13460 BoxTrial.VBox13460.target) :=
  boxMarginAt_mono marginAt_13460 (by decide +kernel)
open private BoxTrial.VBox13462.whole_ok BoxTrial.VBox13462.node_checks BoxTrial.VBox13462.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13462
/-- archive line 13462: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13462 : BoxMarginAt BoxTrial.VBox13462.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13462.whole_ok BoxTrial.VBox13462.node_checks (by decide +kernel)
theorem marginK_13462 : BoxMarginAt BoxTrial.VBox13462.target (floorOfK 4000 13462 BoxTrial.VBox13462.target) :=
  boxMarginAt_mono marginAt_13462 (by decide +kernel)
open private BoxTrial.VBox13469.whole_ok BoxTrial.VBox13469.node_checks BoxTrial.VBox13469.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13469
/-- archive line 13469: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13469 : BoxMarginAt BoxTrial.VBox13469.target (9/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13469.whole_ok BoxTrial.VBox13469.node_checks (by decide +kernel)
theorem marginK_13469 : BoxMarginAt BoxTrial.VBox13469.target (floorOfK 4000 13469 BoxTrial.VBox13469.target) :=
  boxMarginAt_mono marginAt_13469 (by decide +kernel)
open private BoxTrial.VBox13470.whole_ok BoxTrial.VBox13470.node_checks BoxTrial.VBox13470.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13470
/-- archive line 13470: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13470 : BoxMarginAt BoxTrial.VBox13470.target (53/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13470.whole_ok BoxTrial.VBox13470.node_checks (by decide +kernel)
theorem marginK_13470 : BoxMarginAt BoxTrial.VBox13470.target (floorOfK 4000 13470 BoxTrial.VBox13470.target) :=
  boxMarginAt_mono marginAt_13470 (by decide +kernel)
open private BoxTrial.VBox13482.whole_ok BoxTrial.VBox13482.node_checks BoxTrial.VBox13482.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13482
/-- archive line 13482: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13482 : BoxMarginAt BoxTrial.VBox13482.target (3/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13482.whole_ok BoxTrial.VBox13482.node_checks (by decide +kernel)
theorem marginK_13482 : BoxMarginAt BoxTrial.VBox13482.target (floorOfK 4000 13482 BoxTrial.VBox13482.target) :=
  boxMarginAt_mono marginAt_13482 (by decide +kernel)
open private BoxTrial.VBox13495.whole_ok BoxTrial.VBox13495.node_checks BoxTrial.VBox13495.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13495
/-- archive line 13495: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13495 : BoxMarginAt BoxTrial.VBox13495.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13495.whole_ok BoxTrial.VBox13495.node_checks (by decide +kernel)
theorem marginK_13495 : BoxMarginAt BoxTrial.VBox13495.target (floorOfK 4000 13495 BoxTrial.VBox13495.target) :=
  boxMarginAt_mono marginAt_13495 (by decide +kernel)
open private BoxTrial.VBox13498.whole_ok BoxTrial.VBox13498.node_checks BoxTrial.VBox13498.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13498
/-- archive line 13498: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13498 : BoxMarginAt BoxTrial.VBox13498.target (89/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13498.whole_ok BoxTrial.VBox13498.node_checks (by decide +kernel)
theorem marginK_13498 : BoxMarginAt BoxTrial.VBox13498.target (floorOfK 4000 13498 BoxTrial.VBox13498.target) :=
  boxMarginAt_mono marginAt_13498 (by decide +kernel)
open private BoxTrial.VBox13513.whole_ok BoxTrial.VBox13513.node_checks BoxTrial.VBox13513.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13513
/-- archive line 13513: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13513 : BoxMarginAt BoxTrial.VBox13513.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13513.whole_ok BoxTrial.VBox13513.node_checks (by decide +kernel)
theorem marginK_13513 : BoxMarginAt BoxTrial.VBox13513.target (floorOfK 4000 13513 BoxTrial.VBox13513.target) :=
  boxMarginAt_mono marginAt_13513 (by decide +kernel)
open private BoxTrial.VBox13860.whole_ok BoxTrial.VBox13860.node_checks BoxTrial.VBox13860.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13860
/-- archive line 13860: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13860 : BoxMarginAt BoxTrial.VBox13860.target (1/62500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13860.whole_ok BoxTrial.VBox13860.node_checks (by decide +kernel)
theorem marginK_13860 : BoxMarginAt BoxTrial.VBox13860.target (floorOfK 4000 13860 BoxTrial.VBox13860.target) :=
  boxMarginAt_mono marginAt_13860 (by decide +kernel)
open private BoxTrial.VBox13864.whole_ok BoxTrial.VBox13864.node_checks BoxTrial.VBox13864.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13864
/-- archive line 13864: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13864 : BoxMarginAt BoxTrial.VBox13864.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13864.whole_ok BoxTrial.VBox13864.node_checks (by decide +kernel)
theorem marginK_13864 : BoxMarginAt BoxTrial.VBox13864.target (floorOfK 4000 13864 BoxTrial.VBox13864.target) :=
  boxMarginAt_mono marginAt_13864 (by decide +kernel)
open private BoxTrial.VBox13865.whole_ok BoxTrial.VBox13865.node_checks BoxTrial.VBox13865.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13865
/-- archive line 13865: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13865 : BoxMarginAt BoxTrial.VBox13865.target (53/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13865.whole_ok BoxTrial.VBox13865.node_checks (by decide +kernel)
theorem marginK_13865 : BoxMarginAt BoxTrial.VBox13865.target (floorOfK 4000 13865 BoxTrial.VBox13865.target) :=
  boxMarginAt_mono marginAt_13865 (by decide +kernel)
open private BoxTrial.VBox13886.whole_ok BoxTrial.VBox13886.node_checks BoxTrial.VBox13886.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13886
/-- archive line 13886: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13886 : BoxMarginAt BoxTrial.VBox13886.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13886.whole_ok BoxTrial.VBox13886.node_checks (by decide +kernel)
theorem marginK_13886 : BoxMarginAt BoxTrial.VBox13886.target (floorOfK 4000 13886 BoxTrial.VBox13886.target) :=
  boxMarginAt_mono marginAt_13886 (by decide +kernel)
open private BoxTrial.VBox13889.whole_ok BoxTrial.VBox13889.node_checks BoxTrial.VBox13889.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13889
/-- archive line 13889: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13889 : BoxMarginAt BoxTrial.VBox13889.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13889.whole_ok BoxTrial.VBox13889.node_checks (by decide +kernel)
theorem marginK_13889 : BoxMarginAt BoxTrial.VBox13889.target (floorOfK 4000 13889 BoxTrial.VBox13889.target) :=
  boxMarginAt_mono marginAt_13889 (by decide +kernel)
open private BoxTrial.VBox13890.whole_ok BoxTrial.VBox13890.node_checks BoxTrial.VBox13890.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13890
/-- archive line 13890: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13890 : BoxMarginAt BoxTrial.VBox13890.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13890.whole_ok BoxTrial.VBox13890.node_checks (by decide +kernel)
theorem marginK_13890 : BoxMarginAt BoxTrial.VBox13890.target (floorOfK 4000 13890 BoxTrial.VBox13890.target) :=
  boxMarginAt_mono marginAt_13890 (by decide +kernel)
open private BoxTrial.VBox13896.whole_ok BoxTrial.VBox13896.node_checks BoxTrial.VBox13896.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13896
/-- archive line 13896: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13896 : BoxMarginAt BoxTrial.VBox13896.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13896.whole_ok BoxTrial.VBox13896.node_checks (by decide +kernel)
theorem marginK_13896 : BoxMarginAt BoxTrial.VBox13896.target (floorOfK 4000 13896 BoxTrial.VBox13896.target) :=
  boxMarginAt_mono marginAt_13896 (by decide +kernel)
open private BoxTrial.VBox13899.whole_ok BoxTrial.VBox13899.node_checks BoxTrial.VBox13899.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13899
/-- archive line 13899: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13899 : BoxMarginAt BoxTrial.VBox13899.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13899.whole_ok BoxTrial.VBox13899.node_checks (by decide +kernel)
theorem marginK_13899 : BoxMarginAt BoxTrial.VBox13899.target (floorOfK 4000 13899 BoxTrial.VBox13899.target) :=
  boxMarginAt_mono marginAt_13899 (by decide +kernel)
open private BoxTrial.VBox13900.whole_ok BoxTrial.VBox13900.node_checks BoxTrial.VBox13900.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13900
/-- archive line 13900: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13900 : BoxMarginAt BoxTrial.VBox13900.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox13900.whole_ok BoxTrial.VBox13900.node_checks (by decide +kernel)
theorem marginK_13900 : BoxMarginAt BoxTrial.VBox13900.target (floorOfK 4000 13900 BoxTrial.VBox13900.target) :=
  boxMarginAt_mono marginAt_13900 (by decide +kernel)
open private BoxTrial.VBox13903.whole_ok BoxTrial.VBox13903.node_checks BoxTrial.VBox13903.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13903
/-- archive line 13903: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13903 : BoxMarginAt BoxTrial.VBox13903.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13903.whole_ok BoxTrial.VBox13903.node_checks (by decide +kernel)
theorem marginK_13903 : BoxMarginAt BoxTrial.VBox13903.target (floorOfK 4000 13903 BoxTrial.VBox13903.target) :=
  boxMarginAt_mono marginAt_13903 (by decide +kernel)
open private BoxTrial.VBox13904.whole_ok BoxTrial.VBox13904.node_checks BoxTrial.VBox13904.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13904
/-- archive line 13904: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13904 : BoxMarginAt BoxTrial.VBox13904.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13904.whole_ok BoxTrial.VBox13904.node_checks (by decide +kernel)
theorem marginK_13904 : BoxMarginAt BoxTrial.VBox13904.target (floorOfK 4000 13904 BoxTrial.VBox13904.target) :=
  boxMarginAt_mono marginAt_13904 (by decide +kernel)
open private BoxTrial.VBox13906.whole_ok BoxTrial.VBox13906.node_checks BoxTrial.VBox13906.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13906
/-- archive line 13906: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13906 : BoxMarginAt BoxTrial.VBox13906.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13906.whole_ok BoxTrial.VBox13906.node_checks (by decide +kernel)
theorem marginK_13906 : BoxMarginAt BoxTrial.VBox13906.target (floorOfK 4000 13906 BoxTrial.VBox13906.target) :=
  boxMarginAt_mono marginAt_13906 (by decide +kernel)
open private BoxTrial.VBox13907.whole_ok BoxTrial.VBox13907.node_checks BoxTrial.VBox13907.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13907
/-- archive line 13907: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13907 : BoxMarginAt BoxTrial.VBox13907.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13907.whole_ok BoxTrial.VBox13907.node_checks (by decide +kernel)
theorem marginK_13907 : BoxMarginAt BoxTrial.VBox13907.target (floorOfK 4000 13907 BoxTrial.VBox13907.target) :=
  boxMarginAt_mono marginAt_13907 (by decide +kernel)
open private BoxTrial.VBox13917.whole_ok BoxTrial.VBox13917.node_checks BoxTrial.VBox13917.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13917
/-- archive line 13917: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13917 : BoxMarginAt BoxTrial.VBox13917.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13917.whole_ok BoxTrial.VBox13917.node_checks (by decide +kernel)
theorem marginK_13917 : BoxMarginAt BoxTrial.VBox13917.target (floorOfK 4000 13917 BoxTrial.VBox13917.target) :=
  boxMarginAt_mono marginAt_13917 (by decide +kernel)
open private BoxTrial.VBox13919.whole_ok BoxTrial.VBox13919.node_checks BoxTrial.VBox13919.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13919
/-- archive line 13919: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13919 : BoxMarginAt BoxTrial.VBox13919.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox13919.whole_ok BoxTrial.VBox13919.node_checks (by decide +kernel)
theorem marginK_13919 : BoxMarginAt BoxTrial.VBox13919.target (floorOfK 4000 13919 BoxTrial.VBox13919.target) :=
  boxMarginAt_mono marginAt_13919 (by decide +kernel)
open private BoxTrial.VBox13920.whole_ok BoxTrial.VBox13920.node_checks BoxTrial.VBox13920.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13920
/-- archive line 13920: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13920 : BoxMarginAt BoxTrial.VBox13920.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13920.whole_ok BoxTrial.VBox13920.node_checks (by decide +kernel)
theorem marginK_13920 : BoxMarginAt BoxTrial.VBox13920.target (floorOfK 4000 13920 BoxTrial.VBox13920.target) :=
  boxMarginAt_mono marginAt_13920 (by decide +kernel)
open private BoxTrial.VBox13925.whole_ok BoxTrial.VBox13925.node_checks BoxTrial.VBox13925.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13925
/-- archive line 13925: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13925 : BoxMarginAt BoxTrial.VBox13925.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13925.whole_ok BoxTrial.VBox13925.node_checks (by decide +kernel)
theorem marginK_13925 : BoxMarginAt BoxTrial.VBox13925.target (floorOfK 4000 13925 BoxTrial.VBox13925.target) :=
  boxMarginAt_mono marginAt_13925 (by decide +kernel)
open private BoxTrial.VBox13928.whole_ok BoxTrial.VBox13928.node_checks BoxTrial.VBox13928.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13928
/-- archive line 13928: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13928 : BoxMarginAt BoxTrial.VBox13928.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13928.whole_ok BoxTrial.VBox13928.node_checks (by decide +kernel)
theorem marginK_13928 : BoxMarginAt BoxTrial.VBox13928.target (floorOfK 4000 13928 BoxTrial.VBox13928.target) :=
  boxMarginAt_mono marginAt_13928 (by decide +kernel)
open private BoxTrial.VBox13930.whole_ok BoxTrial.VBox13930.node_checks BoxTrial.VBox13930.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13930
/-- archive line 13930: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13930 : BoxMarginAt BoxTrial.VBox13930.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13930.whole_ok BoxTrial.VBox13930.node_checks (by decide +kernel)
theorem marginK_13930 : BoxMarginAt BoxTrial.VBox13930.target (floorOfK 4000 13930 BoxTrial.VBox13930.target) :=
  boxMarginAt_mono marginAt_13930 (by decide +kernel)
open private BoxTrial.VBox13931.whole_ok BoxTrial.VBox13931.node_checks BoxTrial.VBox13931.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13931
/-- archive line 13931: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13931 : BoxMarginAt BoxTrial.VBox13931.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13931.whole_ok BoxTrial.VBox13931.node_checks (by decide +kernel)
theorem marginK_13931 : BoxMarginAt BoxTrial.VBox13931.target (floorOfK 4000 13931 BoxTrial.VBox13931.target) :=
  boxMarginAt_mono marginAt_13931 (by decide +kernel)
open private BoxTrial.VBox13933.whole_ok BoxTrial.VBox13933.node_checks BoxTrial.VBox13933.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13933
/-- archive line 13933: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13933 : BoxMarginAt BoxTrial.VBox13933.target (3/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox13933.whole_ok BoxTrial.VBox13933.node_checks (by decide +kernel)
theorem marginK_13933 : BoxMarginAt BoxTrial.VBox13933.target (floorOfK 4000 13933 BoxTrial.VBox13933.target) :=
  boxMarginAt_mono marginAt_13933 (by decide +kernel)
open private BoxTrial.VBox13935.whole_ok BoxTrial.VBox13935.node_checks BoxTrial.VBox13935.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13935
/-- archive line 13935: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13935 : BoxMarginAt BoxTrial.VBox13935.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13935.whole_ok BoxTrial.VBox13935.node_checks (by decide +kernel)
theorem marginK_13935 : BoxMarginAt BoxTrial.VBox13935.target (floorOfK 4000 13935 BoxTrial.VBox13935.target) :=
  boxMarginAt_mono marginAt_13935 (by decide +kernel)
open private BoxTrial.VBox13936.whole_ok BoxTrial.VBox13936.node_checks BoxTrial.VBox13936.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13936
/-- archive line 13936: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13936 : BoxMarginAt BoxTrial.VBox13936.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13936.whole_ok BoxTrial.VBox13936.node_checks (by decide +kernel)
theorem marginK_13936 : BoxMarginAt BoxTrial.VBox13936.target (floorOfK 4000 13936 BoxTrial.VBox13936.target) :=
  boxMarginAt_mono marginAt_13936 (by decide +kernel)
open private BoxTrial.VBox13942.whole_ok BoxTrial.VBox13942.node_checks BoxTrial.VBox13942.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13942
/-- archive line 13942: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13942 : BoxMarginAt BoxTrial.VBox13942.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13942.whole_ok BoxTrial.VBox13942.node_checks (by decide +kernel)
theorem marginK_13942 : BoxMarginAt BoxTrial.VBox13942.target (floorOfK 4000 13942 BoxTrial.VBox13942.target) :=
  boxMarginAt_mono marginAt_13942 (by decide +kernel)
open private BoxTrial.VBox13943.whole_ok BoxTrial.VBox13943.node_checks BoxTrial.VBox13943.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13943
/-- archive line 13943: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13943 : BoxMarginAt BoxTrial.VBox13943.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13943.whole_ok BoxTrial.VBox13943.node_checks (by decide +kernel)
theorem marginK_13943 : BoxMarginAt BoxTrial.VBox13943.target (floorOfK 4000 13943 BoxTrial.VBox13943.target) :=
  boxMarginAt_mono marginAt_13943 (by decide +kernel)
end BoxTrial.VAt_c092
