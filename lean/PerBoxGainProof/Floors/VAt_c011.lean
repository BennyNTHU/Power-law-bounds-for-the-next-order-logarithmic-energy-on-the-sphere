import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1647
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1651
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1652
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1660
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1661
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1663
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1664
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1668
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1669
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1671
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1672
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1675
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1676
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1678
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1679
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1693
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1694
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1696
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1697
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1700
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1703
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1705
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1706
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1712
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1713
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1715
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1716
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1720
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1721
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1723
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1724
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1727
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1728
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1730
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1731
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1736
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1737
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1739
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1740
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1743
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1744
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1746
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1747
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1751
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1752
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1754
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1758
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1759
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1761
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1767
namespace BoxTrial.VAt_c011
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox1647.whole_ok BoxTrial.VBox1647.node_checks BoxTrial.VBox1647.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1647
/-- archive line 1647: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1647 : BoxMarginAt BoxTrial.VBox1647.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1647.whole_ok BoxTrial.VBox1647.node_checks (by decide +kernel)
theorem marginK_1647 : BoxMarginAt BoxTrial.VBox1647.target (floorOfK 4000 1647 BoxTrial.VBox1647.target) :=
  boxMarginAt_mono marginAt_1647 (by decide +kernel)
open private BoxTrial.VBox1651.whole_ok BoxTrial.VBox1651.node_checks BoxTrial.VBox1651.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1651
/-- archive line 1651: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1651 : BoxMarginAt BoxTrial.VBox1651.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1651.whole_ok BoxTrial.VBox1651.node_checks (by decide +kernel)
theorem marginK_1651 : BoxMarginAt BoxTrial.VBox1651.target (floorOfK 4000 1651 BoxTrial.VBox1651.target) :=
  boxMarginAt_mono marginAt_1651 (by decide +kernel)
open private BoxTrial.VBox1652.whole_ok BoxTrial.VBox1652.node_checks BoxTrial.VBox1652.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1652
/-- archive line 1652: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1652 : BoxMarginAt BoxTrial.VBox1652.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1652.whole_ok BoxTrial.VBox1652.node_checks (by decide +kernel)
theorem marginK_1652 : BoxMarginAt BoxTrial.VBox1652.target (floorOfK 4000 1652 BoxTrial.VBox1652.target) :=
  boxMarginAt_mono marginAt_1652 (by decide +kernel)
open private BoxTrial.VBox1660.whole_ok BoxTrial.VBox1660.node_checks BoxTrial.VBox1660.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1660
/-- archive line 1660: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1660 : BoxMarginAt BoxTrial.VBox1660.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1660.whole_ok BoxTrial.VBox1660.node_checks (by decide +kernel)
theorem marginK_1660 : BoxMarginAt BoxTrial.VBox1660.target (floorOfK 4000 1660 BoxTrial.VBox1660.target) :=
  boxMarginAt_mono marginAt_1660 (by decide +kernel)
open private BoxTrial.VBox1661.whole_ok BoxTrial.VBox1661.node_checks BoxTrial.VBox1661.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1661
/-- archive line 1661: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1661 : BoxMarginAt BoxTrial.VBox1661.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1661.whole_ok BoxTrial.VBox1661.node_checks (by decide +kernel)
theorem marginK_1661 : BoxMarginAt BoxTrial.VBox1661.target (floorOfK 4000 1661 BoxTrial.VBox1661.target) :=
  boxMarginAt_mono marginAt_1661 (by decide +kernel)
open private BoxTrial.VBox1663.whole_ok BoxTrial.VBox1663.node_checks BoxTrial.VBox1663.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1663
/-- archive line 1663: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1663 : BoxMarginAt BoxTrial.VBox1663.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1663.whole_ok BoxTrial.VBox1663.node_checks (by decide +kernel)
theorem marginK_1663 : BoxMarginAt BoxTrial.VBox1663.target (floorOfK 4000 1663 BoxTrial.VBox1663.target) :=
  boxMarginAt_mono marginAt_1663 (by decide +kernel)
open private BoxTrial.VBox1664.whole_ok BoxTrial.VBox1664.node_checks BoxTrial.VBox1664.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1664
/-- archive line 1664: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1664 : BoxMarginAt BoxTrial.VBox1664.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1664.whole_ok BoxTrial.VBox1664.node_checks (by decide +kernel)
theorem marginK_1664 : BoxMarginAt BoxTrial.VBox1664.target (floorOfK 4000 1664 BoxTrial.VBox1664.target) :=
  boxMarginAt_mono marginAt_1664 (by decide +kernel)
open private BoxTrial.VBox1668.whole_ok BoxTrial.VBox1668.node_checks BoxTrial.VBox1668.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1668
/-- archive line 1668: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1668 : BoxMarginAt BoxTrial.VBox1668.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1668.whole_ok BoxTrial.VBox1668.node_checks (by decide +kernel)
theorem marginK_1668 : BoxMarginAt BoxTrial.VBox1668.target (floorOfK 4000 1668 BoxTrial.VBox1668.target) :=
  boxMarginAt_mono marginAt_1668 (by decide +kernel)
open private BoxTrial.VBox1669.whole_ok BoxTrial.VBox1669.node_checks BoxTrial.VBox1669.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1669
/-- archive line 1669: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1669 : BoxMarginAt BoxTrial.VBox1669.target (9/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1669.whole_ok BoxTrial.VBox1669.node_checks (by decide +kernel)
theorem marginK_1669 : BoxMarginAt BoxTrial.VBox1669.target (floorOfK 4000 1669 BoxTrial.VBox1669.target) :=
  boxMarginAt_mono marginAt_1669 (by decide +kernel)
open private BoxTrial.VBox1671.whole_ok BoxTrial.VBox1671.node_checks BoxTrial.VBox1671.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1671
/-- archive line 1671: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1671 : BoxMarginAt BoxTrial.VBox1671.target (73/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1671.whole_ok BoxTrial.VBox1671.node_checks (by decide +kernel)
theorem marginK_1671 : BoxMarginAt BoxTrial.VBox1671.target (floorOfK 4000 1671 BoxTrial.VBox1671.target) :=
  boxMarginAt_mono marginAt_1671 (by decide +kernel)
open private BoxTrial.VBox1672.whole_ok BoxTrial.VBox1672.node_checks BoxTrial.VBox1672.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1672
/-- archive line 1672: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1672 : BoxMarginAt BoxTrial.VBox1672.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1672.whole_ok BoxTrial.VBox1672.node_checks (by decide +kernel)
theorem marginK_1672 : BoxMarginAt BoxTrial.VBox1672.target (floorOfK 4000 1672 BoxTrial.VBox1672.target) :=
  boxMarginAt_mono marginAt_1672 (by decide +kernel)
open private BoxTrial.VBox1675.whole_ok BoxTrial.VBox1675.node_checks BoxTrial.VBox1675.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1675
/-- archive line 1675: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1675 : BoxMarginAt BoxTrial.VBox1675.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1675.whole_ok BoxTrial.VBox1675.node_checks (by decide +kernel)
theorem marginK_1675 : BoxMarginAt BoxTrial.VBox1675.target (floorOfK 4000 1675 BoxTrial.VBox1675.target) :=
  boxMarginAt_mono marginAt_1675 (by decide +kernel)
open private BoxTrial.VBox1676.whole_ok BoxTrial.VBox1676.node_checks BoxTrial.VBox1676.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1676
/-- archive line 1676: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1676 : BoxMarginAt BoxTrial.VBox1676.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1676.whole_ok BoxTrial.VBox1676.node_checks (by decide +kernel)
theorem marginK_1676 : BoxMarginAt BoxTrial.VBox1676.target (floorOfK 4000 1676 BoxTrial.VBox1676.target) :=
  boxMarginAt_mono marginAt_1676 (by decide +kernel)
open private BoxTrial.VBox1678.whole_ok BoxTrial.VBox1678.node_checks BoxTrial.VBox1678.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1678
/-- archive line 1678: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1678 : BoxMarginAt BoxTrial.VBox1678.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1678.whole_ok BoxTrial.VBox1678.node_checks (by decide +kernel)
theorem marginK_1678 : BoxMarginAt BoxTrial.VBox1678.target (floorOfK 4000 1678 BoxTrial.VBox1678.target) :=
  boxMarginAt_mono marginAt_1678 (by decide +kernel)
open private BoxTrial.VBox1679.whole_ok BoxTrial.VBox1679.node_checks BoxTrial.VBox1679.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1679
/-- archive line 1679: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1679 : BoxMarginAt BoxTrial.VBox1679.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1679.whole_ok BoxTrial.VBox1679.node_checks (by decide +kernel)
theorem marginK_1679 : BoxMarginAt BoxTrial.VBox1679.target (floorOfK 4000 1679 BoxTrial.VBox1679.target) :=
  boxMarginAt_mono marginAt_1679 (by decide +kernel)
open private BoxTrial.VBox1693.whole_ok BoxTrial.VBox1693.node_checks BoxTrial.VBox1693.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1693
/-- archive line 1693: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1693 : BoxMarginAt BoxTrial.VBox1693.target (7/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1693.whole_ok BoxTrial.VBox1693.node_checks (by decide +kernel)
theorem marginK_1693 : BoxMarginAt BoxTrial.VBox1693.target (floorOfK 4000 1693 BoxTrial.VBox1693.target) :=
  boxMarginAt_mono marginAt_1693 (by decide +kernel)
open private BoxTrial.VBox1694.whole_ok BoxTrial.VBox1694.node_checks BoxTrial.VBox1694.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1694
/-- archive line 1694: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1694 : BoxMarginAt BoxTrial.VBox1694.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1694.whole_ok BoxTrial.VBox1694.node_checks (by decide +kernel)
theorem marginK_1694 : BoxMarginAt BoxTrial.VBox1694.target (floorOfK 4000 1694 BoxTrial.VBox1694.target) :=
  boxMarginAt_mono marginAt_1694 (by decide +kernel)
open private BoxTrial.VBox1696.whole_ok BoxTrial.VBox1696.node_checks BoxTrial.VBox1696.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1696
/-- archive line 1696: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1696 : BoxMarginAt BoxTrial.VBox1696.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1696.whole_ok BoxTrial.VBox1696.node_checks (by decide +kernel)
theorem marginK_1696 : BoxMarginAt BoxTrial.VBox1696.target (floorOfK 4000 1696 BoxTrial.VBox1696.target) :=
  boxMarginAt_mono marginAt_1696 (by decide +kernel)
open private BoxTrial.VBox1697.whole_ok BoxTrial.VBox1697.node_checks BoxTrial.VBox1697.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1697
/-- archive line 1697: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1697 : BoxMarginAt BoxTrial.VBox1697.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1697.whole_ok BoxTrial.VBox1697.node_checks (by decide +kernel)
theorem marginK_1697 : BoxMarginAt BoxTrial.VBox1697.target (floorOfK 4000 1697 BoxTrial.VBox1697.target) :=
  boxMarginAt_mono marginAt_1697 (by decide +kernel)
open private BoxTrial.VBox1700.whole_ok BoxTrial.VBox1700.node_checks BoxTrial.VBox1700.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1700
/-- archive line 1700: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1700 : BoxMarginAt BoxTrial.VBox1700.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1700.whole_ok BoxTrial.VBox1700.node_checks (by decide +kernel)
theorem marginK_1700 : BoxMarginAt BoxTrial.VBox1700.target (floorOfK 4000 1700 BoxTrial.VBox1700.target) :=
  boxMarginAt_mono marginAt_1700 (by decide +kernel)
open private BoxTrial.VBox1703.whole_ok BoxTrial.VBox1703.node_checks BoxTrial.VBox1703.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1703
/-- archive line 1703: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1703 : BoxMarginAt BoxTrial.VBox1703.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1703.whole_ok BoxTrial.VBox1703.node_checks (by decide +kernel)
theorem marginK_1703 : BoxMarginAt BoxTrial.VBox1703.target (floorOfK 4000 1703 BoxTrial.VBox1703.target) :=
  boxMarginAt_mono marginAt_1703 (by decide +kernel)
open private BoxTrial.VBox1705.whole_ok BoxTrial.VBox1705.node_checks BoxTrial.VBox1705.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1705
/-- archive line 1705: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1705 : BoxMarginAt BoxTrial.VBox1705.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1705.whole_ok BoxTrial.VBox1705.node_checks (by decide +kernel)
theorem marginK_1705 : BoxMarginAt BoxTrial.VBox1705.target (floorOfK 4000 1705 BoxTrial.VBox1705.target) :=
  boxMarginAt_mono marginAt_1705 (by decide +kernel)
open private BoxTrial.VBox1706.whole_ok BoxTrial.VBox1706.node_checks BoxTrial.VBox1706.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1706
/-- archive line 1706: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1706 : BoxMarginAt BoxTrial.VBox1706.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1706.whole_ok BoxTrial.VBox1706.node_checks (by decide +kernel)
theorem marginK_1706 : BoxMarginAt BoxTrial.VBox1706.target (floorOfK 4000 1706 BoxTrial.VBox1706.target) :=
  boxMarginAt_mono marginAt_1706 (by decide +kernel)
open private BoxTrial.VBox1712.whole_ok BoxTrial.VBox1712.node_checks BoxTrial.VBox1712.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1712
/-- archive line 1712: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1712 : BoxMarginAt BoxTrial.VBox1712.target (97/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1712.whole_ok BoxTrial.VBox1712.node_checks (by decide +kernel)
theorem marginK_1712 : BoxMarginAt BoxTrial.VBox1712.target (floorOfK 4000 1712 BoxTrial.VBox1712.target) :=
  boxMarginAt_mono marginAt_1712 (by decide +kernel)
open private BoxTrial.VBox1713.whole_ok BoxTrial.VBox1713.node_checks BoxTrial.VBox1713.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1713
/-- archive line 1713: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1713 : BoxMarginAt BoxTrial.VBox1713.target (37/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1713.whole_ok BoxTrial.VBox1713.node_checks (by decide +kernel)
theorem marginK_1713 : BoxMarginAt BoxTrial.VBox1713.target (floorOfK 4000 1713 BoxTrial.VBox1713.target) :=
  boxMarginAt_mono marginAt_1713 (by decide +kernel)
open private BoxTrial.VBox1715.whole_ok BoxTrial.VBox1715.node_checks BoxTrial.VBox1715.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1715
/-- archive line 1715: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1715 : BoxMarginAt BoxTrial.VBox1715.target (13/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1715.whole_ok BoxTrial.VBox1715.node_checks (by decide +kernel)
theorem marginK_1715 : BoxMarginAt BoxTrial.VBox1715.target (floorOfK 4000 1715 BoxTrial.VBox1715.target) :=
  boxMarginAt_mono marginAt_1715 (by decide +kernel)
open private BoxTrial.VBox1716.whole_ok BoxTrial.VBox1716.node_checks BoxTrial.VBox1716.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1716
/-- archive line 1716: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1716 : BoxMarginAt BoxTrial.VBox1716.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1716.whole_ok BoxTrial.VBox1716.node_checks (by decide +kernel)
theorem marginK_1716 : BoxMarginAt BoxTrial.VBox1716.target (floorOfK 4000 1716 BoxTrial.VBox1716.target) :=
  boxMarginAt_mono marginAt_1716 (by decide +kernel)
open private BoxTrial.VBox1720.whole_ok BoxTrial.VBox1720.node_checks BoxTrial.VBox1720.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1720
/-- archive line 1720: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1720 : BoxMarginAt BoxTrial.VBox1720.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1720.whole_ok BoxTrial.VBox1720.node_checks (by decide +kernel)
theorem marginK_1720 : BoxMarginAt BoxTrial.VBox1720.target (floorOfK 4000 1720 BoxTrial.VBox1720.target) :=
  boxMarginAt_mono marginAt_1720 (by decide +kernel)
open private BoxTrial.VBox1721.whole_ok BoxTrial.VBox1721.node_checks BoxTrial.VBox1721.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1721
/-- archive line 1721: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1721 : BoxMarginAt BoxTrial.VBox1721.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1721.whole_ok BoxTrial.VBox1721.node_checks (by decide +kernel)
theorem marginK_1721 : BoxMarginAt BoxTrial.VBox1721.target (floorOfK 4000 1721 BoxTrial.VBox1721.target) :=
  boxMarginAt_mono marginAt_1721 (by decide +kernel)
open private BoxTrial.VBox1723.whole_ok BoxTrial.VBox1723.node_checks BoxTrial.VBox1723.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1723
/-- archive line 1723: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1723 : BoxMarginAt BoxTrial.VBox1723.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1723.whole_ok BoxTrial.VBox1723.node_checks (by decide +kernel)
theorem marginK_1723 : BoxMarginAt BoxTrial.VBox1723.target (floorOfK 4000 1723 BoxTrial.VBox1723.target) :=
  boxMarginAt_mono marginAt_1723 (by decide +kernel)
open private BoxTrial.VBox1724.whole_ok BoxTrial.VBox1724.node_checks BoxTrial.VBox1724.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1724
/-- archive line 1724: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1724 : BoxMarginAt BoxTrial.VBox1724.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1724.whole_ok BoxTrial.VBox1724.node_checks (by decide +kernel)
theorem marginK_1724 : BoxMarginAt BoxTrial.VBox1724.target (floorOfK 4000 1724 BoxTrial.VBox1724.target) :=
  boxMarginAt_mono marginAt_1724 (by decide +kernel)
open private BoxTrial.VBox1727.whole_ok BoxTrial.VBox1727.node_checks BoxTrial.VBox1727.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1727
/-- archive line 1727: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1727 : BoxMarginAt BoxTrial.VBox1727.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1727.whole_ok BoxTrial.VBox1727.node_checks (by decide +kernel)
theorem marginK_1727 : BoxMarginAt BoxTrial.VBox1727.target (floorOfK 4000 1727 BoxTrial.VBox1727.target) :=
  boxMarginAt_mono marginAt_1727 (by decide +kernel)
open private BoxTrial.VBox1728.whole_ok BoxTrial.VBox1728.node_checks BoxTrial.VBox1728.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1728
/-- archive line 1728: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1728 : BoxMarginAt BoxTrial.VBox1728.target (99/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1728.whole_ok BoxTrial.VBox1728.node_checks (by decide +kernel)
theorem marginK_1728 : BoxMarginAt BoxTrial.VBox1728.target (floorOfK 4000 1728 BoxTrial.VBox1728.target) :=
  boxMarginAt_mono marginAt_1728 (by decide +kernel)
open private BoxTrial.VBox1730.whole_ok BoxTrial.VBox1730.node_checks BoxTrial.VBox1730.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1730
/-- archive line 1730: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1730 : BoxMarginAt BoxTrial.VBox1730.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1730.whole_ok BoxTrial.VBox1730.node_checks (by decide +kernel)
theorem marginK_1730 : BoxMarginAt BoxTrial.VBox1730.target (floorOfK 4000 1730 BoxTrial.VBox1730.target) :=
  boxMarginAt_mono marginAt_1730 (by decide +kernel)
open private BoxTrial.VBox1731.whole_ok BoxTrial.VBox1731.node_checks BoxTrial.VBox1731.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1731
/-- archive line 1731: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1731 : BoxMarginAt BoxTrial.VBox1731.target (89/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1731.whole_ok BoxTrial.VBox1731.node_checks (by decide +kernel)
theorem marginK_1731 : BoxMarginAt BoxTrial.VBox1731.target (floorOfK 4000 1731 BoxTrial.VBox1731.target) :=
  boxMarginAt_mono marginAt_1731 (by decide +kernel)
open private BoxTrial.VBox1736.whole_ok BoxTrial.VBox1736.node_checks BoxTrial.VBox1736.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1736
/-- archive line 1736: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1736 : BoxMarginAt BoxTrial.VBox1736.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1736.whole_ok BoxTrial.VBox1736.node_checks (by decide +kernel)
theorem marginK_1736 : BoxMarginAt BoxTrial.VBox1736.target (floorOfK 4000 1736 BoxTrial.VBox1736.target) :=
  boxMarginAt_mono marginAt_1736 (by decide +kernel)
open private BoxTrial.VBox1737.whole_ok BoxTrial.VBox1737.node_checks BoxTrial.VBox1737.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1737
/-- archive line 1737: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1737 : BoxMarginAt BoxTrial.VBox1737.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1737.whole_ok BoxTrial.VBox1737.node_checks (by decide +kernel)
theorem marginK_1737 : BoxMarginAt BoxTrial.VBox1737.target (floorOfK 4000 1737 BoxTrial.VBox1737.target) :=
  boxMarginAt_mono marginAt_1737 (by decide +kernel)
open private BoxTrial.VBox1739.whole_ok BoxTrial.VBox1739.node_checks BoxTrial.VBox1739.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1739
/-- archive line 1739: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1739 : BoxMarginAt BoxTrial.VBox1739.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1739.whole_ok BoxTrial.VBox1739.node_checks (by decide +kernel)
theorem marginK_1739 : BoxMarginAt BoxTrial.VBox1739.target (floorOfK 4000 1739 BoxTrial.VBox1739.target) :=
  boxMarginAt_mono marginAt_1739 (by decide +kernel)
open private BoxTrial.VBox1740.whole_ok BoxTrial.VBox1740.node_checks BoxTrial.VBox1740.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1740
/-- archive line 1740: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1740 : BoxMarginAt BoxTrial.VBox1740.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1740.whole_ok BoxTrial.VBox1740.node_checks (by decide +kernel)
theorem marginK_1740 : BoxMarginAt BoxTrial.VBox1740.target (floorOfK 4000 1740 BoxTrial.VBox1740.target) :=
  boxMarginAt_mono marginAt_1740 (by decide +kernel)
open private BoxTrial.VBox1743.whole_ok BoxTrial.VBox1743.node_checks BoxTrial.VBox1743.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1743
/-- archive line 1743: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1743 : BoxMarginAt BoxTrial.VBox1743.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1743.whole_ok BoxTrial.VBox1743.node_checks (by decide +kernel)
theorem marginK_1743 : BoxMarginAt BoxTrial.VBox1743.target (floorOfK 4000 1743 BoxTrial.VBox1743.target) :=
  boxMarginAt_mono marginAt_1743 (by decide +kernel)
open private BoxTrial.VBox1744.whole_ok BoxTrial.VBox1744.node_checks BoxTrial.VBox1744.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1744
/-- archive line 1744: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1744 : BoxMarginAt BoxTrial.VBox1744.target (47/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1744.whole_ok BoxTrial.VBox1744.node_checks (by decide +kernel)
theorem marginK_1744 : BoxMarginAt BoxTrial.VBox1744.target (floorOfK 4000 1744 BoxTrial.VBox1744.target) :=
  boxMarginAt_mono marginAt_1744 (by decide +kernel)
open private BoxTrial.VBox1746.whole_ok BoxTrial.VBox1746.node_checks BoxTrial.VBox1746.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1746
/-- archive line 1746: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1746 : BoxMarginAt BoxTrial.VBox1746.target (1/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1746.whole_ok BoxTrial.VBox1746.node_checks (by decide +kernel)
theorem marginK_1746 : BoxMarginAt BoxTrial.VBox1746.target (floorOfK 4000 1746 BoxTrial.VBox1746.target) :=
  boxMarginAt_mono marginAt_1746 (by decide +kernel)
open private BoxTrial.VBox1747.whole_ok BoxTrial.VBox1747.node_checks BoxTrial.VBox1747.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1747
/-- archive line 1747: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1747 : BoxMarginAt BoxTrial.VBox1747.target (6/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox1747.whole_ok BoxTrial.VBox1747.node_checks (by decide +kernel)
theorem marginK_1747 : BoxMarginAt BoxTrial.VBox1747.target (floorOfK 4000 1747 BoxTrial.VBox1747.target) :=
  boxMarginAt_mono marginAt_1747 (by decide +kernel)
open private BoxTrial.VBox1751.whole_ok BoxTrial.VBox1751.node_checks BoxTrial.VBox1751.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1751
/-- archive line 1751: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1751 : BoxMarginAt BoxTrial.VBox1751.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1751.whole_ok BoxTrial.VBox1751.node_checks (by decide +kernel)
theorem marginK_1751 : BoxMarginAt BoxTrial.VBox1751.target (floorOfK 4000 1751 BoxTrial.VBox1751.target) :=
  boxMarginAt_mono marginAt_1751 (by decide +kernel)
open private BoxTrial.VBox1752.whole_ok BoxTrial.VBox1752.node_checks BoxTrial.VBox1752.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1752
/-- archive line 1752: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1752 : BoxMarginAt BoxTrial.VBox1752.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1752.whole_ok BoxTrial.VBox1752.node_checks (by decide +kernel)
theorem marginK_1752 : BoxMarginAt BoxTrial.VBox1752.target (floorOfK 4000 1752 BoxTrial.VBox1752.target) :=
  boxMarginAt_mono marginAt_1752 (by decide +kernel)
open private BoxTrial.VBox1754.whole_ok BoxTrial.VBox1754.node_checks BoxTrial.VBox1754.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1754
/-- archive line 1754: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1754 : BoxMarginAt BoxTrial.VBox1754.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1754.whole_ok BoxTrial.VBox1754.node_checks (by decide +kernel)
theorem marginK_1754 : BoxMarginAt BoxTrial.VBox1754.target (floorOfK 4000 1754 BoxTrial.VBox1754.target) :=
  boxMarginAt_mono marginAt_1754 (by decide +kernel)
open private BoxTrial.VBox1758.whole_ok BoxTrial.VBox1758.node_checks BoxTrial.VBox1758.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1758
/-- archive line 1758: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1758 : BoxMarginAt BoxTrial.VBox1758.target (43/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1758.whole_ok BoxTrial.VBox1758.node_checks (by decide +kernel)
theorem marginK_1758 : BoxMarginAt BoxTrial.VBox1758.target (floorOfK 4000 1758 BoxTrial.VBox1758.target) :=
  boxMarginAt_mono marginAt_1758 (by decide +kernel)
open private BoxTrial.VBox1759.whole_ok BoxTrial.VBox1759.node_checks BoxTrial.VBox1759.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1759
/-- archive line 1759: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1759 : BoxMarginAt BoxTrial.VBox1759.target (97/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1759.whole_ok BoxTrial.VBox1759.node_checks (by decide +kernel)
theorem marginK_1759 : BoxMarginAt BoxTrial.VBox1759.target (floorOfK 4000 1759 BoxTrial.VBox1759.target) :=
  boxMarginAt_mono marginAt_1759 (by decide +kernel)
open private BoxTrial.VBox1761.whole_ok BoxTrial.VBox1761.node_checks BoxTrial.VBox1761.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1761
/-- archive line 1761: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1761 : BoxMarginAt BoxTrial.VBox1761.target (93/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1761.whole_ok BoxTrial.VBox1761.node_checks (by decide +kernel)
theorem marginK_1761 : BoxMarginAt BoxTrial.VBox1761.target (floorOfK 4000 1761 BoxTrial.VBox1761.target) :=
  boxMarginAt_mono marginAt_1761 (by decide +kernel)
open private BoxTrial.VBox1767.whole_ok BoxTrial.VBox1767.node_checks BoxTrial.VBox1767.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1767
/-- archive line 1767: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1767 : BoxMarginAt BoxTrial.VBox1767.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1767.whole_ok BoxTrial.VBox1767.node_checks (by decide +kernel)
theorem marginK_1767 : BoxMarginAt BoxTrial.VBox1767.target (floorOfK 4000 1767 BoxTrial.VBox1767.target) :=
  boxMarginAt_mono marginAt_1767 (by decide +kernel)
end BoxTrial.VAt_c011
