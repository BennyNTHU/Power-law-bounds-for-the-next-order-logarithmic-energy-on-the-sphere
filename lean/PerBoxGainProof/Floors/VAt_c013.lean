import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1888
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1889
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1891
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1892
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1896
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1897
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1899
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1900
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1903
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1904
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1906
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1907
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1914
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1920
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1921
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1925
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1926
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1928
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1929
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1932
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1934
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1935
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1937
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1939
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1940
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1944
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1945
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1948
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1949
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1951
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1952
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1956
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1957
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1959
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1960
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1963
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1965
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1966
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1968
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1970
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1971
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1977
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1979
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1980
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1982
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1984
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1985
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1989
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1990
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1992
namespace BoxTrial.VAt_c013
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox1888.whole_ok BoxTrial.VBox1888.node_checks BoxTrial.VBox1888.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1888
/-- archive line 1888: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1888 : BoxMarginAt BoxTrial.VBox1888.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1888.whole_ok BoxTrial.VBox1888.node_checks (by decide +kernel)
theorem marginK_1888 : BoxMarginAt BoxTrial.VBox1888.target (floorOfK 4000 1888 BoxTrial.VBox1888.target) :=
  boxMarginAt_mono marginAt_1888 (by decide +kernel)
open private BoxTrial.VBox1889.whole_ok BoxTrial.VBox1889.node_checks BoxTrial.VBox1889.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1889
/-- archive line 1889: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1889 : BoxMarginAt BoxTrial.VBox1889.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1889.whole_ok BoxTrial.VBox1889.node_checks (by decide +kernel)
theorem marginK_1889 : BoxMarginAt BoxTrial.VBox1889.target (floorOfK 4000 1889 BoxTrial.VBox1889.target) :=
  boxMarginAt_mono marginAt_1889 (by decide +kernel)
open private BoxTrial.VBox1891.whole_ok BoxTrial.VBox1891.node_checks BoxTrial.VBox1891.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1891
/-- archive line 1891: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1891 : BoxMarginAt BoxTrial.VBox1891.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1891.whole_ok BoxTrial.VBox1891.node_checks (by decide +kernel)
theorem marginK_1891 : BoxMarginAt BoxTrial.VBox1891.target (floorOfK 4000 1891 BoxTrial.VBox1891.target) :=
  boxMarginAt_mono marginAt_1891 (by decide +kernel)
open private BoxTrial.VBox1892.whole_ok BoxTrial.VBox1892.node_checks BoxTrial.VBox1892.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1892
/-- archive line 1892: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1892 : BoxMarginAt BoxTrial.VBox1892.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1892.whole_ok BoxTrial.VBox1892.node_checks (by decide +kernel)
theorem marginK_1892 : BoxMarginAt BoxTrial.VBox1892.target (floorOfK 4000 1892 BoxTrial.VBox1892.target) :=
  boxMarginAt_mono marginAt_1892 (by decide +kernel)
open private BoxTrial.VBox1896.whole_ok BoxTrial.VBox1896.node_checks BoxTrial.VBox1896.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1896
/-- archive line 1896: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1896 : BoxMarginAt BoxTrial.VBox1896.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1896.whole_ok BoxTrial.VBox1896.node_checks (by decide +kernel)
theorem marginK_1896 : BoxMarginAt BoxTrial.VBox1896.target (floorOfK 4000 1896 BoxTrial.VBox1896.target) :=
  boxMarginAt_mono marginAt_1896 (by decide +kernel)
open private BoxTrial.VBox1897.whole_ok BoxTrial.VBox1897.node_checks BoxTrial.VBox1897.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1897
/-- archive line 1897: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1897 : BoxMarginAt BoxTrial.VBox1897.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1897.whole_ok BoxTrial.VBox1897.node_checks (by decide +kernel)
theorem marginK_1897 : BoxMarginAt BoxTrial.VBox1897.target (floorOfK 4000 1897 BoxTrial.VBox1897.target) :=
  boxMarginAt_mono marginAt_1897 (by decide +kernel)
open private BoxTrial.VBox1899.whole_ok BoxTrial.VBox1899.node_checks BoxTrial.VBox1899.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1899
/-- archive line 1899: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1899 : BoxMarginAt BoxTrial.VBox1899.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1899.whole_ok BoxTrial.VBox1899.node_checks (by decide +kernel)
theorem marginK_1899 : BoxMarginAt BoxTrial.VBox1899.target (floorOfK 4000 1899 BoxTrial.VBox1899.target) :=
  boxMarginAt_mono marginAt_1899 (by decide +kernel)
open private BoxTrial.VBox1900.whole_ok BoxTrial.VBox1900.node_checks BoxTrial.VBox1900.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1900
/-- archive line 1900: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1900 : BoxMarginAt BoxTrial.VBox1900.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1900.whole_ok BoxTrial.VBox1900.node_checks (by decide +kernel)
theorem marginK_1900 : BoxMarginAt BoxTrial.VBox1900.target (floorOfK 4000 1900 BoxTrial.VBox1900.target) :=
  boxMarginAt_mono marginAt_1900 (by decide +kernel)
open private BoxTrial.VBox1903.whole_ok BoxTrial.VBox1903.node_checks BoxTrial.VBox1903.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1903
/-- archive line 1903: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1903 : BoxMarginAt BoxTrial.VBox1903.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1903.whole_ok BoxTrial.VBox1903.node_checks (by decide +kernel)
theorem marginK_1903 : BoxMarginAt BoxTrial.VBox1903.target (floorOfK 4000 1903 BoxTrial.VBox1903.target) :=
  boxMarginAt_mono marginAt_1903 (by decide +kernel)
open private BoxTrial.VBox1904.whole_ok BoxTrial.VBox1904.node_checks BoxTrial.VBox1904.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1904
/-- archive line 1904: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1904 : BoxMarginAt BoxTrial.VBox1904.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1904.whole_ok BoxTrial.VBox1904.node_checks (by decide +kernel)
theorem marginK_1904 : BoxMarginAt BoxTrial.VBox1904.target (floorOfK 4000 1904 BoxTrial.VBox1904.target) :=
  boxMarginAt_mono marginAt_1904 (by decide +kernel)
open private BoxTrial.VBox1906.whole_ok BoxTrial.VBox1906.node_checks BoxTrial.VBox1906.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1906
/-- archive line 1906: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1906 : BoxMarginAt BoxTrial.VBox1906.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1906.whole_ok BoxTrial.VBox1906.node_checks (by decide +kernel)
theorem marginK_1906 : BoxMarginAt BoxTrial.VBox1906.target (floorOfK 4000 1906 BoxTrial.VBox1906.target) :=
  boxMarginAt_mono marginAt_1906 (by decide +kernel)
open private BoxTrial.VBox1907.whole_ok BoxTrial.VBox1907.node_checks BoxTrial.VBox1907.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1907
/-- archive line 1907: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1907 : BoxMarginAt BoxTrial.VBox1907.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1907.whole_ok BoxTrial.VBox1907.node_checks (by decide +kernel)
theorem marginK_1907 : BoxMarginAt BoxTrial.VBox1907.target (floorOfK 4000 1907 BoxTrial.VBox1907.target) :=
  boxMarginAt_mono marginAt_1907 (by decide +kernel)
open private BoxTrial.VBox1914.whole_ok BoxTrial.VBox1914.node_checks BoxTrial.VBox1914.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1914
/-- archive line 1914: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1914 : BoxMarginAt BoxTrial.VBox1914.target (21/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1914.whole_ok BoxTrial.VBox1914.node_checks (by decide +kernel)
theorem marginK_1914 : BoxMarginAt BoxTrial.VBox1914.target (floorOfK 4000 1914 BoxTrial.VBox1914.target) :=
  boxMarginAt_mono marginAt_1914 (by decide +kernel)
open private BoxTrial.VBox1920.whole_ok BoxTrial.VBox1920.node_checks BoxTrial.VBox1920.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1920
/-- archive line 1920: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1920 : BoxMarginAt BoxTrial.VBox1920.target (7/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1920.whole_ok BoxTrial.VBox1920.node_checks (by decide +kernel)
theorem marginK_1920 : BoxMarginAt BoxTrial.VBox1920.target (floorOfK 4000 1920 BoxTrial.VBox1920.target) :=
  boxMarginAt_mono marginAt_1920 (by decide +kernel)
open private BoxTrial.VBox1921.whole_ok BoxTrial.VBox1921.node_checks BoxTrial.VBox1921.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1921
/-- archive line 1921: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1921 : BoxMarginAt BoxTrial.VBox1921.target (3/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox1921.whole_ok BoxTrial.VBox1921.node_checks (by decide +kernel)
theorem marginK_1921 : BoxMarginAt BoxTrial.VBox1921.target (floorOfK 4000 1921 BoxTrial.VBox1921.target) :=
  boxMarginAt_mono marginAt_1921 (by decide +kernel)
open private BoxTrial.VBox1925.whole_ok BoxTrial.VBox1925.node_checks BoxTrial.VBox1925.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1925
/-- archive line 1925: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1925 : BoxMarginAt BoxTrial.VBox1925.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1925.whole_ok BoxTrial.VBox1925.node_checks (by decide +kernel)
theorem marginK_1925 : BoxMarginAt BoxTrial.VBox1925.target (floorOfK 4000 1925 BoxTrial.VBox1925.target) :=
  boxMarginAt_mono marginAt_1925 (by decide +kernel)
open private BoxTrial.VBox1926.whole_ok BoxTrial.VBox1926.node_checks BoxTrial.VBox1926.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1926
/-- archive line 1926: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1926 : BoxMarginAt BoxTrial.VBox1926.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1926.whole_ok BoxTrial.VBox1926.node_checks (by decide +kernel)
theorem marginK_1926 : BoxMarginAt BoxTrial.VBox1926.target (floorOfK 4000 1926 BoxTrial.VBox1926.target) :=
  boxMarginAt_mono marginAt_1926 (by decide +kernel)
open private BoxTrial.VBox1928.whole_ok BoxTrial.VBox1928.node_checks BoxTrial.VBox1928.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1928
/-- archive line 1928: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1928 : BoxMarginAt BoxTrial.VBox1928.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1928.whole_ok BoxTrial.VBox1928.node_checks (by decide +kernel)
theorem marginK_1928 : BoxMarginAt BoxTrial.VBox1928.target (floorOfK 4000 1928 BoxTrial.VBox1928.target) :=
  boxMarginAt_mono marginAt_1928 (by decide +kernel)
open private BoxTrial.VBox1929.whole_ok BoxTrial.VBox1929.node_checks BoxTrial.VBox1929.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1929
/-- archive line 1929: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1929 : BoxMarginAt BoxTrial.VBox1929.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1929.whole_ok BoxTrial.VBox1929.node_checks (by decide +kernel)
theorem marginK_1929 : BoxMarginAt BoxTrial.VBox1929.target (floorOfK 4000 1929 BoxTrial.VBox1929.target) :=
  boxMarginAt_mono marginAt_1929 (by decide +kernel)
open private BoxTrial.VBox1932.whole_ok BoxTrial.VBox1932.node_checks BoxTrial.VBox1932.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1932
/-- archive line 1932: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1932 : BoxMarginAt BoxTrial.VBox1932.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1932.whole_ok BoxTrial.VBox1932.node_checks (by decide +kernel)
theorem marginK_1932 : BoxMarginAt BoxTrial.VBox1932.target (floorOfK 4000 1932 BoxTrial.VBox1932.target) :=
  boxMarginAt_mono marginAt_1932 (by decide +kernel)
open private BoxTrial.VBox1934.whole_ok BoxTrial.VBox1934.node_checks BoxTrial.VBox1934.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1934
/-- archive line 1934: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1934 : BoxMarginAt BoxTrial.VBox1934.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1934.whole_ok BoxTrial.VBox1934.node_checks (by decide +kernel)
theorem marginK_1934 : BoxMarginAt BoxTrial.VBox1934.target (floorOfK 4000 1934 BoxTrial.VBox1934.target) :=
  boxMarginAt_mono marginAt_1934 (by decide +kernel)
open private BoxTrial.VBox1935.whole_ok BoxTrial.VBox1935.node_checks BoxTrial.VBox1935.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1935
/-- archive line 1935: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1935 : BoxMarginAt BoxTrial.VBox1935.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1935.whole_ok BoxTrial.VBox1935.node_checks (by decide +kernel)
theorem marginK_1935 : BoxMarginAt BoxTrial.VBox1935.target (floorOfK 4000 1935 BoxTrial.VBox1935.target) :=
  boxMarginAt_mono marginAt_1935 (by decide +kernel)
open private BoxTrial.VBox1937.whole_ok BoxTrial.VBox1937.node_checks BoxTrial.VBox1937.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1937
/-- archive line 1937: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1937 : BoxMarginAt BoxTrial.VBox1937.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1937.whole_ok BoxTrial.VBox1937.node_checks (by decide +kernel)
theorem marginK_1937 : BoxMarginAt BoxTrial.VBox1937.target (floorOfK 4000 1937 BoxTrial.VBox1937.target) :=
  boxMarginAt_mono marginAt_1937 (by decide +kernel)
open private BoxTrial.VBox1939.whole_ok BoxTrial.VBox1939.node_checks BoxTrial.VBox1939.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1939
/-- archive line 1939: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1939 : BoxMarginAt BoxTrial.VBox1939.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1939.whole_ok BoxTrial.VBox1939.node_checks (by decide +kernel)
theorem marginK_1939 : BoxMarginAt BoxTrial.VBox1939.target (floorOfK 4000 1939 BoxTrial.VBox1939.target) :=
  boxMarginAt_mono marginAt_1939 (by decide +kernel)
open private BoxTrial.VBox1940.whole_ok BoxTrial.VBox1940.node_checks BoxTrial.VBox1940.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1940
/-- archive line 1940: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1940 : BoxMarginAt BoxTrial.VBox1940.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1940.whole_ok BoxTrial.VBox1940.node_checks (by decide +kernel)
theorem marginK_1940 : BoxMarginAt BoxTrial.VBox1940.target (floorOfK 4000 1940 BoxTrial.VBox1940.target) :=
  boxMarginAt_mono marginAt_1940 (by decide +kernel)
open private BoxTrial.VBox1944.whole_ok BoxTrial.VBox1944.node_checks BoxTrial.VBox1944.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1944
/-- archive line 1944: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1944 : BoxMarginAt BoxTrial.VBox1944.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1944.whole_ok BoxTrial.VBox1944.node_checks (by decide +kernel)
theorem marginK_1944 : BoxMarginAt BoxTrial.VBox1944.target (floorOfK 4000 1944 BoxTrial.VBox1944.target) :=
  boxMarginAt_mono marginAt_1944 (by decide +kernel)
open private BoxTrial.VBox1945.whole_ok BoxTrial.VBox1945.node_checks BoxTrial.VBox1945.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1945
/-- archive line 1945: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1945 : BoxMarginAt BoxTrial.VBox1945.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox1945.whole_ok BoxTrial.VBox1945.node_checks (by decide +kernel)
theorem marginK_1945 : BoxMarginAt BoxTrial.VBox1945.target (floorOfK 4000 1945 BoxTrial.VBox1945.target) :=
  boxMarginAt_mono marginAt_1945 (by decide +kernel)
open private BoxTrial.VBox1948.whole_ok BoxTrial.VBox1948.node_checks BoxTrial.VBox1948.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1948
/-- archive line 1948: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1948 : BoxMarginAt BoxTrial.VBox1948.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1948.whole_ok BoxTrial.VBox1948.node_checks (by decide +kernel)
theorem marginK_1948 : BoxMarginAt BoxTrial.VBox1948.target (floorOfK 4000 1948 BoxTrial.VBox1948.target) :=
  boxMarginAt_mono marginAt_1948 (by decide +kernel)
open private BoxTrial.VBox1949.whole_ok BoxTrial.VBox1949.node_checks BoxTrial.VBox1949.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1949
/-- archive line 1949: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1949 : BoxMarginAt BoxTrial.VBox1949.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1949.whole_ok BoxTrial.VBox1949.node_checks (by decide +kernel)
theorem marginK_1949 : BoxMarginAt BoxTrial.VBox1949.target (floorOfK 4000 1949 BoxTrial.VBox1949.target) :=
  boxMarginAt_mono marginAt_1949 (by decide +kernel)
open private BoxTrial.VBox1951.whole_ok BoxTrial.VBox1951.node_checks BoxTrial.VBox1951.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1951
/-- archive line 1951: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1951 : BoxMarginAt BoxTrial.VBox1951.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1951.whole_ok BoxTrial.VBox1951.node_checks (by decide +kernel)
theorem marginK_1951 : BoxMarginAt BoxTrial.VBox1951.target (floorOfK 4000 1951 BoxTrial.VBox1951.target) :=
  boxMarginAt_mono marginAt_1951 (by decide +kernel)
open private BoxTrial.VBox1952.whole_ok BoxTrial.VBox1952.node_checks BoxTrial.VBox1952.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1952
/-- archive line 1952: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1952 : BoxMarginAt BoxTrial.VBox1952.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1952.whole_ok BoxTrial.VBox1952.node_checks (by decide +kernel)
theorem marginK_1952 : BoxMarginAt BoxTrial.VBox1952.target (floorOfK 4000 1952 BoxTrial.VBox1952.target) :=
  boxMarginAt_mono marginAt_1952 (by decide +kernel)
open private BoxTrial.VBox1956.whole_ok BoxTrial.VBox1956.node_checks BoxTrial.VBox1956.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1956
/-- archive line 1956: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1956 : BoxMarginAt BoxTrial.VBox1956.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1956.whole_ok BoxTrial.VBox1956.node_checks (by decide +kernel)
theorem marginK_1956 : BoxMarginAt BoxTrial.VBox1956.target (floorOfK 4000 1956 BoxTrial.VBox1956.target) :=
  boxMarginAt_mono marginAt_1956 (by decide +kernel)
open private BoxTrial.VBox1957.whole_ok BoxTrial.VBox1957.node_checks BoxTrial.VBox1957.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1957
/-- archive line 1957: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1957 : BoxMarginAt BoxTrial.VBox1957.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1957.whole_ok BoxTrial.VBox1957.node_checks (by decide +kernel)
theorem marginK_1957 : BoxMarginAt BoxTrial.VBox1957.target (floorOfK 4000 1957 BoxTrial.VBox1957.target) :=
  boxMarginAt_mono marginAt_1957 (by decide +kernel)
open private BoxTrial.VBox1959.whole_ok BoxTrial.VBox1959.node_checks BoxTrial.VBox1959.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1959
/-- archive line 1959: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1959 : BoxMarginAt BoxTrial.VBox1959.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1959.whole_ok BoxTrial.VBox1959.node_checks (by decide +kernel)
theorem marginK_1959 : BoxMarginAt BoxTrial.VBox1959.target (floorOfK 4000 1959 BoxTrial.VBox1959.target) :=
  boxMarginAt_mono marginAt_1959 (by decide +kernel)
open private BoxTrial.VBox1960.whole_ok BoxTrial.VBox1960.node_checks BoxTrial.VBox1960.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1960
/-- archive line 1960: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1960 : BoxMarginAt BoxTrial.VBox1960.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1960.whole_ok BoxTrial.VBox1960.node_checks (by decide +kernel)
theorem marginK_1960 : BoxMarginAt BoxTrial.VBox1960.target (floorOfK 4000 1960 BoxTrial.VBox1960.target) :=
  boxMarginAt_mono marginAt_1960 (by decide +kernel)
open private BoxTrial.VBox1963.whole_ok BoxTrial.VBox1963.node_checks BoxTrial.VBox1963.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1963
/-- archive line 1963: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1963 : BoxMarginAt BoxTrial.VBox1963.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1963.whole_ok BoxTrial.VBox1963.node_checks (by decide +kernel)
theorem marginK_1963 : BoxMarginAt BoxTrial.VBox1963.target (floorOfK 4000 1963 BoxTrial.VBox1963.target) :=
  boxMarginAt_mono marginAt_1963 (by decide +kernel)
open private BoxTrial.VBox1965.whole_ok BoxTrial.VBox1965.node_checks BoxTrial.VBox1965.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1965
/-- archive line 1965: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1965 : BoxMarginAt BoxTrial.VBox1965.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1965.whole_ok BoxTrial.VBox1965.node_checks (by decide +kernel)
theorem marginK_1965 : BoxMarginAt BoxTrial.VBox1965.target (floorOfK 4000 1965 BoxTrial.VBox1965.target) :=
  boxMarginAt_mono marginAt_1965 (by decide +kernel)
open private BoxTrial.VBox1966.whole_ok BoxTrial.VBox1966.node_checks BoxTrial.VBox1966.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1966
/-- archive line 1966: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1966 : BoxMarginAt BoxTrial.VBox1966.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1966.whole_ok BoxTrial.VBox1966.node_checks (by decide +kernel)
theorem marginK_1966 : BoxMarginAt BoxTrial.VBox1966.target (floorOfK 4000 1966 BoxTrial.VBox1966.target) :=
  boxMarginAt_mono marginAt_1966 (by decide +kernel)
open private BoxTrial.VBox1968.whole_ok BoxTrial.VBox1968.node_checks BoxTrial.VBox1968.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1968
/-- archive line 1968: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1968 : BoxMarginAt BoxTrial.VBox1968.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1968.whole_ok BoxTrial.VBox1968.node_checks (by decide +kernel)
theorem marginK_1968 : BoxMarginAt BoxTrial.VBox1968.target (floorOfK 4000 1968 BoxTrial.VBox1968.target) :=
  boxMarginAt_mono marginAt_1968 (by decide +kernel)
open private BoxTrial.VBox1970.whole_ok BoxTrial.VBox1970.node_checks BoxTrial.VBox1970.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1970
/-- archive line 1970: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1970 : BoxMarginAt BoxTrial.VBox1970.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1970.whole_ok BoxTrial.VBox1970.node_checks (by decide +kernel)
theorem marginK_1970 : BoxMarginAt BoxTrial.VBox1970.target (floorOfK 4000 1970 BoxTrial.VBox1970.target) :=
  boxMarginAt_mono marginAt_1970 (by decide +kernel)
open private BoxTrial.VBox1971.whole_ok BoxTrial.VBox1971.node_checks BoxTrial.VBox1971.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1971
/-- archive line 1971: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1971 : BoxMarginAt BoxTrial.VBox1971.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1971.whole_ok BoxTrial.VBox1971.node_checks (by decide +kernel)
theorem marginK_1971 : BoxMarginAt BoxTrial.VBox1971.target (floorOfK 4000 1971 BoxTrial.VBox1971.target) :=
  boxMarginAt_mono marginAt_1971 (by decide +kernel)
open private BoxTrial.VBox1977.whole_ok BoxTrial.VBox1977.node_checks BoxTrial.VBox1977.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1977
/-- archive line 1977: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1977 : BoxMarginAt BoxTrial.VBox1977.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1977.whole_ok BoxTrial.VBox1977.node_checks (by decide +kernel)
theorem marginK_1977 : BoxMarginAt BoxTrial.VBox1977.target (floorOfK 4000 1977 BoxTrial.VBox1977.target) :=
  boxMarginAt_mono marginAt_1977 (by decide +kernel)
open private BoxTrial.VBox1979.whole_ok BoxTrial.VBox1979.node_checks BoxTrial.VBox1979.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1979
/-- archive line 1979: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1979 : BoxMarginAt BoxTrial.VBox1979.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1979.whole_ok BoxTrial.VBox1979.node_checks (by decide +kernel)
theorem marginK_1979 : BoxMarginAt BoxTrial.VBox1979.target (floorOfK 4000 1979 BoxTrial.VBox1979.target) :=
  boxMarginAt_mono marginAt_1979 (by decide +kernel)
open private BoxTrial.VBox1980.whole_ok BoxTrial.VBox1980.node_checks BoxTrial.VBox1980.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1980
/-- archive line 1980: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1980 : BoxMarginAt BoxTrial.VBox1980.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1980.whole_ok BoxTrial.VBox1980.node_checks (by decide +kernel)
theorem marginK_1980 : BoxMarginAt BoxTrial.VBox1980.target (floorOfK 4000 1980 BoxTrial.VBox1980.target) :=
  boxMarginAt_mono marginAt_1980 (by decide +kernel)
open private BoxTrial.VBox1982.whole_ok BoxTrial.VBox1982.node_checks BoxTrial.VBox1982.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1982
/-- archive line 1982: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1982 : BoxMarginAt BoxTrial.VBox1982.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1982.whole_ok BoxTrial.VBox1982.node_checks (by decide +kernel)
theorem marginK_1982 : BoxMarginAt BoxTrial.VBox1982.target (floorOfK 4000 1982 BoxTrial.VBox1982.target) :=
  boxMarginAt_mono marginAt_1982 (by decide +kernel)
open private BoxTrial.VBox1984.whole_ok BoxTrial.VBox1984.node_checks BoxTrial.VBox1984.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1984
/-- archive line 1984: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1984 : BoxMarginAt BoxTrial.VBox1984.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1984.whole_ok BoxTrial.VBox1984.node_checks (by decide +kernel)
theorem marginK_1984 : BoxMarginAt BoxTrial.VBox1984.target (floorOfK 4000 1984 BoxTrial.VBox1984.target) :=
  boxMarginAt_mono marginAt_1984 (by decide +kernel)
open private BoxTrial.VBox1985.whole_ok BoxTrial.VBox1985.node_checks BoxTrial.VBox1985.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1985
/-- archive line 1985: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1985 : BoxMarginAt BoxTrial.VBox1985.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1985.whole_ok BoxTrial.VBox1985.node_checks (by decide +kernel)
theorem marginK_1985 : BoxMarginAt BoxTrial.VBox1985.target (floorOfK 4000 1985 BoxTrial.VBox1985.target) :=
  boxMarginAt_mono marginAt_1985 (by decide +kernel)
open private BoxTrial.VBox1989.whole_ok BoxTrial.VBox1989.node_checks BoxTrial.VBox1989.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1989
/-- archive line 1989: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1989 : BoxMarginAt BoxTrial.VBox1989.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1989.whole_ok BoxTrial.VBox1989.node_checks (by decide +kernel)
theorem marginK_1989 : BoxMarginAt BoxTrial.VBox1989.target (floorOfK 4000 1989 BoxTrial.VBox1989.target) :=
  boxMarginAt_mono marginAt_1989 (by decide +kernel)
open private BoxTrial.VBox1990.whole_ok BoxTrial.VBox1990.node_checks BoxTrial.VBox1990.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1990
/-- archive line 1990: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1990 : BoxMarginAt BoxTrial.VBox1990.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1990.whole_ok BoxTrial.VBox1990.node_checks (by decide +kernel)
theorem marginK_1990 : BoxMarginAt BoxTrial.VBox1990.target (floorOfK 4000 1990 BoxTrial.VBox1990.target) :=
  boxMarginAt_mono marginAt_1990 (by decide +kernel)
open private BoxTrial.VBox1992.whole_ok BoxTrial.VBox1992.node_checks BoxTrial.VBox1992.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1992
/-- archive line 1992: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1992 : BoxMarginAt BoxTrial.VBox1992.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1992.whole_ok BoxTrial.VBox1992.node_checks (by decide +kernel)
theorem marginK_1992 : BoxMarginAt BoxTrial.VBox1992.target (floorOfK 4000 1992 BoxTrial.VBox1992.target) :=
  boxMarginAt_mono marginAt_1992 (by decide +kernel)
end BoxTrial.VAt_c013
