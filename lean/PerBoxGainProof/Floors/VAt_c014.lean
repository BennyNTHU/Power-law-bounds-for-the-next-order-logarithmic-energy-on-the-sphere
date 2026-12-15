import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1993
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1996
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1997
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1999
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2005
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2006
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2008
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2009
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2012
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2013
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2015
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2020
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2028
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2030
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2031
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2033
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2035
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2036
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2040
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2041
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2043
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2047
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2048
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2050
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2056
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2057
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2059
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2063
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2064
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2066
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2077
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2079
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2080
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2083
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2084
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2086
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2087
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2091
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2092
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2094
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2095
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2098
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2099
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2101
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2102
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2107
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2108
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2110
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2111
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2114
namespace BoxTrial.VAt_c014
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox1993.whole_ok BoxTrial.VBox1993.node_checks BoxTrial.VBox1993.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1993
/-- archive line 1993: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1993 : BoxMarginAt BoxTrial.VBox1993.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1993.whole_ok BoxTrial.VBox1993.node_checks (by decide +kernel)
theorem marginK_1993 : BoxMarginAt BoxTrial.VBox1993.target (floorOfK 4000 1993 BoxTrial.VBox1993.target) :=
  boxMarginAt_mono marginAt_1993 (by decide +kernel)
open private BoxTrial.VBox1996.whole_ok BoxTrial.VBox1996.node_checks BoxTrial.VBox1996.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1996
/-- archive line 1996: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1996 : BoxMarginAt BoxTrial.VBox1996.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1996.whole_ok BoxTrial.VBox1996.node_checks (by decide +kernel)
theorem marginK_1996 : BoxMarginAt BoxTrial.VBox1996.target (floorOfK 4000 1996 BoxTrial.VBox1996.target) :=
  boxMarginAt_mono marginAt_1996 (by decide +kernel)
open private BoxTrial.VBox1997.whole_ok BoxTrial.VBox1997.node_checks BoxTrial.VBox1997.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1997
/-- archive line 1997: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1997 : BoxMarginAt BoxTrial.VBox1997.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1997.whole_ok BoxTrial.VBox1997.node_checks (by decide +kernel)
theorem marginK_1997 : BoxMarginAt BoxTrial.VBox1997.target (floorOfK 4000 1997 BoxTrial.VBox1997.target) :=
  boxMarginAt_mono marginAt_1997 (by decide +kernel)
open private BoxTrial.VBox1999.whole_ok BoxTrial.VBox1999.node_checks BoxTrial.VBox1999.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1999
/-- archive line 1999: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1999 : BoxMarginAt BoxTrial.VBox1999.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1999.whole_ok BoxTrial.VBox1999.node_checks (by decide +kernel)
theorem marginK_1999 : BoxMarginAt BoxTrial.VBox1999.target (floorOfK 4000 1999 BoxTrial.VBox1999.target) :=
  boxMarginAt_mono marginAt_1999 (by decide +kernel)
open private BoxTrial.VBox2005.whole_ok BoxTrial.VBox2005.node_checks BoxTrial.VBox2005.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2005
/-- archive line 2005: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2005 : BoxMarginAt BoxTrial.VBox2005.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2005.whole_ok BoxTrial.VBox2005.node_checks (by decide +kernel)
theorem marginK_2005 : BoxMarginAt BoxTrial.VBox2005.target (floorOfK 4000 2005 BoxTrial.VBox2005.target) :=
  boxMarginAt_mono marginAt_2005 (by decide +kernel)
open private BoxTrial.VBox2006.whole_ok BoxTrial.VBox2006.node_checks BoxTrial.VBox2006.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2006
/-- archive line 2006: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2006 : BoxMarginAt BoxTrial.VBox2006.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2006.whole_ok BoxTrial.VBox2006.node_checks (by decide +kernel)
theorem marginK_2006 : BoxMarginAt BoxTrial.VBox2006.target (floorOfK 4000 2006 BoxTrial.VBox2006.target) :=
  boxMarginAt_mono marginAt_2006 (by decide +kernel)
open private BoxTrial.VBox2008.whole_ok BoxTrial.VBox2008.node_checks BoxTrial.VBox2008.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2008
/-- archive line 2008: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2008 : BoxMarginAt BoxTrial.VBox2008.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2008.whole_ok BoxTrial.VBox2008.node_checks (by decide +kernel)
theorem marginK_2008 : BoxMarginAt BoxTrial.VBox2008.target (floorOfK 4000 2008 BoxTrial.VBox2008.target) :=
  boxMarginAt_mono marginAt_2008 (by decide +kernel)
open private BoxTrial.VBox2009.whole_ok BoxTrial.VBox2009.node_checks BoxTrial.VBox2009.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2009
/-- archive line 2009: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2009 : BoxMarginAt BoxTrial.VBox2009.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2009.whole_ok BoxTrial.VBox2009.node_checks (by decide +kernel)
theorem marginK_2009 : BoxMarginAt BoxTrial.VBox2009.target (floorOfK 4000 2009 BoxTrial.VBox2009.target) :=
  boxMarginAt_mono marginAt_2009 (by decide +kernel)
open private BoxTrial.VBox2012.whole_ok BoxTrial.VBox2012.node_checks BoxTrial.VBox2012.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2012
/-- archive line 2012: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2012 : BoxMarginAt BoxTrial.VBox2012.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox2012.whole_ok BoxTrial.VBox2012.node_checks (by decide +kernel)
theorem marginK_2012 : BoxMarginAt BoxTrial.VBox2012.target (floorOfK 4000 2012 BoxTrial.VBox2012.target) :=
  boxMarginAt_mono marginAt_2012 (by decide +kernel)
open private BoxTrial.VBox2013.whole_ok BoxTrial.VBox2013.node_checks BoxTrial.VBox2013.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2013
/-- archive line 2013: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2013 : BoxMarginAt BoxTrial.VBox2013.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2013.whole_ok BoxTrial.VBox2013.node_checks (by decide +kernel)
theorem marginK_2013 : BoxMarginAt BoxTrial.VBox2013.target (floorOfK 4000 2013 BoxTrial.VBox2013.target) :=
  boxMarginAt_mono marginAt_2013 (by decide +kernel)
open private BoxTrial.VBox2015.whole_ok BoxTrial.VBox2015.node_checks BoxTrial.VBox2015.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2015
/-- archive line 2015: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2015 : BoxMarginAt BoxTrial.VBox2015.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2015.whole_ok BoxTrial.VBox2015.node_checks (by decide +kernel)
theorem marginK_2015 : BoxMarginAt BoxTrial.VBox2015.target (floorOfK 4000 2015 BoxTrial.VBox2015.target) :=
  boxMarginAt_mono marginAt_2015 (by decide +kernel)
open private BoxTrial.VBox2020.whole_ok BoxTrial.VBox2020.node_checks BoxTrial.VBox2020.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2020
/-- archive line 2020: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2020 : BoxMarginAt BoxTrial.VBox2020.target (3/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox2020.whole_ok BoxTrial.VBox2020.node_checks (by decide +kernel)
theorem marginK_2020 : BoxMarginAt BoxTrial.VBox2020.target (floorOfK 4000 2020 BoxTrial.VBox2020.target) :=
  boxMarginAt_mono marginAt_2020 (by decide +kernel)
open private BoxTrial.VBox2028.whole_ok BoxTrial.VBox2028.node_checks BoxTrial.VBox2028.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2028
/-- archive line 2028: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2028 : BoxMarginAt BoxTrial.VBox2028.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2028.whole_ok BoxTrial.VBox2028.node_checks (by decide +kernel)
theorem marginK_2028 : BoxMarginAt BoxTrial.VBox2028.target (floorOfK 4000 2028 BoxTrial.VBox2028.target) :=
  boxMarginAt_mono marginAt_2028 (by decide +kernel)
open private BoxTrial.VBox2030.whole_ok BoxTrial.VBox2030.node_checks BoxTrial.VBox2030.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2030
/-- archive line 2030: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2030 : BoxMarginAt BoxTrial.VBox2030.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2030.whole_ok BoxTrial.VBox2030.node_checks (by decide +kernel)
theorem marginK_2030 : BoxMarginAt BoxTrial.VBox2030.target (floorOfK 4000 2030 BoxTrial.VBox2030.target) :=
  boxMarginAt_mono marginAt_2030 (by decide +kernel)
open private BoxTrial.VBox2031.whole_ok BoxTrial.VBox2031.node_checks BoxTrial.VBox2031.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2031
/-- archive line 2031: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2031 : BoxMarginAt BoxTrial.VBox2031.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2031.whole_ok BoxTrial.VBox2031.node_checks (by decide +kernel)
theorem marginK_2031 : BoxMarginAt BoxTrial.VBox2031.target (floorOfK 4000 2031 BoxTrial.VBox2031.target) :=
  boxMarginAt_mono marginAt_2031 (by decide +kernel)
open private BoxTrial.VBox2033.whole_ok BoxTrial.VBox2033.node_checks BoxTrial.VBox2033.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2033
/-- archive line 2033: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2033 : BoxMarginAt BoxTrial.VBox2033.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2033.whole_ok BoxTrial.VBox2033.node_checks (by decide +kernel)
theorem marginK_2033 : BoxMarginAt BoxTrial.VBox2033.target (floorOfK 4000 2033 BoxTrial.VBox2033.target) :=
  boxMarginAt_mono marginAt_2033 (by decide +kernel)
open private BoxTrial.VBox2035.whole_ok BoxTrial.VBox2035.node_checks BoxTrial.VBox2035.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2035
/-- archive line 2035: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2035 : BoxMarginAt BoxTrial.VBox2035.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2035.whole_ok BoxTrial.VBox2035.node_checks (by decide +kernel)
theorem marginK_2035 : BoxMarginAt BoxTrial.VBox2035.target (floorOfK 4000 2035 BoxTrial.VBox2035.target) :=
  boxMarginAt_mono marginAt_2035 (by decide +kernel)
open private BoxTrial.VBox2036.whole_ok BoxTrial.VBox2036.node_checks BoxTrial.VBox2036.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2036
/-- archive line 2036: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2036 : BoxMarginAt BoxTrial.VBox2036.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2036.whole_ok BoxTrial.VBox2036.node_checks (by decide +kernel)
theorem marginK_2036 : BoxMarginAt BoxTrial.VBox2036.target (floorOfK 4000 2036 BoxTrial.VBox2036.target) :=
  boxMarginAt_mono marginAt_2036 (by decide +kernel)
open private BoxTrial.VBox2040.whole_ok BoxTrial.VBox2040.node_checks BoxTrial.VBox2040.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2040
/-- archive line 2040: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2040 : BoxMarginAt BoxTrial.VBox2040.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2040.whole_ok BoxTrial.VBox2040.node_checks (by decide +kernel)
theorem marginK_2040 : BoxMarginAt BoxTrial.VBox2040.target (floorOfK 4000 2040 BoxTrial.VBox2040.target) :=
  boxMarginAt_mono marginAt_2040 (by decide +kernel)
open private BoxTrial.VBox2041.whole_ok BoxTrial.VBox2041.node_checks BoxTrial.VBox2041.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2041
/-- archive line 2041: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2041 : BoxMarginAt BoxTrial.VBox2041.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2041.whole_ok BoxTrial.VBox2041.node_checks (by decide +kernel)
theorem marginK_2041 : BoxMarginAt BoxTrial.VBox2041.target (floorOfK 4000 2041 BoxTrial.VBox2041.target) :=
  boxMarginAt_mono marginAt_2041 (by decide +kernel)
open private BoxTrial.VBox2043.whole_ok BoxTrial.VBox2043.node_checks BoxTrial.VBox2043.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2043
/-- archive line 2043: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2043 : BoxMarginAt BoxTrial.VBox2043.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2043.whole_ok BoxTrial.VBox2043.node_checks (by decide +kernel)
theorem marginK_2043 : BoxMarginAt BoxTrial.VBox2043.target (floorOfK 4000 2043 BoxTrial.VBox2043.target) :=
  boxMarginAt_mono marginAt_2043 (by decide +kernel)
open private BoxTrial.VBox2047.whole_ok BoxTrial.VBox2047.node_checks BoxTrial.VBox2047.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2047
/-- archive line 2047: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2047 : BoxMarginAt BoxTrial.VBox2047.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2047.whole_ok BoxTrial.VBox2047.node_checks (by decide +kernel)
theorem marginK_2047 : BoxMarginAt BoxTrial.VBox2047.target (floorOfK 4000 2047 BoxTrial.VBox2047.target) :=
  boxMarginAt_mono marginAt_2047 (by decide +kernel)
open private BoxTrial.VBox2048.whole_ok BoxTrial.VBox2048.node_checks BoxTrial.VBox2048.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2048
/-- archive line 2048: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2048 : BoxMarginAt BoxTrial.VBox2048.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2048.whole_ok BoxTrial.VBox2048.node_checks (by decide +kernel)
theorem marginK_2048 : BoxMarginAt BoxTrial.VBox2048.target (floorOfK 4000 2048 BoxTrial.VBox2048.target) :=
  boxMarginAt_mono marginAt_2048 (by decide +kernel)
open private BoxTrial.VBox2050.whole_ok BoxTrial.VBox2050.node_checks BoxTrial.VBox2050.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2050
/-- archive line 2050: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2050 : BoxMarginAt BoxTrial.VBox2050.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2050.whole_ok BoxTrial.VBox2050.node_checks (by decide +kernel)
theorem marginK_2050 : BoxMarginAt BoxTrial.VBox2050.target (floorOfK 4000 2050 BoxTrial.VBox2050.target) :=
  boxMarginAt_mono marginAt_2050 (by decide +kernel)
open private BoxTrial.VBox2056.whole_ok BoxTrial.VBox2056.node_checks BoxTrial.VBox2056.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2056
/-- archive line 2056: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2056 : BoxMarginAt BoxTrial.VBox2056.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2056.whole_ok BoxTrial.VBox2056.node_checks (by decide +kernel)
theorem marginK_2056 : BoxMarginAt BoxTrial.VBox2056.target (floorOfK 4000 2056 BoxTrial.VBox2056.target) :=
  boxMarginAt_mono marginAt_2056 (by decide +kernel)
open private BoxTrial.VBox2057.whole_ok BoxTrial.VBox2057.node_checks BoxTrial.VBox2057.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2057
/-- archive line 2057: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2057 : BoxMarginAt BoxTrial.VBox2057.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2057.whole_ok BoxTrial.VBox2057.node_checks (by decide +kernel)
theorem marginK_2057 : BoxMarginAt BoxTrial.VBox2057.target (floorOfK 4000 2057 BoxTrial.VBox2057.target) :=
  boxMarginAt_mono marginAt_2057 (by decide +kernel)
open private BoxTrial.VBox2059.whole_ok BoxTrial.VBox2059.node_checks BoxTrial.VBox2059.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2059
/-- archive line 2059: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2059 : BoxMarginAt BoxTrial.VBox2059.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2059.whole_ok BoxTrial.VBox2059.node_checks (by decide +kernel)
theorem marginK_2059 : BoxMarginAt BoxTrial.VBox2059.target (floorOfK 4000 2059 BoxTrial.VBox2059.target) :=
  boxMarginAt_mono marginAt_2059 (by decide +kernel)
open private BoxTrial.VBox2063.whole_ok BoxTrial.VBox2063.node_checks BoxTrial.VBox2063.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2063
/-- archive line 2063: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2063 : BoxMarginAt BoxTrial.VBox2063.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2063.whole_ok BoxTrial.VBox2063.node_checks (by decide +kernel)
theorem marginK_2063 : BoxMarginAt BoxTrial.VBox2063.target (floorOfK 4000 2063 BoxTrial.VBox2063.target) :=
  boxMarginAt_mono marginAt_2063 (by decide +kernel)
open private BoxTrial.VBox2064.whole_ok BoxTrial.VBox2064.node_checks BoxTrial.VBox2064.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2064
/-- archive line 2064: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2064 : BoxMarginAt BoxTrial.VBox2064.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2064.whole_ok BoxTrial.VBox2064.node_checks (by decide +kernel)
theorem marginK_2064 : BoxMarginAt BoxTrial.VBox2064.target (floorOfK 4000 2064 BoxTrial.VBox2064.target) :=
  boxMarginAt_mono marginAt_2064 (by decide +kernel)
open private BoxTrial.VBox2066.whole_ok BoxTrial.VBox2066.node_checks BoxTrial.VBox2066.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2066
/-- archive line 2066: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2066 : BoxMarginAt BoxTrial.VBox2066.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2066.whole_ok BoxTrial.VBox2066.node_checks (by decide +kernel)
theorem marginK_2066 : BoxMarginAt BoxTrial.VBox2066.target (floorOfK 4000 2066 BoxTrial.VBox2066.target) :=
  boxMarginAt_mono marginAt_2066 (by decide +kernel)
open private BoxTrial.VBox2077.whole_ok BoxTrial.VBox2077.node_checks BoxTrial.VBox2077.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2077
/-- archive line 2077: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2077 : BoxMarginAt BoxTrial.VBox2077.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2077.whole_ok BoxTrial.VBox2077.node_checks (by decide +kernel)
theorem marginK_2077 : BoxMarginAt BoxTrial.VBox2077.target (floorOfK 4000 2077 BoxTrial.VBox2077.target) :=
  boxMarginAt_mono marginAt_2077 (by decide +kernel)
open private BoxTrial.VBox2079.whole_ok BoxTrial.VBox2079.node_checks BoxTrial.VBox2079.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2079
/-- archive line 2079: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2079 : BoxMarginAt BoxTrial.VBox2079.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2079.whole_ok BoxTrial.VBox2079.node_checks (by decide +kernel)
theorem marginK_2079 : BoxMarginAt BoxTrial.VBox2079.target (floorOfK 4000 2079 BoxTrial.VBox2079.target) :=
  boxMarginAt_mono marginAt_2079 (by decide +kernel)
open private BoxTrial.VBox2080.whole_ok BoxTrial.VBox2080.node_checks BoxTrial.VBox2080.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2080
/-- archive line 2080: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2080 : BoxMarginAt BoxTrial.VBox2080.target (93/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2080.whole_ok BoxTrial.VBox2080.node_checks (by decide +kernel)
theorem marginK_2080 : BoxMarginAt BoxTrial.VBox2080.target (floorOfK 4000 2080 BoxTrial.VBox2080.target) :=
  boxMarginAt_mono marginAt_2080 (by decide +kernel)
open private BoxTrial.VBox2083.whole_ok BoxTrial.VBox2083.node_checks BoxTrial.VBox2083.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2083
/-- archive line 2083: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2083 : BoxMarginAt BoxTrial.VBox2083.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2083.whole_ok BoxTrial.VBox2083.node_checks (by decide +kernel)
theorem marginK_2083 : BoxMarginAt BoxTrial.VBox2083.target (floorOfK 4000 2083 BoxTrial.VBox2083.target) :=
  boxMarginAt_mono marginAt_2083 (by decide +kernel)
open private BoxTrial.VBox2084.whole_ok BoxTrial.VBox2084.node_checks BoxTrial.VBox2084.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2084
/-- archive line 2084: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2084 : BoxMarginAt BoxTrial.VBox2084.target (11/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2084.whole_ok BoxTrial.VBox2084.node_checks (by decide +kernel)
theorem marginK_2084 : BoxMarginAt BoxTrial.VBox2084.target (floorOfK 4000 2084 BoxTrial.VBox2084.target) :=
  boxMarginAt_mono marginAt_2084 (by decide +kernel)
open private BoxTrial.VBox2086.whole_ok BoxTrial.VBox2086.node_checks BoxTrial.VBox2086.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2086
/-- archive line 2086: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2086 : BoxMarginAt BoxTrial.VBox2086.target (73/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2086.whole_ok BoxTrial.VBox2086.node_checks (by decide +kernel)
theorem marginK_2086 : BoxMarginAt BoxTrial.VBox2086.target (floorOfK 4000 2086 BoxTrial.VBox2086.target) :=
  boxMarginAt_mono marginAt_2086 (by decide +kernel)
open private BoxTrial.VBox2087.whole_ok BoxTrial.VBox2087.node_checks BoxTrial.VBox2087.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2087
/-- archive line 2087: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2087 : BoxMarginAt BoxTrial.VBox2087.target (7/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2087.whole_ok BoxTrial.VBox2087.node_checks (by decide +kernel)
theorem marginK_2087 : BoxMarginAt BoxTrial.VBox2087.target (floorOfK 4000 2087 BoxTrial.VBox2087.target) :=
  boxMarginAt_mono marginAt_2087 (by decide +kernel)
open private BoxTrial.VBox2091.whole_ok BoxTrial.VBox2091.node_checks BoxTrial.VBox2091.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2091
/-- archive line 2091: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2091 : BoxMarginAt BoxTrial.VBox2091.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2091.whole_ok BoxTrial.VBox2091.node_checks (by decide +kernel)
theorem marginK_2091 : BoxMarginAt BoxTrial.VBox2091.target (floorOfK 4000 2091 BoxTrial.VBox2091.target) :=
  boxMarginAt_mono marginAt_2091 (by decide +kernel)
open private BoxTrial.VBox2092.whole_ok BoxTrial.VBox2092.node_checks BoxTrial.VBox2092.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2092
/-- archive line 2092: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2092 : BoxMarginAt BoxTrial.VBox2092.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2092.whole_ok BoxTrial.VBox2092.node_checks (by decide +kernel)
theorem marginK_2092 : BoxMarginAt BoxTrial.VBox2092.target (floorOfK 4000 2092 BoxTrial.VBox2092.target) :=
  boxMarginAt_mono marginAt_2092 (by decide +kernel)
open private BoxTrial.VBox2094.whole_ok BoxTrial.VBox2094.node_checks BoxTrial.VBox2094.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2094
/-- archive line 2094: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2094 : BoxMarginAt BoxTrial.VBox2094.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2094.whole_ok BoxTrial.VBox2094.node_checks (by decide +kernel)
theorem marginK_2094 : BoxMarginAt BoxTrial.VBox2094.target (floorOfK 4000 2094 BoxTrial.VBox2094.target) :=
  boxMarginAt_mono marginAt_2094 (by decide +kernel)
open private BoxTrial.VBox2095.whole_ok BoxTrial.VBox2095.node_checks BoxTrial.VBox2095.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2095
/-- archive line 2095: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2095 : BoxMarginAt BoxTrial.VBox2095.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2095.whole_ok BoxTrial.VBox2095.node_checks (by decide +kernel)
theorem marginK_2095 : BoxMarginAt BoxTrial.VBox2095.target (floorOfK 4000 2095 BoxTrial.VBox2095.target) :=
  boxMarginAt_mono marginAt_2095 (by decide +kernel)
open private BoxTrial.VBox2098.whole_ok BoxTrial.VBox2098.node_checks BoxTrial.VBox2098.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2098
/-- archive line 2098: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2098 : BoxMarginAt BoxTrial.VBox2098.target (1/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2098.whole_ok BoxTrial.VBox2098.node_checks (by decide +kernel)
theorem marginK_2098 : BoxMarginAt BoxTrial.VBox2098.target (floorOfK 4000 2098 BoxTrial.VBox2098.target) :=
  boxMarginAt_mono marginAt_2098 (by decide +kernel)
open private BoxTrial.VBox2099.whole_ok BoxTrial.VBox2099.node_checks BoxTrial.VBox2099.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2099
/-- archive line 2099: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2099 : BoxMarginAt BoxTrial.VBox2099.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2099.whole_ok BoxTrial.VBox2099.node_checks (by decide +kernel)
theorem marginK_2099 : BoxMarginAt BoxTrial.VBox2099.target (floorOfK 4000 2099 BoxTrial.VBox2099.target) :=
  boxMarginAt_mono marginAt_2099 (by decide +kernel)
open private BoxTrial.VBox2101.whole_ok BoxTrial.VBox2101.node_checks BoxTrial.VBox2101.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2101
/-- archive line 2101: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2101 : BoxMarginAt BoxTrial.VBox2101.target (87/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2101.whole_ok BoxTrial.VBox2101.node_checks (by decide +kernel)
theorem marginK_2101 : BoxMarginAt BoxTrial.VBox2101.target (floorOfK 4000 2101 BoxTrial.VBox2101.target) :=
  boxMarginAt_mono marginAt_2101 (by decide +kernel)
open private BoxTrial.VBox2102.whole_ok BoxTrial.VBox2102.node_checks BoxTrial.VBox2102.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2102
/-- archive line 2102: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2102 : BoxMarginAt BoxTrial.VBox2102.target (13/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2102.whole_ok BoxTrial.VBox2102.node_checks (by decide +kernel)
theorem marginK_2102 : BoxMarginAt BoxTrial.VBox2102.target (floorOfK 4000 2102 BoxTrial.VBox2102.target) :=
  boxMarginAt_mono marginAt_2102 (by decide +kernel)
open private BoxTrial.VBox2107.whole_ok BoxTrial.VBox2107.node_checks BoxTrial.VBox2107.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2107
/-- archive line 2107: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2107 : BoxMarginAt BoxTrial.VBox2107.target (43/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2107.whole_ok BoxTrial.VBox2107.node_checks (by decide +kernel)
theorem marginK_2107 : BoxMarginAt BoxTrial.VBox2107.target (floorOfK 4000 2107 BoxTrial.VBox2107.target) :=
  boxMarginAt_mono marginAt_2107 (by decide +kernel)
open private BoxTrial.VBox2108.whole_ok BoxTrial.VBox2108.node_checks BoxTrial.VBox2108.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2108
/-- archive line 2108: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2108 : BoxMarginAt BoxTrial.VBox2108.target (23/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2108.whole_ok BoxTrial.VBox2108.node_checks (by decide +kernel)
theorem marginK_2108 : BoxMarginAt BoxTrial.VBox2108.target (floorOfK 4000 2108 BoxTrial.VBox2108.target) :=
  boxMarginAt_mono marginAt_2108 (by decide +kernel)
open private BoxTrial.VBox2110.whole_ok BoxTrial.VBox2110.node_checks BoxTrial.VBox2110.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2110
/-- archive line 2110: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2110 : BoxMarginAt BoxTrial.VBox2110.target (13/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2110.whole_ok BoxTrial.VBox2110.node_checks (by decide +kernel)
theorem marginK_2110 : BoxMarginAt BoxTrial.VBox2110.target (floorOfK 4000 2110 BoxTrial.VBox2110.target) :=
  boxMarginAt_mono marginAt_2110 (by decide +kernel)
open private BoxTrial.VBox2111.whole_ok BoxTrial.VBox2111.node_checks BoxTrial.VBox2111.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2111
/-- archive line 2111: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2111 : BoxMarginAt BoxTrial.VBox2111.target (7/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2111.whole_ok BoxTrial.VBox2111.node_checks (by decide +kernel)
theorem marginK_2111 : BoxMarginAt BoxTrial.VBox2111.target (floorOfK 4000 2111 BoxTrial.VBox2111.target) :=
  boxMarginAt_mono marginAt_2111 (by decide +kernel)
open private BoxTrial.VBox2114.whole_ok BoxTrial.VBox2114.node_checks BoxTrial.VBox2114.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2114
/-- archive line 2114: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2114 : BoxMarginAt BoxTrial.VBox2114.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2114.whole_ok BoxTrial.VBox2114.node_checks (by decide +kernel)
theorem marginK_2114 : BoxMarginAt BoxTrial.VBox2114.target (floorOfK 4000 2114 BoxTrial.VBox2114.target) :=
  boxMarginAt_mono marginAt_2114 (by decide +kernel)
end BoxTrial.VAt_c014
