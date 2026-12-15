import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1768
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1770
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1772
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1773
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1777
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1778
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1780
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1781
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1784
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1785
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1787
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1788
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1793
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1794
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1796
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1797
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1800
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1801
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1803
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1804
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1808
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1813
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1827
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1830
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1831
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1833
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1835
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1836
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1842
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1846
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1848
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1849
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1853
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1854
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1856
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1857
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1860
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1862
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1863
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1865
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1867
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1868
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1873
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1874
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1876
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1877
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1880
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1881
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1883
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1884
namespace BoxTrial.VAt_c012
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox1768.whole_ok BoxTrial.VBox1768.node_checks BoxTrial.VBox1768.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1768
/-- archive line 1768: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1768 : BoxMarginAt BoxTrial.VBox1768.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1768.whole_ok BoxTrial.VBox1768.node_checks (by decide +kernel)
theorem marginK_1768 : BoxMarginAt BoxTrial.VBox1768.target (floorOfK 4000 1768 BoxTrial.VBox1768.target) :=
  boxMarginAt_mono marginAt_1768 (by decide +kernel)
open private BoxTrial.VBox1770.whole_ok BoxTrial.VBox1770.node_checks BoxTrial.VBox1770.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1770
/-- archive line 1770: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1770 : BoxMarginAt BoxTrial.VBox1770.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1770.whole_ok BoxTrial.VBox1770.node_checks (by decide +kernel)
theorem marginK_1770 : BoxMarginAt BoxTrial.VBox1770.target (floorOfK 4000 1770 BoxTrial.VBox1770.target) :=
  boxMarginAt_mono marginAt_1770 (by decide +kernel)
open private BoxTrial.VBox1772.whole_ok BoxTrial.VBox1772.node_checks BoxTrial.VBox1772.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1772
/-- archive line 1772: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1772 : BoxMarginAt BoxTrial.VBox1772.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1772.whole_ok BoxTrial.VBox1772.node_checks (by decide +kernel)
theorem marginK_1772 : BoxMarginAt BoxTrial.VBox1772.target (floorOfK 4000 1772 BoxTrial.VBox1772.target) :=
  boxMarginAt_mono marginAt_1772 (by decide +kernel)
open private BoxTrial.VBox1773.whole_ok BoxTrial.VBox1773.node_checks BoxTrial.VBox1773.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1773
/-- archive line 1773: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1773 : BoxMarginAt BoxTrial.VBox1773.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1773.whole_ok BoxTrial.VBox1773.node_checks (by decide +kernel)
theorem marginK_1773 : BoxMarginAt BoxTrial.VBox1773.target (floorOfK 4000 1773 BoxTrial.VBox1773.target) :=
  boxMarginAt_mono marginAt_1773 (by decide +kernel)
open private BoxTrial.VBox1777.whole_ok BoxTrial.VBox1777.node_checks BoxTrial.VBox1777.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1777
/-- archive line 1777: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1777 : BoxMarginAt BoxTrial.VBox1777.target (31/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1777.whole_ok BoxTrial.VBox1777.node_checks (by decide +kernel)
theorem marginK_1777 : BoxMarginAt BoxTrial.VBox1777.target (floorOfK 4000 1777 BoxTrial.VBox1777.target) :=
  boxMarginAt_mono marginAt_1777 (by decide +kernel)
open private BoxTrial.VBox1778.whole_ok BoxTrial.VBox1778.node_checks BoxTrial.VBox1778.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1778
/-- archive line 1778: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1778 : BoxMarginAt BoxTrial.VBox1778.target (31/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1778.whole_ok BoxTrial.VBox1778.node_checks (by decide +kernel)
theorem marginK_1778 : BoxMarginAt BoxTrial.VBox1778.target (floorOfK 4000 1778 BoxTrial.VBox1778.target) :=
  boxMarginAt_mono marginAt_1778 (by decide +kernel)
open private BoxTrial.VBox1780.whole_ok BoxTrial.VBox1780.node_checks BoxTrial.VBox1780.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1780
/-- archive line 1780: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1780 : BoxMarginAt BoxTrial.VBox1780.target (17/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1780.whole_ok BoxTrial.VBox1780.node_checks (by decide +kernel)
theorem marginK_1780 : BoxMarginAt BoxTrial.VBox1780.target (floorOfK 4000 1780 BoxTrial.VBox1780.target) :=
  boxMarginAt_mono marginAt_1780 (by decide +kernel)
open private BoxTrial.VBox1781.whole_ok BoxTrial.VBox1781.node_checks BoxTrial.VBox1781.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1781
/-- archive line 1781: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1781 : BoxMarginAt BoxTrial.VBox1781.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1781.whole_ok BoxTrial.VBox1781.node_checks (by decide +kernel)
theorem marginK_1781 : BoxMarginAt BoxTrial.VBox1781.target (floorOfK 4000 1781 BoxTrial.VBox1781.target) :=
  boxMarginAt_mono marginAt_1781 (by decide +kernel)
open private BoxTrial.VBox1784.whole_ok BoxTrial.VBox1784.node_checks BoxTrial.VBox1784.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1784
/-- archive line 1784: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1784 : BoxMarginAt BoxTrial.VBox1784.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1784.whole_ok BoxTrial.VBox1784.node_checks (by decide +kernel)
theorem marginK_1784 : BoxMarginAt BoxTrial.VBox1784.target (floorOfK 4000 1784 BoxTrial.VBox1784.target) :=
  boxMarginAt_mono marginAt_1784 (by decide +kernel)
open private BoxTrial.VBox1785.whole_ok BoxTrial.VBox1785.node_checks BoxTrial.VBox1785.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1785
/-- archive line 1785: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1785 : BoxMarginAt BoxTrial.VBox1785.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1785.whole_ok BoxTrial.VBox1785.node_checks (by decide +kernel)
theorem marginK_1785 : BoxMarginAt BoxTrial.VBox1785.target (floorOfK 4000 1785 BoxTrial.VBox1785.target) :=
  boxMarginAt_mono marginAt_1785 (by decide +kernel)
open private BoxTrial.VBox1787.whole_ok BoxTrial.VBox1787.node_checks BoxTrial.VBox1787.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1787
/-- archive line 1787: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1787 : BoxMarginAt BoxTrial.VBox1787.target (3/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox1787.whole_ok BoxTrial.VBox1787.node_checks (by decide +kernel)
theorem marginK_1787 : BoxMarginAt BoxTrial.VBox1787.target (floorOfK 4000 1787 BoxTrial.VBox1787.target) :=
  boxMarginAt_mono marginAt_1787 (by decide +kernel)
open private BoxTrial.VBox1788.whole_ok BoxTrial.VBox1788.node_checks BoxTrial.VBox1788.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1788
/-- archive line 1788: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1788 : BoxMarginAt BoxTrial.VBox1788.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1788.whole_ok BoxTrial.VBox1788.node_checks (by decide +kernel)
theorem marginK_1788 : BoxMarginAt BoxTrial.VBox1788.target (floorOfK 4000 1788 BoxTrial.VBox1788.target) :=
  boxMarginAt_mono marginAt_1788 (by decide +kernel)
open private BoxTrial.VBox1793.whole_ok BoxTrial.VBox1793.node_checks BoxTrial.VBox1793.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1793
/-- archive line 1793: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1793 : BoxMarginAt BoxTrial.VBox1793.target (4/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox1793.whole_ok BoxTrial.VBox1793.node_checks (by decide +kernel)
theorem marginK_1793 : BoxMarginAt BoxTrial.VBox1793.target (floorOfK 4000 1793 BoxTrial.VBox1793.target) :=
  boxMarginAt_mono marginAt_1793 (by decide +kernel)
open private BoxTrial.VBox1794.whole_ok BoxTrial.VBox1794.node_checks BoxTrial.VBox1794.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1794
/-- archive line 1794: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1794 : BoxMarginAt BoxTrial.VBox1794.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1794.whole_ok BoxTrial.VBox1794.node_checks (by decide +kernel)
theorem marginK_1794 : BoxMarginAt BoxTrial.VBox1794.target (floorOfK 4000 1794 BoxTrial.VBox1794.target) :=
  boxMarginAt_mono marginAt_1794 (by decide +kernel)
open private BoxTrial.VBox1796.whole_ok BoxTrial.VBox1796.node_checks BoxTrial.VBox1796.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1796
/-- archive line 1796: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1796 : BoxMarginAt BoxTrial.VBox1796.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1796.whole_ok BoxTrial.VBox1796.node_checks (by decide +kernel)
theorem marginK_1796 : BoxMarginAt BoxTrial.VBox1796.target (floorOfK 4000 1796 BoxTrial.VBox1796.target) :=
  boxMarginAt_mono marginAt_1796 (by decide +kernel)
open private BoxTrial.VBox1797.whole_ok BoxTrial.VBox1797.node_checks BoxTrial.VBox1797.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1797
/-- archive line 1797: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1797 : BoxMarginAt BoxTrial.VBox1797.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1797.whole_ok BoxTrial.VBox1797.node_checks (by decide +kernel)
theorem marginK_1797 : BoxMarginAt BoxTrial.VBox1797.target (floorOfK 4000 1797 BoxTrial.VBox1797.target) :=
  boxMarginAt_mono marginAt_1797 (by decide +kernel)
open private BoxTrial.VBox1800.whole_ok BoxTrial.VBox1800.node_checks BoxTrial.VBox1800.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1800
/-- archive line 1800: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1800 : BoxMarginAt BoxTrial.VBox1800.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1800.whole_ok BoxTrial.VBox1800.node_checks (by decide +kernel)
theorem marginK_1800 : BoxMarginAt BoxTrial.VBox1800.target (floorOfK 4000 1800 BoxTrial.VBox1800.target) :=
  boxMarginAt_mono marginAt_1800 (by decide +kernel)
open private BoxTrial.VBox1801.whole_ok BoxTrial.VBox1801.node_checks BoxTrial.VBox1801.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1801
/-- archive line 1801: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1801 : BoxMarginAt BoxTrial.VBox1801.target (11/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1801.whole_ok BoxTrial.VBox1801.node_checks (by decide +kernel)
theorem marginK_1801 : BoxMarginAt BoxTrial.VBox1801.target (floorOfK 4000 1801 BoxTrial.VBox1801.target) :=
  boxMarginAt_mono marginAt_1801 (by decide +kernel)
open private BoxTrial.VBox1803.whole_ok BoxTrial.VBox1803.node_checks BoxTrial.VBox1803.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1803
/-- archive line 1803: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1803 : BoxMarginAt BoxTrial.VBox1803.target (43/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1803.whole_ok BoxTrial.VBox1803.node_checks (by decide +kernel)
theorem marginK_1803 : BoxMarginAt BoxTrial.VBox1803.target (floorOfK 4000 1803 BoxTrial.VBox1803.target) :=
  boxMarginAt_mono marginAt_1803 (by decide +kernel)
open private BoxTrial.VBox1804.whole_ok BoxTrial.VBox1804.node_checks BoxTrial.VBox1804.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1804
/-- archive line 1804: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1804 : BoxMarginAt BoxTrial.VBox1804.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1804.whole_ok BoxTrial.VBox1804.node_checks (by decide +kernel)
theorem marginK_1804 : BoxMarginAt BoxTrial.VBox1804.target (floorOfK 4000 1804 BoxTrial.VBox1804.target) :=
  boxMarginAt_mono marginAt_1804 (by decide +kernel)
open private BoxTrial.VBox1808.whole_ok BoxTrial.VBox1808.node_checks BoxTrial.VBox1808.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1808
/-- archive line 1808: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1808 : BoxMarginAt BoxTrial.VBox1808.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1808.whole_ok BoxTrial.VBox1808.node_checks (by decide +kernel)
theorem marginK_1808 : BoxMarginAt BoxTrial.VBox1808.target (floorOfK 4000 1808 BoxTrial.VBox1808.target) :=
  boxMarginAt_mono marginAt_1808 (by decide +kernel)
open private BoxTrial.VBox1813.whole_ok BoxTrial.VBox1813.node_checks BoxTrial.VBox1813.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1813
/-- archive line 1813: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1813 : BoxMarginAt BoxTrial.VBox1813.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1813.whole_ok BoxTrial.VBox1813.node_checks (by decide +kernel)
theorem marginK_1813 : BoxMarginAt BoxTrial.VBox1813.target (floorOfK 4000 1813 BoxTrial.VBox1813.target) :=
  boxMarginAt_mono marginAt_1813 (by decide +kernel)
open private BoxTrial.VBox1827.whole_ok BoxTrial.VBox1827.node_checks BoxTrial.VBox1827.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1827
/-- archive line 1827: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1827 : BoxMarginAt BoxTrial.VBox1827.target (87/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1827.whole_ok BoxTrial.VBox1827.node_checks (by decide +kernel)
theorem marginK_1827 : BoxMarginAt BoxTrial.VBox1827.target (floorOfK 4000 1827 BoxTrial.VBox1827.target) :=
  boxMarginAt_mono marginAt_1827 (by decide +kernel)
open private BoxTrial.VBox1830.whole_ok BoxTrial.VBox1830.node_checks BoxTrial.VBox1830.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1830
/-- archive line 1830: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1830 : BoxMarginAt BoxTrial.VBox1830.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1830.whole_ok BoxTrial.VBox1830.node_checks (by decide +kernel)
theorem marginK_1830 : BoxMarginAt BoxTrial.VBox1830.target (floorOfK 4000 1830 BoxTrial.VBox1830.target) :=
  boxMarginAt_mono marginAt_1830 (by decide +kernel)
open private BoxTrial.VBox1831.whole_ok BoxTrial.VBox1831.node_checks BoxTrial.VBox1831.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1831
/-- archive line 1831: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1831 : BoxMarginAt BoxTrial.VBox1831.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1831.whole_ok BoxTrial.VBox1831.node_checks (by decide +kernel)
theorem marginK_1831 : BoxMarginAt BoxTrial.VBox1831.target (floorOfK 4000 1831 BoxTrial.VBox1831.target) :=
  boxMarginAt_mono marginAt_1831 (by decide +kernel)
open private BoxTrial.VBox1833.whole_ok BoxTrial.VBox1833.node_checks BoxTrial.VBox1833.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1833
/-- archive line 1833: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1833 : BoxMarginAt BoxTrial.VBox1833.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1833.whole_ok BoxTrial.VBox1833.node_checks (by decide +kernel)
theorem marginK_1833 : BoxMarginAt BoxTrial.VBox1833.target (floorOfK 4000 1833 BoxTrial.VBox1833.target) :=
  boxMarginAt_mono marginAt_1833 (by decide +kernel)
open private BoxTrial.VBox1835.whole_ok BoxTrial.VBox1835.node_checks BoxTrial.VBox1835.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1835
/-- archive line 1835: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1835 : BoxMarginAt BoxTrial.VBox1835.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1835.whole_ok BoxTrial.VBox1835.node_checks (by decide +kernel)
theorem marginK_1835 : BoxMarginAt BoxTrial.VBox1835.target (floorOfK 4000 1835 BoxTrial.VBox1835.target) :=
  boxMarginAt_mono marginAt_1835 (by decide +kernel)
open private BoxTrial.VBox1836.whole_ok BoxTrial.VBox1836.node_checks BoxTrial.VBox1836.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1836
/-- archive line 1836: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1836 : BoxMarginAt BoxTrial.VBox1836.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox1836.whole_ok BoxTrial.VBox1836.node_checks (by decide +kernel)
theorem marginK_1836 : BoxMarginAt BoxTrial.VBox1836.target (floorOfK 4000 1836 BoxTrial.VBox1836.target) :=
  boxMarginAt_mono marginAt_1836 (by decide +kernel)
open private BoxTrial.VBox1842.whole_ok BoxTrial.VBox1842.node_checks BoxTrial.VBox1842.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1842
/-- archive line 1842: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1842 : BoxMarginAt BoxTrial.VBox1842.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1842.whole_ok BoxTrial.VBox1842.node_checks (by decide +kernel)
theorem marginK_1842 : BoxMarginAt BoxTrial.VBox1842.target (floorOfK 4000 1842 BoxTrial.VBox1842.target) :=
  boxMarginAt_mono marginAt_1842 (by decide +kernel)
open private BoxTrial.VBox1846.whole_ok BoxTrial.VBox1846.node_checks BoxTrial.VBox1846.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1846
/-- archive line 1846: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1846 : BoxMarginAt BoxTrial.VBox1846.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1846.whole_ok BoxTrial.VBox1846.node_checks (by decide +kernel)
theorem marginK_1846 : BoxMarginAt BoxTrial.VBox1846.target (floorOfK 4000 1846 BoxTrial.VBox1846.target) :=
  boxMarginAt_mono marginAt_1846 (by decide +kernel)
open private BoxTrial.VBox1848.whole_ok BoxTrial.VBox1848.node_checks BoxTrial.VBox1848.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1848
/-- archive line 1848: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1848 : BoxMarginAt BoxTrial.VBox1848.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1848.whole_ok BoxTrial.VBox1848.node_checks (by decide +kernel)
theorem marginK_1848 : BoxMarginAt BoxTrial.VBox1848.target (floorOfK 4000 1848 BoxTrial.VBox1848.target) :=
  boxMarginAt_mono marginAt_1848 (by decide +kernel)
open private BoxTrial.VBox1849.whole_ok BoxTrial.VBox1849.node_checks BoxTrial.VBox1849.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1849
/-- archive line 1849: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1849 : BoxMarginAt BoxTrial.VBox1849.target (87/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1849.whole_ok BoxTrial.VBox1849.node_checks (by decide +kernel)
theorem marginK_1849 : BoxMarginAt BoxTrial.VBox1849.target (floorOfK 4000 1849 BoxTrial.VBox1849.target) :=
  boxMarginAt_mono marginAt_1849 (by decide +kernel)
open private BoxTrial.VBox1853.whole_ok BoxTrial.VBox1853.node_checks BoxTrial.VBox1853.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1853
/-- archive line 1853: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1853 : BoxMarginAt BoxTrial.VBox1853.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1853.whole_ok BoxTrial.VBox1853.node_checks (by decide +kernel)
theorem marginK_1853 : BoxMarginAt BoxTrial.VBox1853.target (floorOfK 4000 1853 BoxTrial.VBox1853.target) :=
  boxMarginAt_mono marginAt_1853 (by decide +kernel)
open private BoxTrial.VBox1854.whole_ok BoxTrial.VBox1854.node_checks BoxTrial.VBox1854.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1854
/-- archive line 1854: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1854 : BoxMarginAt BoxTrial.VBox1854.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1854.whole_ok BoxTrial.VBox1854.node_checks (by decide +kernel)
theorem marginK_1854 : BoxMarginAt BoxTrial.VBox1854.target (floorOfK 4000 1854 BoxTrial.VBox1854.target) :=
  boxMarginAt_mono marginAt_1854 (by decide +kernel)
open private BoxTrial.VBox1856.whole_ok BoxTrial.VBox1856.node_checks BoxTrial.VBox1856.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1856
/-- archive line 1856: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1856 : BoxMarginAt BoxTrial.VBox1856.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1856.whole_ok BoxTrial.VBox1856.node_checks (by decide +kernel)
theorem marginK_1856 : BoxMarginAt BoxTrial.VBox1856.target (floorOfK 4000 1856 BoxTrial.VBox1856.target) :=
  boxMarginAt_mono marginAt_1856 (by decide +kernel)
open private BoxTrial.VBox1857.whole_ok BoxTrial.VBox1857.node_checks BoxTrial.VBox1857.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1857
/-- archive line 1857: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1857 : BoxMarginAt BoxTrial.VBox1857.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1857.whole_ok BoxTrial.VBox1857.node_checks (by decide +kernel)
theorem marginK_1857 : BoxMarginAt BoxTrial.VBox1857.target (floorOfK 4000 1857 BoxTrial.VBox1857.target) :=
  boxMarginAt_mono marginAt_1857 (by decide +kernel)
open private BoxTrial.VBox1860.whole_ok BoxTrial.VBox1860.node_checks BoxTrial.VBox1860.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1860
/-- archive line 1860: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1860 : BoxMarginAt BoxTrial.VBox1860.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1860.whole_ok BoxTrial.VBox1860.node_checks (by decide +kernel)
theorem marginK_1860 : BoxMarginAt BoxTrial.VBox1860.target (floorOfK 4000 1860 BoxTrial.VBox1860.target) :=
  boxMarginAt_mono marginAt_1860 (by decide +kernel)
open private BoxTrial.VBox1862.whole_ok BoxTrial.VBox1862.node_checks BoxTrial.VBox1862.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1862
/-- archive line 1862: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1862 : BoxMarginAt BoxTrial.VBox1862.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1862.whole_ok BoxTrial.VBox1862.node_checks (by decide +kernel)
theorem marginK_1862 : BoxMarginAt BoxTrial.VBox1862.target (floorOfK 4000 1862 BoxTrial.VBox1862.target) :=
  boxMarginAt_mono marginAt_1862 (by decide +kernel)
open private BoxTrial.VBox1863.whole_ok BoxTrial.VBox1863.node_checks BoxTrial.VBox1863.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1863
/-- archive line 1863: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1863 : BoxMarginAt BoxTrial.VBox1863.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1863.whole_ok BoxTrial.VBox1863.node_checks (by decide +kernel)
theorem marginK_1863 : BoxMarginAt BoxTrial.VBox1863.target (floorOfK 4000 1863 BoxTrial.VBox1863.target) :=
  boxMarginAt_mono marginAt_1863 (by decide +kernel)
open private BoxTrial.VBox1865.whole_ok BoxTrial.VBox1865.node_checks BoxTrial.VBox1865.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1865
/-- archive line 1865: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1865 : BoxMarginAt BoxTrial.VBox1865.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1865.whole_ok BoxTrial.VBox1865.node_checks (by decide +kernel)
theorem marginK_1865 : BoxMarginAt BoxTrial.VBox1865.target (floorOfK 4000 1865 BoxTrial.VBox1865.target) :=
  boxMarginAt_mono marginAt_1865 (by decide +kernel)
open private BoxTrial.VBox1867.whole_ok BoxTrial.VBox1867.node_checks BoxTrial.VBox1867.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1867
/-- archive line 1867: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1867 : BoxMarginAt BoxTrial.VBox1867.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1867.whole_ok BoxTrial.VBox1867.node_checks (by decide +kernel)
theorem marginK_1867 : BoxMarginAt BoxTrial.VBox1867.target (floorOfK 4000 1867 BoxTrial.VBox1867.target) :=
  boxMarginAt_mono marginAt_1867 (by decide +kernel)
open private BoxTrial.VBox1868.whole_ok BoxTrial.VBox1868.node_checks BoxTrial.VBox1868.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1868
/-- archive line 1868: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1868 : BoxMarginAt BoxTrial.VBox1868.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1868.whole_ok BoxTrial.VBox1868.node_checks (by decide +kernel)
theorem marginK_1868 : BoxMarginAt BoxTrial.VBox1868.target (floorOfK 4000 1868 BoxTrial.VBox1868.target) :=
  boxMarginAt_mono marginAt_1868 (by decide +kernel)
open private BoxTrial.VBox1873.whole_ok BoxTrial.VBox1873.node_checks BoxTrial.VBox1873.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1873
/-- archive line 1873: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1873 : BoxMarginAt BoxTrial.VBox1873.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1873.whole_ok BoxTrial.VBox1873.node_checks (by decide +kernel)
theorem marginK_1873 : BoxMarginAt BoxTrial.VBox1873.target (floorOfK 4000 1873 BoxTrial.VBox1873.target) :=
  boxMarginAt_mono marginAt_1873 (by decide +kernel)
open private BoxTrial.VBox1874.whole_ok BoxTrial.VBox1874.node_checks BoxTrial.VBox1874.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1874
/-- archive line 1874: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1874 : BoxMarginAt BoxTrial.VBox1874.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1874.whole_ok BoxTrial.VBox1874.node_checks (by decide +kernel)
theorem marginK_1874 : BoxMarginAt BoxTrial.VBox1874.target (floorOfK 4000 1874 BoxTrial.VBox1874.target) :=
  boxMarginAt_mono marginAt_1874 (by decide +kernel)
open private BoxTrial.VBox1876.whole_ok BoxTrial.VBox1876.node_checks BoxTrial.VBox1876.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1876
/-- archive line 1876: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1876 : BoxMarginAt BoxTrial.VBox1876.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1876.whole_ok BoxTrial.VBox1876.node_checks (by decide +kernel)
theorem marginK_1876 : BoxMarginAt BoxTrial.VBox1876.target (floorOfK 4000 1876 BoxTrial.VBox1876.target) :=
  boxMarginAt_mono marginAt_1876 (by decide +kernel)
open private BoxTrial.VBox1877.whole_ok BoxTrial.VBox1877.node_checks BoxTrial.VBox1877.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1877
/-- archive line 1877: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1877 : BoxMarginAt BoxTrial.VBox1877.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1877.whole_ok BoxTrial.VBox1877.node_checks (by decide +kernel)
theorem marginK_1877 : BoxMarginAt BoxTrial.VBox1877.target (floorOfK 4000 1877 BoxTrial.VBox1877.target) :=
  boxMarginAt_mono marginAt_1877 (by decide +kernel)
open private BoxTrial.VBox1880.whole_ok BoxTrial.VBox1880.node_checks BoxTrial.VBox1880.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1880
/-- archive line 1880: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1880 : BoxMarginAt BoxTrial.VBox1880.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox1880.whole_ok BoxTrial.VBox1880.node_checks (by decide +kernel)
theorem marginK_1880 : BoxMarginAt BoxTrial.VBox1880.target (floorOfK 4000 1880 BoxTrial.VBox1880.target) :=
  boxMarginAt_mono marginAt_1880 (by decide +kernel)
open private BoxTrial.VBox1881.whole_ok BoxTrial.VBox1881.node_checks BoxTrial.VBox1881.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1881
/-- archive line 1881: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1881 : BoxMarginAt BoxTrial.VBox1881.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox1881.whole_ok BoxTrial.VBox1881.node_checks (by decide +kernel)
theorem marginK_1881 : BoxMarginAt BoxTrial.VBox1881.target (floorOfK 4000 1881 BoxTrial.VBox1881.target) :=
  boxMarginAt_mono marginAt_1881 (by decide +kernel)
open private BoxTrial.VBox1883.whole_ok BoxTrial.VBox1883.node_checks BoxTrial.VBox1883.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1883
/-- archive line 1883: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1883 : BoxMarginAt BoxTrial.VBox1883.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1883.whole_ok BoxTrial.VBox1883.node_checks (by decide +kernel)
theorem marginK_1883 : BoxMarginAt BoxTrial.VBox1883.target (floorOfK 4000 1883 BoxTrial.VBox1883.target) :=
  boxMarginAt_mono marginAt_1883 (by decide +kernel)
open private BoxTrial.VBox1884.whole_ok BoxTrial.VBox1884.node_checks BoxTrial.VBox1884.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1884
/-- archive line 1884: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1884 : BoxMarginAt BoxTrial.VBox1884.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1884.whole_ok BoxTrial.VBox1884.node_checks (by decide +kernel)
theorem marginK_1884 : BoxMarginAt BoxTrial.VBox1884.target (floorOfK 4000 1884 BoxTrial.VBox1884.target) :=
  boxMarginAt_mono marginAt_1884 (by decide +kernel)
end BoxTrial.VAt_c012
