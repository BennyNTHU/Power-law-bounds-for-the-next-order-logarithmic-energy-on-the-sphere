import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Floors.TAt1634
import PerBoxGainProof.Floors.TAt1635
import PerBoxGainProof.Floors.TAt1649
import PerBoxGainProof.Enclosures.QMBoxes.TQ1601Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ1627Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ1657Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ1685Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ1686Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ1689Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ1701Q32
import PerBoxGainProof.Floors.TQAt1628Q32
import PerBoxGainProof.Floors.TQAt1682Q32
import PerBoxGainProof.Floors.TQAt1688Q32
import PerBoxGainProof.Floors.VAt_c010
import PerBoxGainProof.Floors.VAt_c011
namespace BoxTrial.GChunk10
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g1600 : GainClaim 40 BoxTrial.VBox1600.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1600 (by decide +kernel)
theorem g1601 : GainClaim 40 BoxTrial.TQ1601Q32.target := BoxTrial.TQ1601Q32.gain
theorem g1604 : GainClaim 40 BoxTrial.VBox1604.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1604 (by decide +kernel)
theorem g1605 : GainClaim 40 BoxTrial.VBox1605.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1605 (by decide +kernel)
theorem g1607 : GainClaim 40 BoxTrial.VBox1607.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1607 (by decide +kernel)
theorem g1608 : GainClaim 40 BoxTrial.VBox1608.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1608 (by decide +kernel)
theorem g1612 : GainClaim 40 BoxTrial.VBox1612.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1612 (by decide +kernel)
theorem g1613 : GainClaim 40 BoxTrial.VBox1613.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1613 (by decide +kernel)
theorem g1615 : GainClaim 40 BoxTrial.VBox1615.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1615 (by decide +kernel)
theorem g1616 : GainClaim 40 BoxTrial.VBox1616.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1616 (by decide +kernel)
theorem g1619 : GainClaim 40 BoxTrial.VBox1619.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1619 (by decide +kernel)
theorem g1620 : GainClaim 40 BoxTrial.VBox1620.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1620 (by decide +kernel)
theorem g1622 : GainClaim 40 BoxTrial.VBox1622.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1622 (by decide +kernel)
theorem g1623 : GainClaim 40 BoxTrial.VBox1623.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1623 (by decide +kernel)
theorem g1627 : GainClaim 40 BoxTrial.TQ1627Q32.target := BoxTrial.TQ1627Q32.gain
theorem g1628 : GainClaim 40 BoxTrial.TQ1628Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt1628Q32.marginAt (by decide +kernel)
theorem g1631 : GainClaim 40 BoxTrial.VBox1631.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1631 (by decide +kernel)
theorem g1632 : GainClaim 40 BoxTrial.VBox1632.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1632 (by decide +kernel)
theorem g1634 : GainClaim 40 BoxTrial.T1634.target := gainClaim_of_at (by norm_num) BoxTrial.TAt1634.marginAt (by decide +kernel)
theorem g1635 : GainClaim 40 BoxTrial.T1635.target := gainClaim_of_at (by norm_num) BoxTrial.TAt1635.marginAt (by decide +kernel)
theorem g1639 : GainClaim 40 BoxTrial.VBox1639.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1639 (by decide +kernel)
theorem g1640 : GainClaim 40 BoxTrial.VBox1640.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1640 (by decide +kernel)
theorem g1642 : GainClaim 40 BoxTrial.VBox1642.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1642 (by decide +kernel)
theorem g1643 : GainClaim 40 BoxTrial.VBox1643.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1643 (by decide +kernel)
theorem g1646 : GainClaim 40 BoxTrial.VBox1646.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c010.marginAt_1646 (by decide +kernel)
theorem g1647 : GainClaim 40 BoxTrial.VBox1647.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1647 (by decide +kernel)
theorem g1649 : GainClaim 40 BoxTrial.T1649.target := gainClaim_of_at (by norm_num) BoxTrial.TAt1649.marginAt (by decide +kernel)
theorem g1651 : GainClaim 40 BoxTrial.VBox1651.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1651 (by decide +kernel)
theorem g1652 : GainClaim 40 BoxTrial.VBox1652.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1652 (by decide +kernel)
theorem g1657 : GainClaim 40 BoxTrial.TQ1657Q32.target := BoxTrial.TQ1657Q32.gain
theorem g1660 : GainClaim 40 BoxTrial.VBox1660.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1660 (by decide +kernel)
theorem g1661 : GainClaim 40 BoxTrial.VBox1661.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1661 (by decide +kernel)
theorem g1663 : GainClaim 40 BoxTrial.VBox1663.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1663 (by decide +kernel)
theorem g1664 : GainClaim 40 BoxTrial.VBox1664.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1664 (by decide +kernel)
theorem g1668 : GainClaim 40 BoxTrial.VBox1668.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1668 (by decide +kernel)
theorem g1669 : GainClaim 40 BoxTrial.VBox1669.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1669 (by decide +kernel)
theorem g1671 : GainClaim 40 BoxTrial.VBox1671.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1671 (by decide +kernel)
theorem g1672 : GainClaim 40 BoxTrial.VBox1672.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1672 (by decide +kernel)
theorem g1675 : GainClaim 40 BoxTrial.VBox1675.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1675 (by decide +kernel)
theorem g1676 : GainClaim 40 BoxTrial.VBox1676.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1676 (by decide +kernel)
theorem g1678 : GainClaim 40 BoxTrial.VBox1678.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1678 (by decide +kernel)
theorem g1679 : GainClaim 40 BoxTrial.VBox1679.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1679 (by decide +kernel)
theorem g1682 : GainClaim 40 BoxTrial.TQ1682Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt1682Q32.marginAt (by decide +kernel)
theorem g1685 : GainClaim 40 BoxTrial.TQ1685Q32.target := BoxTrial.TQ1685Q32.gain
theorem g1686 : GainClaim 40 BoxTrial.TQ1686Q32.target := BoxTrial.TQ1686Q32.gain
theorem g1688 : GainClaim 40 BoxTrial.TQ1688Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt1688Q32.marginAt (by decide +kernel)
theorem g1689 : GainClaim 40 BoxTrial.TQ1689Q32.target := BoxTrial.TQ1689Q32.gain
theorem g1693 : GainClaim 40 BoxTrial.VBox1693.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1693 (by decide +kernel)
theorem g1694 : GainClaim 40 BoxTrial.VBox1694.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1694 (by decide +kernel)
theorem g1696 : GainClaim 40 BoxTrial.VBox1696.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1696 (by decide +kernel)
theorem g1697 : GainClaim 40 BoxTrial.VBox1697.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1697 (by decide +kernel)
theorem g1700 : GainClaim 40 BoxTrial.VBox1700.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1700 (by decide +kernel)
theorem g1701 : GainClaim 40 BoxTrial.TQ1701Q32.target := BoxTrial.TQ1701Q32.gain
theorem g1703 : GainClaim 40 BoxTrial.VBox1703.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1703 (by decide +kernel)
theorem g1705 : GainClaim 40 BoxTrial.VBox1705.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1705 (by decide +kernel)
theorem g1706 : GainClaim 40 BoxTrial.VBox1706.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1706 (by decide +kernel)
theorem g1712 : GainClaim 40 BoxTrial.VBox1712.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1712 (by decide +kernel)
theorem g1713 : GainClaim 40 BoxTrial.VBox1713.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1713 (by decide +kernel)
theorem g1715 : GainClaim 40 BoxTrial.VBox1715.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1715 (by decide +kernel)
theorem g1716 : GainClaim 40 BoxTrial.VBox1716.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c011.marginAt_1716 (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.VBox1600.target, BoxTrial.TQ1601Q32.target, BoxTrial.VBox1604.target, BoxTrial.VBox1605.target, BoxTrial.VBox1607.target, BoxTrial.VBox1608.target, BoxTrial.VBox1612.target, BoxTrial.VBox1613.target, BoxTrial.VBox1615.target, BoxTrial.VBox1616.target, BoxTrial.VBox1619.target, BoxTrial.VBox1620.target, BoxTrial.VBox1622.target, BoxTrial.VBox1623.target, BoxTrial.TQ1627Q32.target, BoxTrial.TQ1628Q32.target, BoxTrial.VBox1631.target, BoxTrial.VBox1632.target, BoxTrial.T1634.target, BoxTrial.T1635.target, BoxTrial.VBox1639.target, BoxTrial.VBox1640.target, BoxTrial.VBox1642.target, BoxTrial.VBox1643.target, BoxTrial.VBox1646.target, BoxTrial.VBox1647.target, BoxTrial.T1649.target, BoxTrial.VBox1651.target, BoxTrial.VBox1652.target, BoxTrial.TQ1657Q32.target, BoxTrial.VBox1660.target, BoxTrial.VBox1661.target, BoxTrial.VBox1663.target, BoxTrial.VBox1664.target, BoxTrial.VBox1668.target, BoxTrial.VBox1669.target, BoxTrial.VBox1671.target, BoxTrial.VBox1672.target, BoxTrial.VBox1675.target, BoxTrial.VBox1676.target, BoxTrial.VBox1678.target, BoxTrial.VBox1679.target, BoxTrial.TQ1682Q32.target, BoxTrial.TQ1685Q32.target, BoxTrial.TQ1686Q32.target, BoxTrial.TQ1688Q32.target, BoxTrial.TQ1689Q32.target, BoxTrial.VBox1693.target, BoxTrial.VBox1694.target, BoxTrial.VBox1696.target, BoxTrial.VBox1697.target, BoxTrial.VBox1700.target, BoxTrial.TQ1701Q32.target, BoxTrial.VBox1703.target, BoxTrial.VBox1705.target, BoxTrial.VBox1706.target, BoxTrial.VBox1712.target, BoxTrial.VBox1713.target, BoxTrial.VBox1715.target, BoxTrial.VBox1716.target]
def select (n : ℕ) : Option (Fin 60) := if n < 1660 then (if n < 1628 then (if n < 1613 then (if n < 1605 then (if n < 1601 then (if n = 1600 then some 0 else none) else (if n < 1604 then (if n = 1601 then some 1 else none) else (if n = 1604 then some 2 else none))) else (if n < 1608 then (if n < 1607 then (if n = 1605 then some 3 else none) else (if n = 1607 then some 4 else none)) else (if n < 1612 then (if n = 1608 then some 5 else none) else (if n = 1612 then some 6 else none)))) else (if n < 1620 then (if n < 1616 then (if n < 1615 then (if n = 1613 then some 7 else none) else (if n = 1615 then some 8 else none)) else (if n < 1619 then (if n = 1616 then some 9 else none) else (if n = 1619 then some 10 else none))) else (if n < 1623 then (if n < 1622 then (if n = 1620 then some 11 else none) else (if n = 1622 then some 12 else none)) else (if n < 1627 then (if n = 1623 then some 13 else none) else (if n = 1627 then some 14 else none))))) else (if n < 1642 then (if n < 1634 then (if n < 1631 then (if n = 1628 then some 15 else none) else (if n < 1632 then (if n = 1631 then some 16 else none) else (if n = 1632 then some 17 else none))) else (if n < 1639 then (if n < 1635 then (if n = 1634 then some 18 else none) else (if n = 1635 then some 19 else none)) else (if n < 1640 then (if n = 1639 then some 20 else none) else (if n = 1640 then some 21 else none)))) else (if n < 1649 then (if n < 1646 then (if n < 1643 then (if n = 1642 then some 22 else none) else (if n = 1643 then some 23 else none)) else (if n < 1647 then (if n = 1646 then some 24 else none) else (if n = 1647 then some 25 else none))) else (if n < 1652 then (if n < 1651 then (if n = 1649 then some 26 else none) else (if n = 1651 then some 27 else none)) else (if n < 1657 then (if n = 1652 then some 28 else none) else (if n = 1657 then some 29 else none)))))) else (if n < 1688 then (if n < 1672 then (if n < 1664 then (if n < 1661 then (if n = 1660 then some 30 else none) else (if n < 1663 then (if n = 1661 then some 31 else none) else (if n = 1663 then some 32 else none))) else (if n < 1669 then (if n < 1668 then (if n = 1664 then some 33 else none) else (if n = 1668 then some 34 else none)) else (if n < 1671 then (if n = 1669 then some 35 else none) else (if n = 1671 then some 36 else none)))) else (if n < 1679 then (if n < 1676 then (if n < 1675 then (if n = 1672 then some 37 else none) else (if n = 1675 then some 38 else none)) else (if n < 1678 then (if n = 1676 then some 39 else none) else (if n = 1678 then some 40 else none))) else (if n < 1685 then (if n < 1682 then (if n = 1679 then some 41 else none) else (if n = 1682 then some 42 else none)) else (if n < 1686 then (if n = 1685 then some 43 else none) else (if n = 1686 then some 44 else none))))) else (if n < 1701 then (if n < 1694 then (if n < 1689 then (if n = 1688 then some 45 else none) else (if n < 1693 then (if n = 1689 then some 46 else none) else (if n = 1693 then some 47 else none))) else (if n < 1697 then (if n < 1696 then (if n = 1694 then some 48 else none) else (if n = 1696 then some 49 else none)) else (if n < 1700 then (if n = 1697 then some 50 else none) else (if n = 1700 then some 51 else none)))) else (if n < 1712 then (if n < 1705 then (if n < 1703 then (if n = 1701 then some 52 else none) else (if n = 1703 then some 53 else none)) else (if n < 1706 then (if n = 1705 then some 54 else none) else (if n = 1706 then some 55 else none))) else (if n < 1715 then (if n < 1713 then (if n = 1712 then some 56 else none) else (if n = 1713 then some 57 else none)) else (if n < 1716 then (if n = 1715 then some 58 else none) else (if n = 1716 then some 59 else none))))))
def rows : List ℕ := [1600, 1601, 1604, 1605, 1607, 1608, 1612, 1613, 1615, 1616, 1619, 1620, 1622, 1623, 1627, 1628, 1631, 1632, 1634, 1635, 1639, 1640, 1642, 1643, 1646, 1647, 1649, 1651, 1652, 1657, 1660, 1661, 1663, 1664, 1668, 1669, 1671, 1672, 1675, 1676, 1678, 1679, 1682, 1685, 1686, 1688, 1689, 1693, 1694, 1696, 1697, 1700, 1701, 1703, 1705, 1706, 1712, 1713, 1715, 1716]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g1600
  · exact g1601
  · exact g1604
  · exact g1605
  · exact g1607
  · exact g1608
  · exact g1612
  · exact g1613
  · exact g1615
  · exact g1616
  · exact g1619
  · exact g1620
  · exact g1622
  · exact g1623
  · exact g1627
  · exact g1628
  · exact g1631
  · exact g1632
  · exact g1634
  · exact g1635
  · exact g1639
  · exact g1640
  · exact g1642
  · exact g1643
  · exact g1646
  · exact g1647
  · exact g1649
  · exact g1651
  · exact g1652
  · exact g1657
  · exact g1660
  · exact g1661
  · exact g1663
  · exact g1664
  · exact g1668
  · exact g1669
  · exact g1671
  · exact g1672
  · exact g1675
  · exact g1676
  · exact g1678
  · exact g1679
  · exact g1682
  · exact g1685
  · exact g1686
  · exact g1688
  · exact g1689
  · exact g1693
  · exact g1694
  · exact g1696
  · exact g1697
  · exact g1700
  · exact g1701
  · exact g1703
  · exact g1705
  · exact g1706
  · exact g1712
  · exact g1713
  · exact g1715
  · exact g1716
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk10
