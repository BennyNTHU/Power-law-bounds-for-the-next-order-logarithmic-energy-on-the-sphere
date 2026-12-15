import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1469
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1478
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1484
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1485
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1488
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1491
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1492
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1494
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1495
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1501
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1509
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1510
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1512
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1514
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1515
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1518
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1519
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1521
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1523
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1524
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1529
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1530
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1536
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1537
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1558
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1559
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1561
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1565
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1566
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1568
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1600
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1604
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1605
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1607
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1608
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1612
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1613
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1615
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1616
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1619
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1620
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1622
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1623
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1631
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1632
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1639
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1640
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1642
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1643
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1646
namespace BoxTrial.VAt_c010
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox1469.whole_ok BoxTrial.VBox1469.node_checks BoxTrial.VBox1469.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1469
/-- archive line 1469: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1469 : BoxMarginAt BoxTrial.VBox1469.target (37/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1469.whole_ok BoxTrial.VBox1469.node_checks (by decide +kernel)
theorem marginK_1469 : BoxMarginAt BoxTrial.VBox1469.target (floorOfK 4000 1469 BoxTrial.VBox1469.target) :=
  boxMarginAt_mono marginAt_1469 (by decide +kernel)
open private BoxTrial.VBox1478.whole_ok BoxTrial.VBox1478.node_checks BoxTrial.VBox1478.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1478
/-- archive line 1478: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1478 : BoxMarginAt BoxTrial.VBox1478.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1478.whole_ok BoxTrial.VBox1478.node_checks (by decide +kernel)
theorem marginK_1478 : BoxMarginAt BoxTrial.VBox1478.target (floorOfK 4000 1478 BoxTrial.VBox1478.target) :=
  boxMarginAt_mono marginAt_1478 (by decide +kernel)
open private BoxTrial.VBox1484.whole_ok BoxTrial.VBox1484.node_checks BoxTrial.VBox1484.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1484
/-- archive line 1484: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1484 : BoxMarginAt BoxTrial.VBox1484.target (4/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1484.whole_ok BoxTrial.VBox1484.node_checks (by decide +kernel)
theorem marginK_1484 : BoxMarginAt BoxTrial.VBox1484.target (floorOfK 4000 1484 BoxTrial.VBox1484.target) :=
  boxMarginAt_mono marginAt_1484 (by decide +kernel)
open private BoxTrial.VBox1485.whole_ok BoxTrial.VBox1485.node_checks BoxTrial.VBox1485.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1485
/-- archive line 1485: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1485 : BoxMarginAt BoxTrial.VBox1485.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1485.whole_ok BoxTrial.VBox1485.node_checks (by decide +kernel)
theorem marginK_1485 : BoxMarginAt BoxTrial.VBox1485.target (floorOfK 4000 1485 BoxTrial.VBox1485.target) :=
  boxMarginAt_mono marginAt_1485 (by decide +kernel)
open private BoxTrial.VBox1488.whole_ok BoxTrial.VBox1488.node_checks BoxTrial.VBox1488.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1488
/-- archive line 1488: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1488 : BoxMarginAt BoxTrial.VBox1488.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1488.whole_ok BoxTrial.VBox1488.node_checks (by decide +kernel)
theorem marginK_1488 : BoxMarginAt BoxTrial.VBox1488.target (floorOfK 4000 1488 BoxTrial.VBox1488.target) :=
  boxMarginAt_mono marginAt_1488 (by decide +kernel)
open private BoxTrial.VBox1491.whole_ok BoxTrial.VBox1491.node_checks BoxTrial.VBox1491.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1491
/-- archive line 1491: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1491 : BoxMarginAt BoxTrial.VBox1491.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1491.whole_ok BoxTrial.VBox1491.node_checks (by decide +kernel)
theorem marginK_1491 : BoxMarginAt BoxTrial.VBox1491.target (floorOfK 4000 1491 BoxTrial.VBox1491.target) :=
  boxMarginAt_mono marginAt_1491 (by decide +kernel)
open private BoxTrial.VBox1492.whole_ok BoxTrial.VBox1492.node_checks BoxTrial.VBox1492.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1492
/-- archive line 1492: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1492 : BoxMarginAt BoxTrial.VBox1492.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1492.whole_ok BoxTrial.VBox1492.node_checks (by decide +kernel)
theorem marginK_1492 : BoxMarginAt BoxTrial.VBox1492.target (floorOfK 4000 1492 BoxTrial.VBox1492.target) :=
  boxMarginAt_mono marginAt_1492 (by decide +kernel)
open private BoxTrial.VBox1494.whole_ok BoxTrial.VBox1494.node_checks BoxTrial.VBox1494.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1494
/-- archive line 1494: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1494 : BoxMarginAt BoxTrial.VBox1494.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1494.whole_ok BoxTrial.VBox1494.node_checks (by decide +kernel)
theorem marginK_1494 : BoxMarginAt BoxTrial.VBox1494.target (floorOfK 4000 1494 BoxTrial.VBox1494.target) :=
  boxMarginAt_mono marginAt_1494 (by decide +kernel)
open private BoxTrial.VBox1495.whole_ok BoxTrial.VBox1495.node_checks BoxTrial.VBox1495.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1495
/-- archive line 1495: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1495 : BoxMarginAt BoxTrial.VBox1495.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox1495.whole_ok BoxTrial.VBox1495.node_checks (by decide +kernel)
theorem marginK_1495 : BoxMarginAt BoxTrial.VBox1495.target (floorOfK 4000 1495 BoxTrial.VBox1495.target) :=
  boxMarginAt_mono marginAt_1495 (by decide +kernel)
open private BoxTrial.VBox1501.whole_ok BoxTrial.VBox1501.node_checks BoxTrial.VBox1501.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1501
/-- archive line 1501: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1501 : BoxMarginAt BoxTrial.VBox1501.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1501.whole_ok BoxTrial.VBox1501.node_checks (by decide +kernel)
theorem marginK_1501 : BoxMarginAt BoxTrial.VBox1501.target (floorOfK 4000 1501 BoxTrial.VBox1501.target) :=
  boxMarginAt_mono marginAt_1501 (by decide +kernel)
open private BoxTrial.VBox1509.whole_ok BoxTrial.VBox1509.node_checks BoxTrial.VBox1509.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1509
/-- archive line 1509: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1509 : BoxMarginAt BoxTrial.VBox1509.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1509.whole_ok BoxTrial.VBox1509.node_checks (by decide +kernel)
theorem marginK_1509 : BoxMarginAt BoxTrial.VBox1509.target (floorOfK 4000 1509 BoxTrial.VBox1509.target) :=
  boxMarginAt_mono marginAt_1509 (by decide +kernel)
open private BoxTrial.VBox1510.whole_ok BoxTrial.VBox1510.node_checks BoxTrial.VBox1510.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1510
/-- archive line 1510: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1510 : BoxMarginAt BoxTrial.VBox1510.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1510.whole_ok BoxTrial.VBox1510.node_checks (by decide +kernel)
theorem marginK_1510 : BoxMarginAt BoxTrial.VBox1510.target (floorOfK 4000 1510 BoxTrial.VBox1510.target) :=
  boxMarginAt_mono marginAt_1510 (by decide +kernel)
open private BoxTrial.VBox1512.whole_ok BoxTrial.VBox1512.node_checks BoxTrial.VBox1512.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1512
/-- archive line 1512: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1512 : BoxMarginAt BoxTrial.VBox1512.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1512.whole_ok BoxTrial.VBox1512.node_checks (by decide +kernel)
theorem marginK_1512 : BoxMarginAt BoxTrial.VBox1512.target (floorOfK 4000 1512 BoxTrial.VBox1512.target) :=
  boxMarginAt_mono marginAt_1512 (by decide +kernel)
open private BoxTrial.VBox1514.whole_ok BoxTrial.VBox1514.node_checks BoxTrial.VBox1514.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1514
/-- archive line 1514: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1514 : BoxMarginAt BoxTrial.VBox1514.target (9/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1514.whole_ok BoxTrial.VBox1514.node_checks (by decide +kernel)
theorem marginK_1514 : BoxMarginAt BoxTrial.VBox1514.target (floorOfK 4000 1514 BoxTrial.VBox1514.target) :=
  boxMarginAt_mono marginAt_1514 (by decide +kernel)
open private BoxTrial.VBox1515.whole_ok BoxTrial.VBox1515.node_checks BoxTrial.VBox1515.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1515
/-- archive line 1515: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1515 : BoxMarginAt BoxTrial.VBox1515.target (43/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1515.whole_ok BoxTrial.VBox1515.node_checks (by decide +kernel)
theorem marginK_1515 : BoxMarginAt BoxTrial.VBox1515.target (floorOfK 4000 1515 BoxTrial.VBox1515.target) :=
  boxMarginAt_mono marginAt_1515 (by decide +kernel)
open private BoxTrial.VBox1518.whole_ok BoxTrial.VBox1518.node_checks BoxTrial.VBox1518.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1518
/-- archive line 1518: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1518 : BoxMarginAt BoxTrial.VBox1518.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1518.whole_ok BoxTrial.VBox1518.node_checks (by decide +kernel)
theorem marginK_1518 : BoxMarginAt BoxTrial.VBox1518.target (floorOfK 4000 1518 BoxTrial.VBox1518.target) :=
  boxMarginAt_mono marginAt_1518 (by decide +kernel)
open private BoxTrial.VBox1519.whole_ok BoxTrial.VBox1519.node_checks BoxTrial.VBox1519.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1519
/-- archive line 1519: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1519 : BoxMarginAt BoxTrial.VBox1519.target (33/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1519.whole_ok BoxTrial.VBox1519.node_checks (by decide +kernel)
theorem marginK_1519 : BoxMarginAt BoxTrial.VBox1519.target (floorOfK 4000 1519 BoxTrial.VBox1519.target) :=
  boxMarginAt_mono marginAt_1519 (by decide +kernel)
open private BoxTrial.VBox1521.whole_ok BoxTrial.VBox1521.node_checks BoxTrial.VBox1521.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1521
/-- archive line 1521: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1521 : BoxMarginAt BoxTrial.VBox1521.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1521.whole_ok BoxTrial.VBox1521.node_checks (by decide +kernel)
theorem marginK_1521 : BoxMarginAt BoxTrial.VBox1521.target (floorOfK 4000 1521 BoxTrial.VBox1521.target) :=
  boxMarginAt_mono marginAt_1521 (by decide +kernel)
open private BoxTrial.VBox1523.whole_ok BoxTrial.VBox1523.node_checks BoxTrial.VBox1523.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1523
/-- archive line 1523: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1523 : BoxMarginAt BoxTrial.VBox1523.target (21/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1523.whole_ok BoxTrial.VBox1523.node_checks (by decide +kernel)
theorem marginK_1523 : BoxMarginAt BoxTrial.VBox1523.target (floorOfK 4000 1523 BoxTrial.VBox1523.target) :=
  boxMarginAt_mono marginAt_1523 (by decide +kernel)
open private BoxTrial.VBox1524.whole_ok BoxTrial.VBox1524.node_checks BoxTrial.VBox1524.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1524
/-- archive line 1524: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1524 : BoxMarginAt BoxTrial.VBox1524.target (37/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1524.whole_ok BoxTrial.VBox1524.node_checks (by decide +kernel)
theorem marginK_1524 : BoxMarginAt BoxTrial.VBox1524.target (floorOfK 4000 1524 BoxTrial.VBox1524.target) :=
  boxMarginAt_mono marginAt_1524 (by decide +kernel)
open private BoxTrial.VBox1529.whole_ok BoxTrial.VBox1529.node_checks BoxTrial.VBox1529.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1529
/-- archive line 1529: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1529 : BoxMarginAt BoxTrial.VBox1529.target (43/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1529.whole_ok BoxTrial.VBox1529.node_checks (by decide +kernel)
theorem marginK_1529 : BoxMarginAt BoxTrial.VBox1529.target (floorOfK 4000 1529 BoxTrial.VBox1529.target) :=
  boxMarginAt_mono marginAt_1529 (by decide +kernel)
open private BoxTrial.VBox1530.whole_ok BoxTrial.VBox1530.node_checks BoxTrial.VBox1530.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1530
/-- archive line 1530: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1530 : BoxMarginAt BoxTrial.VBox1530.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1530.whole_ok BoxTrial.VBox1530.node_checks (by decide +kernel)
theorem marginK_1530 : BoxMarginAt BoxTrial.VBox1530.target (floorOfK 4000 1530 BoxTrial.VBox1530.target) :=
  boxMarginAt_mono marginAt_1530 (by decide +kernel)
open private BoxTrial.VBox1536.whole_ok BoxTrial.VBox1536.node_checks BoxTrial.VBox1536.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1536
/-- archive line 1536: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1536 : BoxMarginAt BoxTrial.VBox1536.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1536.whole_ok BoxTrial.VBox1536.node_checks (by decide +kernel)
theorem marginK_1536 : BoxMarginAt BoxTrial.VBox1536.target (floorOfK 4000 1536 BoxTrial.VBox1536.target) :=
  boxMarginAt_mono marginAt_1536 (by decide +kernel)
open private BoxTrial.VBox1537.whole_ok BoxTrial.VBox1537.node_checks BoxTrial.VBox1537.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1537
/-- archive line 1537: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1537 : BoxMarginAt BoxTrial.VBox1537.target (4/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1537.whole_ok BoxTrial.VBox1537.node_checks (by decide +kernel)
theorem marginK_1537 : BoxMarginAt BoxTrial.VBox1537.target (floorOfK 4000 1537 BoxTrial.VBox1537.target) :=
  boxMarginAt_mono marginAt_1537 (by decide +kernel)
open private BoxTrial.VBox1558.whole_ok BoxTrial.VBox1558.node_checks BoxTrial.VBox1558.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1558
/-- archive line 1558: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1558 : BoxMarginAt BoxTrial.VBox1558.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1558.whole_ok BoxTrial.VBox1558.node_checks (by decide +kernel)
theorem marginK_1558 : BoxMarginAt BoxTrial.VBox1558.target (floorOfK 4000 1558 BoxTrial.VBox1558.target) :=
  boxMarginAt_mono marginAt_1558 (by decide +kernel)
open private BoxTrial.VBox1559.whole_ok BoxTrial.VBox1559.node_checks BoxTrial.VBox1559.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1559
/-- archive line 1559: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1559 : BoxMarginAt BoxTrial.VBox1559.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox1559.whole_ok BoxTrial.VBox1559.node_checks (by decide +kernel)
theorem marginK_1559 : BoxMarginAt BoxTrial.VBox1559.target (floorOfK 4000 1559 BoxTrial.VBox1559.target) :=
  boxMarginAt_mono marginAt_1559 (by decide +kernel)
open private BoxTrial.VBox1561.whole_ok BoxTrial.VBox1561.node_checks BoxTrial.VBox1561.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1561
/-- archive line 1561: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1561 : BoxMarginAt BoxTrial.VBox1561.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1561.whole_ok BoxTrial.VBox1561.node_checks (by decide +kernel)
theorem marginK_1561 : BoxMarginAt BoxTrial.VBox1561.target (floorOfK 4000 1561 BoxTrial.VBox1561.target) :=
  boxMarginAt_mono marginAt_1561 (by decide +kernel)
open private BoxTrial.VBox1565.whole_ok BoxTrial.VBox1565.node_checks BoxTrial.VBox1565.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1565
/-- archive line 1565: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1565 : BoxMarginAt BoxTrial.VBox1565.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1565.whole_ok BoxTrial.VBox1565.node_checks (by decide +kernel)
theorem marginK_1565 : BoxMarginAt BoxTrial.VBox1565.target (floorOfK 4000 1565 BoxTrial.VBox1565.target) :=
  boxMarginAt_mono marginAt_1565 (by decide +kernel)
open private BoxTrial.VBox1566.whole_ok BoxTrial.VBox1566.node_checks BoxTrial.VBox1566.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1566
/-- archive line 1566: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1566 : BoxMarginAt BoxTrial.VBox1566.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1566.whole_ok BoxTrial.VBox1566.node_checks (by decide +kernel)
theorem marginK_1566 : BoxMarginAt BoxTrial.VBox1566.target (floorOfK 4000 1566 BoxTrial.VBox1566.target) :=
  boxMarginAt_mono marginAt_1566 (by decide +kernel)
open private BoxTrial.VBox1568.whole_ok BoxTrial.VBox1568.node_checks BoxTrial.VBox1568.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1568
/-- archive line 1568: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1568 : BoxMarginAt BoxTrial.VBox1568.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1568.whole_ok BoxTrial.VBox1568.node_checks (by decide +kernel)
theorem marginK_1568 : BoxMarginAt BoxTrial.VBox1568.target (floorOfK 4000 1568 BoxTrial.VBox1568.target) :=
  boxMarginAt_mono marginAt_1568 (by decide +kernel)
open private BoxTrial.VBox1600.whole_ok BoxTrial.VBox1600.node_checks BoxTrial.VBox1600.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1600
/-- archive line 1600: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1600 : BoxMarginAt BoxTrial.VBox1600.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1600.whole_ok BoxTrial.VBox1600.node_checks (by decide +kernel)
theorem marginK_1600 : BoxMarginAt BoxTrial.VBox1600.target (floorOfK 4000 1600 BoxTrial.VBox1600.target) :=
  boxMarginAt_mono marginAt_1600 (by decide +kernel)
open private BoxTrial.VBox1604.whole_ok BoxTrial.VBox1604.node_checks BoxTrial.VBox1604.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1604
/-- archive line 1604: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1604 : BoxMarginAt BoxTrial.VBox1604.target (9/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1604.whole_ok BoxTrial.VBox1604.node_checks (by decide +kernel)
theorem marginK_1604 : BoxMarginAt BoxTrial.VBox1604.target (floorOfK 4000 1604 BoxTrial.VBox1604.target) :=
  boxMarginAt_mono marginAt_1604 (by decide +kernel)
open private BoxTrial.VBox1605.whole_ok BoxTrial.VBox1605.node_checks BoxTrial.VBox1605.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1605
/-- archive line 1605: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1605 : BoxMarginAt BoxTrial.VBox1605.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1605.whole_ok BoxTrial.VBox1605.node_checks (by decide +kernel)
theorem marginK_1605 : BoxMarginAt BoxTrial.VBox1605.target (floorOfK 4000 1605 BoxTrial.VBox1605.target) :=
  boxMarginAt_mono marginAt_1605 (by decide +kernel)
open private BoxTrial.VBox1607.whole_ok BoxTrial.VBox1607.node_checks BoxTrial.VBox1607.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1607
/-- archive line 1607: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1607 : BoxMarginAt BoxTrial.VBox1607.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1607.whole_ok BoxTrial.VBox1607.node_checks (by decide +kernel)
theorem marginK_1607 : BoxMarginAt BoxTrial.VBox1607.target (floorOfK 4000 1607 BoxTrial.VBox1607.target) :=
  boxMarginAt_mono marginAt_1607 (by decide +kernel)
open private BoxTrial.VBox1608.whole_ok BoxTrial.VBox1608.node_checks BoxTrial.VBox1608.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1608
/-- archive line 1608: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1608 : BoxMarginAt BoxTrial.VBox1608.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1608.whole_ok BoxTrial.VBox1608.node_checks (by decide +kernel)
theorem marginK_1608 : BoxMarginAt BoxTrial.VBox1608.target (floorOfK 4000 1608 BoxTrial.VBox1608.target) :=
  boxMarginAt_mono marginAt_1608 (by decide +kernel)
open private BoxTrial.VBox1612.whole_ok BoxTrial.VBox1612.node_checks BoxTrial.VBox1612.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1612
/-- archive line 1612: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1612 : BoxMarginAt BoxTrial.VBox1612.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1612.whole_ok BoxTrial.VBox1612.node_checks (by decide +kernel)
theorem marginK_1612 : BoxMarginAt BoxTrial.VBox1612.target (floorOfK 4000 1612 BoxTrial.VBox1612.target) :=
  boxMarginAt_mono marginAt_1612 (by decide +kernel)
open private BoxTrial.VBox1613.whole_ok BoxTrial.VBox1613.node_checks BoxTrial.VBox1613.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1613
/-- archive line 1613: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1613 : BoxMarginAt BoxTrial.VBox1613.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1613.whole_ok BoxTrial.VBox1613.node_checks (by decide +kernel)
theorem marginK_1613 : BoxMarginAt BoxTrial.VBox1613.target (floorOfK 4000 1613 BoxTrial.VBox1613.target) :=
  boxMarginAt_mono marginAt_1613 (by decide +kernel)
open private BoxTrial.VBox1615.whole_ok BoxTrial.VBox1615.node_checks BoxTrial.VBox1615.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1615
/-- archive line 1615: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1615 : BoxMarginAt BoxTrial.VBox1615.target (9/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1615.whole_ok BoxTrial.VBox1615.node_checks (by decide +kernel)
theorem marginK_1615 : BoxMarginAt BoxTrial.VBox1615.target (floorOfK 4000 1615 BoxTrial.VBox1615.target) :=
  boxMarginAt_mono marginAt_1615 (by decide +kernel)
open private BoxTrial.VBox1616.whole_ok BoxTrial.VBox1616.node_checks BoxTrial.VBox1616.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1616
/-- archive line 1616: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1616 : BoxMarginAt BoxTrial.VBox1616.target (37/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1616.whole_ok BoxTrial.VBox1616.node_checks (by decide +kernel)
theorem marginK_1616 : BoxMarginAt BoxTrial.VBox1616.target (floorOfK 4000 1616 BoxTrial.VBox1616.target) :=
  boxMarginAt_mono marginAt_1616 (by decide +kernel)
open private BoxTrial.VBox1619.whole_ok BoxTrial.VBox1619.node_checks BoxTrial.VBox1619.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1619
/-- archive line 1619: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1619 : BoxMarginAt BoxTrial.VBox1619.target (19/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1619.whole_ok BoxTrial.VBox1619.node_checks (by decide +kernel)
theorem marginK_1619 : BoxMarginAt BoxTrial.VBox1619.target (floorOfK 4000 1619 BoxTrial.VBox1619.target) :=
  boxMarginAt_mono marginAt_1619 (by decide +kernel)
open private BoxTrial.VBox1620.whole_ok BoxTrial.VBox1620.node_checks BoxTrial.VBox1620.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1620
/-- archive line 1620: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1620 : BoxMarginAt BoxTrial.VBox1620.target (3/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1620.whole_ok BoxTrial.VBox1620.node_checks (by decide +kernel)
theorem marginK_1620 : BoxMarginAt BoxTrial.VBox1620.target (floorOfK 4000 1620 BoxTrial.VBox1620.target) :=
  boxMarginAt_mono marginAt_1620 (by decide +kernel)
open private BoxTrial.VBox1622.whole_ok BoxTrial.VBox1622.node_checks BoxTrial.VBox1622.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1622
/-- archive line 1622: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1622 : BoxMarginAt BoxTrial.VBox1622.target (11/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1622.whole_ok BoxTrial.VBox1622.node_checks (by decide +kernel)
theorem marginK_1622 : BoxMarginAt BoxTrial.VBox1622.target (floorOfK 4000 1622 BoxTrial.VBox1622.target) :=
  boxMarginAt_mono marginAt_1622 (by decide +kernel)
open private BoxTrial.VBox1623.whole_ok BoxTrial.VBox1623.node_checks BoxTrial.VBox1623.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1623
/-- archive line 1623: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1623 : BoxMarginAt BoxTrial.VBox1623.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1623.whole_ok BoxTrial.VBox1623.node_checks (by decide +kernel)
theorem marginK_1623 : BoxMarginAt BoxTrial.VBox1623.target (floorOfK 4000 1623 BoxTrial.VBox1623.target) :=
  boxMarginAt_mono marginAt_1623 (by decide +kernel)
open private BoxTrial.VBox1631.whole_ok BoxTrial.VBox1631.node_checks BoxTrial.VBox1631.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1631
/-- archive line 1631: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1631 : BoxMarginAt BoxTrial.VBox1631.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1631.whole_ok BoxTrial.VBox1631.node_checks (by decide +kernel)
theorem marginK_1631 : BoxMarginAt BoxTrial.VBox1631.target (floorOfK 4000 1631 BoxTrial.VBox1631.target) :=
  boxMarginAt_mono marginAt_1631 (by decide +kernel)
open private BoxTrial.VBox1632.whole_ok BoxTrial.VBox1632.node_checks BoxTrial.VBox1632.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1632
/-- archive line 1632: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1632 : BoxMarginAt BoxTrial.VBox1632.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1632.whole_ok BoxTrial.VBox1632.node_checks (by decide +kernel)
theorem marginK_1632 : BoxMarginAt BoxTrial.VBox1632.target (floorOfK 4000 1632 BoxTrial.VBox1632.target) :=
  boxMarginAt_mono marginAt_1632 (by decide +kernel)
open private BoxTrial.VBox1639.whole_ok BoxTrial.VBox1639.node_checks BoxTrial.VBox1639.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1639
/-- archive line 1639: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1639 : BoxMarginAt BoxTrial.VBox1639.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1639.whole_ok BoxTrial.VBox1639.node_checks (by decide +kernel)
theorem marginK_1639 : BoxMarginAt BoxTrial.VBox1639.target (floorOfK 4000 1639 BoxTrial.VBox1639.target) :=
  boxMarginAt_mono marginAt_1639 (by decide +kernel)
open private BoxTrial.VBox1640.whole_ok BoxTrial.VBox1640.node_checks BoxTrial.VBox1640.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1640
/-- archive line 1640: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1640 : BoxMarginAt BoxTrial.VBox1640.target (31/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1640.whole_ok BoxTrial.VBox1640.node_checks (by decide +kernel)
theorem marginK_1640 : BoxMarginAt BoxTrial.VBox1640.target (floorOfK 4000 1640 BoxTrial.VBox1640.target) :=
  boxMarginAt_mono marginAt_1640 (by decide +kernel)
open private BoxTrial.VBox1642.whole_ok BoxTrial.VBox1642.node_checks BoxTrial.VBox1642.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1642
/-- archive line 1642: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1642 : BoxMarginAt BoxTrial.VBox1642.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox1642.whole_ok BoxTrial.VBox1642.node_checks (by decide +kernel)
theorem marginK_1642 : BoxMarginAt BoxTrial.VBox1642.target (floorOfK 4000 1642 BoxTrial.VBox1642.target) :=
  boxMarginAt_mono marginAt_1642 (by decide +kernel)
open private BoxTrial.VBox1643.whole_ok BoxTrial.VBox1643.node_checks BoxTrial.VBox1643.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1643
/-- archive line 1643: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1643 : BoxMarginAt BoxTrial.VBox1643.target (93/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1643.whole_ok BoxTrial.VBox1643.node_checks (by decide +kernel)
theorem marginK_1643 : BoxMarginAt BoxTrial.VBox1643.target (floorOfK 4000 1643 BoxTrial.VBox1643.target) :=
  boxMarginAt_mono marginAt_1643 (by decide +kernel)
open private BoxTrial.VBox1646.whole_ok BoxTrial.VBox1646.node_checks BoxTrial.VBox1646.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1646
/-- archive line 1646: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1646 : BoxMarginAt BoxTrial.VBox1646.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1646.whole_ok BoxTrial.VBox1646.node_checks (by decide +kernel)
theorem marginK_1646 : BoxMarginAt BoxTrial.VBox1646.target (floorOfK 4000 1646 BoxTrial.VBox1646.target) :=
  boxMarginAt_mono marginAt_1646 (by decide +kernel)
end BoxTrial.VAt_c010
