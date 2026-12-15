import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16381
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16382
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16385
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16386
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16389
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16390
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16392
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16393
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16402
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16403
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16420
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16421
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16422
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16430
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16431
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16433
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16434
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16437
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16438
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16440
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16441
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16446
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16447
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16450
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16451
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16452
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16455
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16456
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16460
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16462
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16463
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16465
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16471
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16472
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16474
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16478
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16479
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16481
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16524
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16538
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16540
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16545
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16551
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16567
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16568
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16570
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16571
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16574
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16576
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16577
namespace BoxTrial.VAt_c100
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox16381.whole_ok BoxTrial.VBox16381.node_checks BoxTrial.VBox16381.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16381
/-- archive line 16381: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16381 : BoxMarginAt BoxTrial.VBox16381.target (19/2000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16381.whole_ok BoxTrial.VBox16381.node_checks (by decide +kernel)
theorem marginK_16381 : BoxMarginAt BoxTrial.VBox16381.target (floorOfK 4000 16381 BoxTrial.VBox16381.target) :=
  boxMarginAt_mono marginAt_16381 (by decide +kernel)
open private BoxTrial.VBox16382.whole_ok BoxTrial.VBox16382.node_checks BoxTrial.VBox16382.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16382
/-- archive line 16382: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16382 : BoxMarginAt BoxTrial.VBox16382.target (23/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16382.whole_ok BoxTrial.VBox16382.node_checks (by decide +kernel)
theorem marginK_16382 : BoxMarginAt BoxTrial.VBox16382.target (floorOfK 4000 16382 BoxTrial.VBox16382.target) :=
  boxMarginAt_mono marginAt_16382 (by decide +kernel)
open private BoxTrial.VBox16385.whole_ok BoxTrial.VBox16385.node_checks BoxTrial.VBox16385.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16385
/-- archive line 16385: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16385 : BoxMarginAt BoxTrial.VBox16385.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16385.whole_ok BoxTrial.VBox16385.node_checks (by decide +kernel)
theorem marginK_16385 : BoxMarginAt BoxTrial.VBox16385.target (floorOfK 4000 16385 BoxTrial.VBox16385.target) :=
  boxMarginAt_mono marginAt_16385 (by decide +kernel)
open private BoxTrial.VBox16386.whole_ok BoxTrial.VBox16386.node_checks BoxTrial.VBox16386.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16386
/-- archive line 16386: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16386 : BoxMarginAt BoxTrial.VBox16386.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16386.whole_ok BoxTrial.VBox16386.node_checks (by decide +kernel)
theorem marginK_16386 : BoxMarginAt BoxTrial.VBox16386.target (floorOfK 4000 16386 BoxTrial.VBox16386.target) :=
  boxMarginAt_mono marginAt_16386 (by decide +kernel)
open private BoxTrial.VBox16389.whole_ok BoxTrial.VBox16389.node_checks BoxTrial.VBox16389.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16389
/-- archive line 16389: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16389 : BoxMarginAt BoxTrial.VBox16389.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16389.whole_ok BoxTrial.VBox16389.node_checks (by decide +kernel)
theorem marginK_16389 : BoxMarginAt BoxTrial.VBox16389.target (floorOfK 4000 16389 BoxTrial.VBox16389.target) :=
  boxMarginAt_mono marginAt_16389 (by decide +kernel)
open private BoxTrial.VBox16390.whole_ok BoxTrial.VBox16390.node_checks BoxTrial.VBox16390.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16390
/-- archive line 16390: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16390 : BoxMarginAt BoxTrial.VBox16390.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16390.whole_ok BoxTrial.VBox16390.node_checks (by decide +kernel)
theorem marginK_16390 : BoxMarginAt BoxTrial.VBox16390.target (floorOfK 4000 16390 BoxTrial.VBox16390.target) :=
  boxMarginAt_mono marginAt_16390 (by decide +kernel)
open private BoxTrial.VBox16392.whole_ok BoxTrial.VBox16392.node_checks BoxTrial.VBox16392.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16392
/-- archive line 16392: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16392 : BoxMarginAt BoxTrial.VBox16392.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16392.whole_ok BoxTrial.VBox16392.node_checks (by decide +kernel)
theorem marginK_16392 : BoxMarginAt BoxTrial.VBox16392.target (floorOfK 4000 16392 BoxTrial.VBox16392.target) :=
  boxMarginAt_mono marginAt_16392 (by decide +kernel)
open private BoxTrial.VBox16393.whole_ok BoxTrial.VBox16393.node_checks BoxTrial.VBox16393.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16393
/-- archive line 16393: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16393 : BoxMarginAt BoxTrial.VBox16393.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16393.whole_ok BoxTrial.VBox16393.node_checks (by decide +kernel)
theorem marginK_16393 : BoxMarginAt BoxTrial.VBox16393.target (floorOfK 4000 16393 BoxTrial.VBox16393.target) :=
  boxMarginAt_mono marginAt_16393 (by decide +kernel)
open private BoxTrial.VBox16402.whole_ok BoxTrial.VBox16402.node_checks BoxTrial.VBox16402.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16402
/-- archive line 16402: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16402 : BoxMarginAt BoxTrial.VBox16402.target (3/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16402.whole_ok BoxTrial.VBox16402.node_checks (by decide +kernel)
theorem marginK_16402 : BoxMarginAt BoxTrial.VBox16402.target (floorOfK 4000 16402 BoxTrial.VBox16402.target) :=
  boxMarginAt_mono marginAt_16402 (by decide +kernel)
open private BoxTrial.VBox16403.whole_ok BoxTrial.VBox16403.node_checks BoxTrial.VBox16403.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16403
/-- archive line 16403: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16403 : BoxMarginAt BoxTrial.VBox16403.target (39/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16403.whole_ok BoxTrial.VBox16403.node_checks (by decide +kernel)
theorem marginK_16403 : BoxMarginAt BoxTrial.VBox16403.target (floorOfK 4000 16403 BoxTrial.VBox16403.target) :=
  boxMarginAt_mono marginAt_16403 (by decide +kernel)
open private BoxTrial.VBox16420.whole_ok BoxTrial.VBox16420.node_checks BoxTrial.VBox16420.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16420
/-- archive line 16420: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16420 : BoxMarginAt BoxTrial.VBox16420.target (77/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16420.whole_ok BoxTrial.VBox16420.node_checks (by decide +kernel)
theorem marginK_16420 : BoxMarginAt BoxTrial.VBox16420.target (floorOfK 4000 16420 BoxTrial.VBox16420.target) :=
  boxMarginAt_mono marginAt_16420 (by decide +kernel)
open private BoxTrial.VBox16421.whole_ok BoxTrial.VBox16421.node_checks BoxTrial.VBox16421.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16421
/-- archive line 16421: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16421 : BoxMarginAt BoxTrial.VBox16421.target (23/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16421.whole_ok BoxTrial.VBox16421.node_checks (by decide +kernel)
theorem marginK_16421 : BoxMarginAt BoxTrial.VBox16421.target (floorOfK 4000 16421 BoxTrial.VBox16421.target) :=
  boxMarginAt_mono marginAt_16421 (by decide +kernel)
open private BoxTrial.VBox16422.whole_ok BoxTrial.VBox16422.node_checks BoxTrial.VBox16422.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16422
/-- archive line 16422: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16422 : BoxMarginAt BoxTrial.VBox16422.target (19/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16422.whole_ok BoxTrial.VBox16422.node_checks (by decide +kernel)
theorem marginK_16422 : BoxMarginAt BoxTrial.VBox16422.target (floorOfK 4000 16422 BoxTrial.VBox16422.target) :=
  boxMarginAt_mono marginAt_16422 (by decide +kernel)
open private BoxTrial.VBox16430.whole_ok BoxTrial.VBox16430.node_checks BoxTrial.VBox16430.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16430
/-- archive line 16430: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16430 : BoxMarginAt BoxTrial.VBox16430.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16430.whole_ok BoxTrial.VBox16430.node_checks (by decide +kernel)
theorem marginK_16430 : BoxMarginAt BoxTrial.VBox16430.target (floorOfK 4000 16430 BoxTrial.VBox16430.target) :=
  boxMarginAt_mono marginAt_16430 (by decide +kernel)
open private BoxTrial.VBox16431.whole_ok BoxTrial.VBox16431.node_checks BoxTrial.VBox16431.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16431
/-- archive line 16431: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16431 : BoxMarginAt BoxTrial.VBox16431.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox16431.whole_ok BoxTrial.VBox16431.node_checks (by decide +kernel)
theorem marginK_16431 : BoxMarginAt BoxTrial.VBox16431.target (floorOfK 4000 16431 BoxTrial.VBox16431.target) :=
  boxMarginAt_mono marginAt_16431 (by decide +kernel)
open private BoxTrial.VBox16433.whole_ok BoxTrial.VBox16433.node_checks BoxTrial.VBox16433.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16433
/-- archive line 16433: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16433 : BoxMarginAt BoxTrial.VBox16433.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox16433.whole_ok BoxTrial.VBox16433.node_checks (by decide +kernel)
theorem marginK_16433 : BoxMarginAt BoxTrial.VBox16433.target (floorOfK 4000 16433 BoxTrial.VBox16433.target) :=
  boxMarginAt_mono marginAt_16433 (by decide +kernel)
open private BoxTrial.VBox16434.whole_ok BoxTrial.VBox16434.node_checks BoxTrial.VBox16434.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16434
/-- archive line 16434: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16434 : BoxMarginAt BoxTrial.VBox16434.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16434.whole_ok BoxTrial.VBox16434.node_checks (by decide +kernel)
theorem marginK_16434 : BoxMarginAt BoxTrial.VBox16434.target (floorOfK 4000 16434 BoxTrial.VBox16434.target) :=
  boxMarginAt_mono marginAt_16434 (by decide +kernel)
open private BoxTrial.VBox16437.whole_ok BoxTrial.VBox16437.node_checks BoxTrial.VBox16437.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16437
/-- archive line 16437: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16437 : BoxMarginAt BoxTrial.VBox16437.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox16437.whole_ok BoxTrial.VBox16437.node_checks (by decide +kernel)
theorem marginK_16437 : BoxMarginAt BoxTrial.VBox16437.target (floorOfK 4000 16437 BoxTrial.VBox16437.target) :=
  boxMarginAt_mono marginAt_16437 (by decide +kernel)
open private BoxTrial.VBox16438.whole_ok BoxTrial.VBox16438.node_checks BoxTrial.VBox16438.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16438
/-- archive line 16438: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16438 : BoxMarginAt BoxTrial.VBox16438.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16438.whole_ok BoxTrial.VBox16438.node_checks (by decide +kernel)
theorem marginK_16438 : BoxMarginAt BoxTrial.VBox16438.target (floorOfK 4000 16438 BoxTrial.VBox16438.target) :=
  boxMarginAt_mono marginAt_16438 (by decide +kernel)
open private BoxTrial.VBox16440.whole_ok BoxTrial.VBox16440.node_checks BoxTrial.VBox16440.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16440
/-- archive line 16440: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16440 : BoxMarginAt BoxTrial.VBox16440.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16440.whole_ok BoxTrial.VBox16440.node_checks (by decide +kernel)
theorem marginK_16440 : BoxMarginAt BoxTrial.VBox16440.target (floorOfK 4000 16440 BoxTrial.VBox16440.target) :=
  boxMarginAt_mono marginAt_16440 (by decide +kernel)
open private BoxTrial.VBox16441.whole_ok BoxTrial.VBox16441.node_checks BoxTrial.VBox16441.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16441
/-- archive line 16441: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16441 : BoxMarginAt BoxTrial.VBox16441.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16441.whole_ok BoxTrial.VBox16441.node_checks (by decide +kernel)
theorem marginK_16441 : BoxMarginAt BoxTrial.VBox16441.target (floorOfK 4000 16441 BoxTrial.VBox16441.target) :=
  boxMarginAt_mono marginAt_16441 (by decide +kernel)
open private BoxTrial.VBox16446.whole_ok BoxTrial.VBox16446.node_checks BoxTrial.VBox16446.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16446
/-- archive line 16446: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16446 : BoxMarginAt BoxTrial.VBox16446.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16446.whole_ok BoxTrial.VBox16446.node_checks (by decide +kernel)
theorem marginK_16446 : BoxMarginAt BoxTrial.VBox16446.target (floorOfK 4000 16446 BoxTrial.VBox16446.target) :=
  boxMarginAt_mono marginAt_16446 (by decide +kernel)
open private BoxTrial.VBox16447.whole_ok BoxTrial.VBox16447.node_checks BoxTrial.VBox16447.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16447
/-- archive line 16447: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16447 : BoxMarginAt BoxTrial.VBox16447.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox16447.whole_ok BoxTrial.VBox16447.node_checks (by decide +kernel)
theorem marginK_16447 : BoxMarginAt BoxTrial.VBox16447.target (floorOfK 4000 16447 BoxTrial.VBox16447.target) :=
  boxMarginAt_mono marginAt_16447 (by decide +kernel)
open private BoxTrial.VBox16450.whole_ok BoxTrial.VBox16450.node_checks BoxTrial.VBox16450.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16450
/-- archive line 16450: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16450 : BoxMarginAt BoxTrial.VBox16450.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16450.whole_ok BoxTrial.VBox16450.node_checks (by decide +kernel)
theorem marginK_16450 : BoxMarginAt BoxTrial.VBox16450.target (floorOfK 4000 16450 BoxTrial.VBox16450.target) :=
  boxMarginAt_mono marginAt_16450 (by decide +kernel)
open private BoxTrial.VBox16451.whole_ok BoxTrial.VBox16451.node_checks BoxTrial.VBox16451.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16451
/-- archive line 16451: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16451 : BoxMarginAt BoxTrial.VBox16451.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16451.whole_ok BoxTrial.VBox16451.node_checks (by decide +kernel)
theorem marginK_16451 : BoxMarginAt BoxTrial.VBox16451.target (floorOfK 4000 16451 BoxTrial.VBox16451.target) :=
  boxMarginAt_mono marginAt_16451 (by decide +kernel)
open private BoxTrial.VBox16452.whole_ok BoxTrial.VBox16452.node_checks BoxTrial.VBox16452.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16452
/-- archive line 16452: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16452 : BoxMarginAt BoxTrial.VBox16452.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16452.whole_ok BoxTrial.VBox16452.node_checks (by decide +kernel)
theorem marginK_16452 : BoxMarginAt BoxTrial.VBox16452.target (floorOfK 4000 16452 BoxTrial.VBox16452.target) :=
  boxMarginAt_mono marginAt_16452 (by decide +kernel)
open private BoxTrial.VBox16455.whole_ok BoxTrial.VBox16455.node_checks BoxTrial.VBox16455.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16455
/-- archive line 16455: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16455 : BoxMarginAt BoxTrial.VBox16455.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16455.whole_ok BoxTrial.VBox16455.node_checks (by decide +kernel)
theorem marginK_16455 : BoxMarginAt BoxTrial.VBox16455.target (floorOfK 4000 16455 BoxTrial.VBox16455.target) :=
  boxMarginAt_mono marginAt_16455 (by decide +kernel)
open private BoxTrial.VBox16456.whole_ok BoxTrial.VBox16456.node_checks BoxTrial.VBox16456.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16456
/-- archive line 16456: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16456 : BoxMarginAt BoxTrial.VBox16456.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16456.whole_ok BoxTrial.VBox16456.node_checks (by decide +kernel)
theorem marginK_16456 : BoxMarginAt BoxTrial.VBox16456.target (floorOfK 4000 16456 BoxTrial.VBox16456.target) :=
  boxMarginAt_mono marginAt_16456 (by decide +kernel)
open private BoxTrial.VBox16460.whole_ok BoxTrial.VBox16460.node_checks BoxTrial.VBox16460.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16460
/-- archive line 16460: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16460 : BoxMarginAt BoxTrial.VBox16460.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16460.whole_ok BoxTrial.VBox16460.node_checks (by decide +kernel)
theorem marginK_16460 : BoxMarginAt BoxTrial.VBox16460.target (floorOfK 4000 16460 BoxTrial.VBox16460.target) :=
  boxMarginAt_mono marginAt_16460 (by decide +kernel)
open private BoxTrial.VBox16462.whole_ok BoxTrial.VBox16462.node_checks BoxTrial.VBox16462.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16462
/-- archive line 16462: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16462 : BoxMarginAt BoxTrial.VBox16462.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16462.whole_ok BoxTrial.VBox16462.node_checks (by decide +kernel)
theorem marginK_16462 : BoxMarginAt BoxTrial.VBox16462.target (floorOfK 4000 16462 BoxTrial.VBox16462.target) :=
  boxMarginAt_mono marginAt_16462 (by decide +kernel)
open private BoxTrial.VBox16463.whole_ok BoxTrial.VBox16463.node_checks BoxTrial.VBox16463.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16463
/-- archive line 16463: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16463 : BoxMarginAt BoxTrial.VBox16463.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16463.whole_ok BoxTrial.VBox16463.node_checks (by decide +kernel)
theorem marginK_16463 : BoxMarginAt BoxTrial.VBox16463.target (floorOfK 4000 16463 BoxTrial.VBox16463.target) :=
  boxMarginAt_mono marginAt_16463 (by decide +kernel)
open private BoxTrial.VBox16465.whole_ok BoxTrial.VBox16465.node_checks BoxTrial.VBox16465.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16465
/-- archive line 16465: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16465 : BoxMarginAt BoxTrial.VBox16465.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16465.whole_ok BoxTrial.VBox16465.node_checks (by decide +kernel)
theorem marginK_16465 : BoxMarginAt BoxTrial.VBox16465.target (floorOfK 4000 16465 BoxTrial.VBox16465.target) :=
  boxMarginAt_mono marginAt_16465 (by decide +kernel)
open private BoxTrial.VBox16471.whole_ok BoxTrial.VBox16471.node_checks BoxTrial.VBox16471.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16471
/-- archive line 16471: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16471 : BoxMarginAt BoxTrial.VBox16471.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16471.whole_ok BoxTrial.VBox16471.node_checks (by decide +kernel)
theorem marginK_16471 : BoxMarginAt BoxTrial.VBox16471.target (floorOfK 4000 16471 BoxTrial.VBox16471.target) :=
  boxMarginAt_mono marginAt_16471 (by decide +kernel)
open private BoxTrial.VBox16472.whole_ok BoxTrial.VBox16472.node_checks BoxTrial.VBox16472.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16472
/-- archive line 16472: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16472 : BoxMarginAt BoxTrial.VBox16472.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16472.whole_ok BoxTrial.VBox16472.node_checks (by decide +kernel)
theorem marginK_16472 : BoxMarginAt BoxTrial.VBox16472.target (floorOfK 4000 16472 BoxTrial.VBox16472.target) :=
  boxMarginAt_mono marginAt_16472 (by decide +kernel)
open private BoxTrial.VBox16474.whole_ok BoxTrial.VBox16474.node_checks BoxTrial.VBox16474.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16474
/-- archive line 16474: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16474 : BoxMarginAt BoxTrial.VBox16474.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16474.whole_ok BoxTrial.VBox16474.node_checks (by decide +kernel)
theorem marginK_16474 : BoxMarginAt BoxTrial.VBox16474.target (floorOfK 4000 16474 BoxTrial.VBox16474.target) :=
  boxMarginAt_mono marginAt_16474 (by decide +kernel)
open private BoxTrial.VBox16478.whole_ok BoxTrial.VBox16478.node_checks BoxTrial.VBox16478.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16478
/-- archive line 16478: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16478 : BoxMarginAt BoxTrial.VBox16478.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16478.whole_ok BoxTrial.VBox16478.node_checks (by decide +kernel)
theorem marginK_16478 : BoxMarginAt BoxTrial.VBox16478.target (floorOfK 4000 16478 BoxTrial.VBox16478.target) :=
  boxMarginAt_mono marginAt_16478 (by decide +kernel)
open private BoxTrial.VBox16479.whole_ok BoxTrial.VBox16479.node_checks BoxTrial.VBox16479.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16479
/-- archive line 16479: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16479 : BoxMarginAt BoxTrial.VBox16479.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16479.whole_ok BoxTrial.VBox16479.node_checks (by decide +kernel)
theorem marginK_16479 : BoxMarginAt BoxTrial.VBox16479.target (floorOfK 4000 16479 BoxTrial.VBox16479.target) :=
  boxMarginAt_mono marginAt_16479 (by decide +kernel)
open private BoxTrial.VBox16481.whole_ok BoxTrial.VBox16481.node_checks BoxTrial.VBox16481.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16481
/-- archive line 16481: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16481 : BoxMarginAt BoxTrial.VBox16481.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16481.whole_ok BoxTrial.VBox16481.node_checks (by decide +kernel)
theorem marginK_16481 : BoxMarginAt BoxTrial.VBox16481.target (floorOfK 4000 16481 BoxTrial.VBox16481.target) :=
  boxMarginAt_mono marginAt_16481 (by decide +kernel)
open private BoxTrial.VBox16524.whole_ok BoxTrial.VBox16524.node_checks BoxTrial.VBox16524.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16524
/-- archive line 16524: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16524 : BoxMarginAt BoxTrial.VBox16524.target (7/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16524.whole_ok BoxTrial.VBox16524.node_checks (by decide +kernel)
theorem marginK_16524 : BoxMarginAt BoxTrial.VBox16524.target (floorOfK 4000 16524 BoxTrial.VBox16524.target) :=
  boxMarginAt_mono marginAt_16524 (by decide +kernel)
open private BoxTrial.VBox16538.whole_ok BoxTrial.VBox16538.node_checks BoxTrial.VBox16538.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16538
/-- archive line 16538: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16538 : BoxMarginAt BoxTrial.VBox16538.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16538.whole_ok BoxTrial.VBox16538.node_checks (by decide +kernel)
theorem marginK_16538 : BoxMarginAt BoxTrial.VBox16538.target (floorOfK 4000 16538 BoxTrial.VBox16538.target) :=
  boxMarginAt_mono marginAt_16538 (by decide +kernel)
open private BoxTrial.VBox16540.whole_ok BoxTrial.VBox16540.node_checks BoxTrial.VBox16540.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16540
/-- archive line 16540: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16540 : BoxMarginAt BoxTrial.VBox16540.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16540.whole_ok BoxTrial.VBox16540.node_checks (by decide +kernel)
theorem marginK_16540 : BoxMarginAt BoxTrial.VBox16540.target (floorOfK 4000 16540 BoxTrial.VBox16540.target) :=
  boxMarginAt_mono marginAt_16540 (by decide +kernel)
open private BoxTrial.VBox16545.whole_ok BoxTrial.VBox16545.node_checks BoxTrial.VBox16545.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16545
/-- archive line 16545: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16545 : BoxMarginAt BoxTrial.VBox16545.target (77/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16545.whole_ok BoxTrial.VBox16545.node_checks (by decide +kernel)
theorem marginK_16545 : BoxMarginAt BoxTrial.VBox16545.target (floorOfK 4000 16545 BoxTrial.VBox16545.target) :=
  boxMarginAt_mono marginAt_16545 (by decide +kernel)
open private BoxTrial.VBox16551.whole_ok BoxTrial.VBox16551.node_checks BoxTrial.VBox16551.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16551
/-- archive line 16551: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16551 : BoxMarginAt BoxTrial.VBox16551.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16551.whole_ok BoxTrial.VBox16551.node_checks (by decide +kernel)
theorem marginK_16551 : BoxMarginAt BoxTrial.VBox16551.target (floorOfK 4000 16551 BoxTrial.VBox16551.target) :=
  boxMarginAt_mono marginAt_16551 (by decide +kernel)
open private BoxTrial.VBox16567.whole_ok BoxTrial.VBox16567.node_checks BoxTrial.VBox16567.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16567
/-- archive line 16567: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16567 : BoxMarginAt BoxTrial.VBox16567.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16567.whole_ok BoxTrial.VBox16567.node_checks (by decide +kernel)
theorem marginK_16567 : BoxMarginAt BoxTrial.VBox16567.target (floorOfK 4000 16567 BoxTrial.VBox16567.target) :=
  boxMarginAt_mono marginAt_16567 (by decide +kernel)
open private BoxTrial.VBox16568.whole_ok BoxTrial.VBox16568.node_checks BoxTrial.VBox16568.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16568
/-- archive line 16568: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16568 : BoxMarginAt BoxTrial.VBox16568.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16568.whole_ok BoxTrial.VBox16568.node_checks (by decide +kernel)
theorem marginK_16568 : BoxMarginAt BoxTrial.VBox16568.target (floorOfK 4000 16568 BoxTrial.VBox16568.target) :=
  boxMarginAt_mono marginAt_16568 (by decide +kernel)
open private BoxTrial.VBox16570.whole_ok BoxTrial.VBox16570.node_checks BoxTrial.VBox16570.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16570
/-- archive line 16570: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16570 : BoxMarginAt BoxTrial.VBox16570.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox16570.whole_ok BoxTrial.VBox16570.node_checks (by decide +kernel)
theorem marginK_16570 : BoxMarginAt BoxTrial.VBox16570.target (floorOfK 4000 16570 BoxTrial.VBox16570.target) :=
  boxMarginAt_mono marginAt_16570 (by decide +kernel)
open private BoxTrial.VBox16571.whole_ok BoxTrial.VBox16571.node_checks BoxTrial.VBox16571.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16571
/-- archive line 16571: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16571 : BoxMarginAt BoxTrial.VBox16571.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16571.whole_ok BoxTrial.VBox16571.node_checks (by decide +kernel)
theorem marginK_16571 : BoxMarginAt BoxTrial.VBox16571.target (floorOfK 4000 16571 BoxTrial.VBox16571.target) :=
  boxMarginAt_mono marginAt_16571 (by decide +kernel)
open private BoxTrial.VBox16574.whole_ok BoxTrial.VBox16574.node_checks BoxTrial.VBox16574.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16574
/-- archive line 16574: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16574 : BoxMarginAt BoxTrial.VBox16574.target (47/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16574.whole_ok BoxTrial.VBox16574.node_checks (by decide +kernel)
theorem marginK_16574 : BoxMarginAt BoxTrial.VBox16574.target (floorOfK 4000 16574 BoxTrial.VBox16574.target) :=
  boxMarginAt_mono marginAt_16574 (by decide +kernel)
open private BoxTrial.VBox16576.whole_ok BoxTrial.VBox16576.node_checks BoxTrial.VBox16576.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16576
/-- archive line 16576: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16576 : BoxMarginAt BoxTrial.VBox16576.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16576.whole_ok BoxTrial.VBox16576.node_checks (by decide +kernel)
theorem marginK_16576 : BoxMarginAt BoxTrial.VBox16576.target (floorOfK 4000 16576 BoxTrial.VBox16576.target) :=
  boxMarginAt_mono marginAt_16576 (by decide +kernel)
open private BoxTrial.VBox16577.whole_ok BoxTrial.VBox16577.node_checks BoxTrial.VBox16577.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16577
/-- archive line 16577: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16577 : BoxMarginAt BoxTrial.VBox16577.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16577.whole_ok BoxTrial.VBox16577.node_checks (by decide +kernel)
theorem marginK_16577 : BoxMarginAt BoxTrial.VBox16577.target (floorOfK 4000 16577 BoxTrial.VBox16577.target) :=
  boxMarginAt_mono marginAt_16577 (by decide +kernel)
end BoxTrial.VAt_c100
