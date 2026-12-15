import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5963
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5964
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5967
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5968
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5970
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5971
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5975
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5980
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5988
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5989
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5991
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5992
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5995
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5996
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5998
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5999
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6003
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6004
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6006
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6010
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6011
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6013
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6019
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6020
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6022
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6026
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6027
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6029
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6038
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6039
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6041
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6043
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6044
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6048
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6049
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6051
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6052
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6055
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6056
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6058
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6059
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6064
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6065
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6067
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6068
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6071
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6072
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6074
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6075
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6079
namespace BoxTrial.VAt_c043
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox5963.whole_ok BoxTrial.VBox5963.node_checks BoxTrial.VBox5963.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5963
/-- archive line 5963: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5963 : BoxMarginAt BoxTrial.VBox5963.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox5963.whole_ok BoxTrial.VBox5963.node_checks (by decide +kernel)
theorem marginK_5963 : BoxMarginAt BoxTrial.VBox5963.target (floorOfK 4000 5963 BoxTrial.VBox5963.target) :=
  boxMarginAt_mono marginAt_5963 (by decide +kernel)
open private BoxTrial.VBox5964.whole_ok BoxTrial.VBox5964.node_checks BoxTrial.VBox5964.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5964
/-- archive line 5964: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5964 : BoxMarginAt BoxTrial.VBox5964.target (99/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5964.whole_ok BoxTrial.VBox5964.node_checks (by decide +kernel)
theorem marginK_5964 : BoxMarginAt BoxTrial.VBox5964.target (floorOfK 4000 5964 BoxTrial.VBox5964.target) :=
  boxMarginAt_mono marginAt_5964 (by decide +kernel)
open private BoxTrial.VBox5967.whole_ok BoxTrial.VBox5967.node_checks BoxTrial.VBox5967.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5967
/-- archive line 5967: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5967 : BoxMarginAt BoxTrial.VBox5967.target (87/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5967.whole_ok BoxTrial.VBox5967.node_checks (by decide +kernel)
theorem marginK_5967 : BoxMarginAt BoxTrial.VBox5967.target (floorOfK 4000 5967 BoxTrial.VBox5967.target) :=
  boxMarginAt_mono marginAt_5967 (by decide +kernel)
open private BoxTrial.VBox5968.whole_ok BoxTrial.VBox5968.node_checks BoxTrial.VBox5968.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5968
/-- archive line 5968: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5968 : BoxMarginAt BoxTrial.VBox5968.target (81/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5968.whole_ok BoxTrial.VBox5968.node_checks (by decide +kernel)
theorem marginK_5968 : BoxMarginAt BoxTrial.VBox5968.target (floorOfK 4000 5968 BoxTrial.VBox5968.target) :=
  boxMarginAt_mono marginAt_5968 (by decide +kernel)
open private BoxTrial.VBox5970.whole_ok BoxTrial.VBox5970.node_checks BoxTrial.VBox5970.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5970
/-- archive line 5970: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5970 : BoxMarginAt BoxTrial.VBox5970.target (11/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5970.whole_ok BoxTrial.VBox5970.node_checks (by decide +kernel)
theorem marginK_5970 : BoxMarginAt BoxTrial.VBox5970.target (floorOfK 4000 5970 BoxTrial.VBox5970.target) :=
  boxMarginAt_mono marginAt_5970 (by decide +kernel)
open private BoxTrial.VBox5971.whole_ok BoxTrial.VBox5971.node_checks BoxTrial.VBox5971.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5971
/-- archive line 5971: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5971 : BoxMarginAt BoxTrial.VBox5971.target (41/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5971.whole_ok BoxTrial.VBox5971.node_checks (by decide +kernel)
theorem marginK_5971 : BoxMarginAt BoxTrial.VBox5971.target (floorOfK 4000 5971 BoxTrial.VBox5971.target) :=
  boxMarginAt_mono marginAt_5971 (by decide +kernel)
open private BoxTrial.VBox5975.whole_ok BoxTrial.VBox5975.node_checks BoxTrial.VBox5975.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5975
/-- archive line 5975: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5975 : BoxMarginAt BoxTrial.VBox5975.target (91/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5975.whole_ok BoxTrial.VBox5975.node_checks (by decide +kernel)
theorem marginK_5975 : BoxMarginAt BoxTrial.VBox5975.target (floorOfK 4000 5975 BoxTrial.VBox5975.target) :=
  boxMarginAt_mono marginAt_5975 (by decide +kernel)
open private BoxTrial.VBox5980.whole_ok BoxTrial.VBox5980.node_checks BoxTrial.VBox5980.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5980
/-- archive line 5980: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5980 : BoxMarginAt BoxTrial.VBox5980.target (3/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox5980.whole_ok BoxTrial.VBox5980.node_checks (by decide +kernel)
theorem marginK_5980 : BoxMarginAt BoxTrial.VBox5980.target (floorOfK 4000 5980 BoxTrial.VBox5980.target) :=
  boxMarginAt_mono marginAt_5980 (by decide +kernel)
open private BoxTrial.VBox5988.whole_ok BoxTrial.VBox5988.node_checks BoxTrial.VBox5988.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5988
/-- archive line 5988: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5988 : BoxMarginAt BoxTrial.VBox5988.target (69/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5988.whole_ok BoxTrial.VBox5988.node_checks (by decide +kernel)
theorem marginK_5988 : BoxMarginAt BoxTrial.VBox5988.target (floorOfK 4000 5988 BoxTrial.VBox5988.target) :=
  boxMarginAt_mono marginAt_5988 (by decide +kernel)
open private BoxTrial.VBox5989.whole_ok BoxTrial.VBox5989.node_checks BoxTrial.VBox5989.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5989
/-- archive line 5989: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5989 : BoxMarginAt BoxTrial.VBox5989.target (63/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5989.whole_ok BoxTrial.VBox5989.node_checks (by decide +kernel)
theorem marginK_5989 : BoxMarginAt BoxTrial.VBox5989.target (floorOfK 4000 5989 BoxTrial.VBox5989.target) :=
  boxMarginAt_mono marginAt_5989 (by decide +kernel)
open private BoxTrial.VBox5991.whole_ok BoxTrial.VBox5991.node_checks BoxTrial.VBox5991.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5991
/-- archive line 5991: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5991 : BoxMarginAt BoxTrial.VBox5991.target (7/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5991.whole_ok BoxTrial.VBox5991.node_checks (by decide +kernel)
theorem marginK_5991 : BoxMarginAt BoxTrial.VBox5991.target (floorOfK 4000 5991 BoxTrial.VBox5991.target) :=
  boxMarginAt_mono marginAt_5991 (by decide +kernel)
open private BoxTrial.VBox5992.whole_ok BoxTrial.VBox5992.node_checks BoxTrial.VBox5992.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5992
/-- archive line 5992: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5992 : BoxMarginAt BoxTrial.VBox5992.target (4/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox5992.whole_ok BoxTrial.VBox5992.node_checks (by decide +kernel)
theorem marginK_5992 : BoxMarginAt BoxTrial.VBox5992.target (floorOfK 4000 5992 BoxTrial.VBox5992.target) :=
  boxMarginAt_mono marginAt_5992 (by decide +kernel)
open private BoxTrial.VBox5995.whole_ok BoxTrial.VBox5995.node_checks BoxTrial.VBox5995.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5995
/-- archive line 5995: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5995 : BoxMarginAt BoxTrial.VBox5995.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5995.whole_ok BoxTrial.VBox5995.node_checks (by decide +kernel)
theorem marginK_5995 : BoxMarginAt BoxTrial.VBox5995.target (floorOfK 4000 5995 BoxTrial.VBox5995.target) :=
  boxMarginAt_mono marginAt_5995 (by decide +kernel)
open private BoxTrial.VBox5996.whole_ok BoxTrial.VBox5996.node_checks BoxTrial.VBox5996.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5996
/-- archive line 5996: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5996 : BoxMarginAt BoxTrial.VBox5996.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5996.whole_ok BoxTrial.VBox5996.node_checks (by decide +kernel)
theorem marginK_5996 : BoxMarginAt BoxTrial.VBox5996.target (floorOfK 4000 5996 BoxTrial.VBox5996.target) :=
  boxMarginAt_mono marginAt_5996 (by decide +kernel)
open private BoxTrial.VBox5998.whole_ok BoxTrial.VBox5998.node_checks BoxTrial.VBox5998.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5998
/-- archive line 5998: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5998 : BoxMarginAt BoxTrial.VBox5998.target (29/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5998.whole_ok BoxTrial.VBox5998.node_checks (by decide +kernel)
theorem marginK_5998 : BoxMarginAt BoxTrial.VBox5998.target (floorOfK 4000 5998 BoxTrial.VBox5998.target) :=
  boxMarginAt_mono marginAt_5998 (by decide +kernel)
open private BoxTrial.VBox5999.whole_ok BoxTrial.VBox5999.node_checks BoxTrial.VBox5999.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5999
/-- archive line 5999: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5999 : BoxMarginAt BoxTrial.VBox5999.target (53/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5999.whole_ok BoxTrial.VBox5999.node_checks (by decide +kernel)
theorem marginK_5999 : BoxMarginAt BoxTrial.VBox5999.target (floorOfK 4000 5999 BoxTrial.VBox5999.target) :=
  boxMarginAt_mono marginAt_5999 (by decide +kernel)
open private BoxTrial.VBox6003.whole_ok BoxTrial.VBox6003.node_checks BoxTrial.VBox6003.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6003
/-- archive line 6003: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6003 : BoxMarginAt BoxTrial.VBox6003.target (29/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6003.whole_ok BoxTrial.VBox6003.node_checks (by decide +kernel)
theorem marginK_6003 : BoxMarginAt BoxTrial.VBox6003.target (floorOfK 4000 6003 BoxTrial.VBox6003.target) :=
  boxMarginAt_mono marginAt_6003 (by decide +kernel)
open private BoxTrial.VBox6004.whole_ok BoxTrial.VBox6004.node_checks BoxTrial.VBox6004.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6004
/-- archive line 6004: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6004 : BoxMarginAt BoxTrial.VBox6004.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6004.whole_ok BoxTrial.VBox6004.node_checks (by decide +kernel)
theorem marginK_6004 : BoxMarginAt BoxTrial.VBox6004.target (floorOfK 4000 6004 BoxTrial.VBox6004.target) :=
  boxMarginAt_mono marginAt_6004 (by decide +kernel)
open private BoxTrial.VBox6006.whole_ok BoxTrial.VBox6006.node_checks BoxTrial.VBox6006.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6006
/-- archive line 6006: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6006 : BoxMarginAt BoxTrial.VBox6006.target (3/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6006.whole_ok BoxTrial.VBox6006.node_checks (by decide +kernel)
theorem marginK_6006 : BoxMarginAt BoxTrial.VBox6006.target (floorOfK 4000 6006 BoxTrial.VBox6006.target) :=
  boxMarginAt_mono marginAt_6006 (by decide +kernel)
open private BoxTrial.VBox6010.whole_ok BoxTrial.VBox6010.node_checks BoxTrial.VBox6010.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6010
/-- archive line 6010: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6010 : BoxMarginAt BoxTrial.VBox6010.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6010.whole_ok BoxTrial.VBox6010.node_checks (by decide +kernel)
theorem marginK_6010 : BoxMarginAt BoxTrial.VBox6010.target (floorOfK 4000 6010 BoxTrial.VBox6010.target) :=
  boxMarginAt_mono marginAt_6010 (by decide +kernel)
open private BoxTrial.VBox6011.whole_ok BoxTrial.VBox6011.node_checks BoxTrial.VBox6011.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6011
/-- archive line 6011: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6011 : BoxMarginAt BoxTrial.VBox6011.target (43/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6011.whole_ok BoxTrial.VBox6011.node_checks (by decide +kernel)
theorem marginK_6011 : BoxMarginAt BoxTrial.VBox6011.target (floorOfK 4000 6011 BoxTrial.VBox6011.target) :=
  boxMarginAt_mono marginAt_6011 (by decide +kernel)
open private BoxTrial.VBox6013.whole_ok BoxTrial.VBox6013.node_checks BoxTrial.VBox6013.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6013
/-- archive line 6013: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6013 : BoxMarginAt BoxTrial.VBox6013.target (3/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6013.whole_ok BoxTrial.VBox6013.node_checks (by decide +kernel)
theorem marginK_6013 : BoxMarginAt BoxTrial.VBox6013.target (floorOfK 4000 6013 BoxTrial.VBox6013.target) :=
  boxMarginAt_mono marginAt_6013 (by decide +kernel)
open private BoxTrial.VBox6019.whole_ok BoxTrial.VBox6019.node_checks BoxTrial.VBox6019.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6019
/-- archive line 6019: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6019 : BoxMarginAt BoxTrial.VBox6019.target (9/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6019.whole_ok BoxTrial.VBox6019.node_checks (by decide +kernel)
theorem marginK_6019 : BoxMarginAt BoxTrial.VBox6019.target (floorOfK 4000 6019 BoxTrial.VBox6019.target) :=
  boxMarginAt_mono marginAt_6019 (by decide +kernel)
open private BoxTrial.VBox6020.whole_ok BoxTrial.VBox6020.node_checks BoxTrial.VBox6020.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6020
/-- archive line 6020: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6020 : BoxMarginAt BoxTrial.VBox6020.target (33/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6020.whole_ok BoxTrial.VBox6020.node_checks (by decide +kernel)
theorem marginK_6020 : BoxMarginAt BoxTrial.VBox6020.target (floorOfK 4000 6020 BoxTrial.VBox6020.target) :=
  boxMarginAt_mono marginAt_6020 (by decide +kernel)
open private BoxTrial.VBox6022.whole_ok BoxTrial.VBox6022.node_checks BoxTrial.VBox6022.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6022
/-- archive line 6022: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6022 : BoxMarginAt BoxTrial.VBox6022.target (73/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6022.whole_ok BoxTrial.VBox6022.node_checks (by decide +kernel)
theorem marginK_6022 : BoxMarginAt BoxTrial.VBox6022.target (floorOfK 4000 6022 BoxTrial.VBox6022.target) :=
  boxMarginAt_mono marginAt_6022 (by decide +kernel)
open private BoxTrial.VBox6026.whole_ok BoxTrial.VBox6026.node_checks BoxTrial.VBox6026.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6026
/-- archive line 6026: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6026 : BoxMarginAt BoxTrial.VBox6026.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6026.whole_ok BoxTrial.VBox6026.node_checks (by decide +kernel)
theorem marginK_6026 : BoxMarginAt BoxTrial.VBox6026.target (floorOfK 4000 6026 BoxTrial.VBox6026.target) :=
  boxMarginAt_mono marginAt_6026 (by decide +kernel)
open private BoxTrial.VBox6027.whole_ok BoxTrial.VBox6027.node_checks BoxTrial.VBox6027.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6027
/-- archive line 6027: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6027 : BoxMarginAt BoxTrial.VBox6027.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6027.whole_ok BoxTrial.VBox6027.node_checks (by decide +kernel)
theorem marginK_6027 : BoxMarginAt BoxTrial.VBox6027.target (floorOfK 4000 6027 BoxTrial.VBox6027.target) :=
  boxMarginAt_mono marginAt_6027 (by decide +kernel)
open private BoxTrial.VBox6029.whole_ok BoxTrial.VBox6029.node_checks BoxTrial.VBox6029.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6029
/-- archive line 6029: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6029 : BoxMarginAt BoxTrial.VBox6029.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6029.whole_ok BoxTrial.VBox6029.node_checks (by decide +kernel)
theorem marginK_6029 : BoxMarginAt BoxTrial.VBox6029.target (floorOfK 4000 6029 BoxTrial.VBox6029.target) :=
  boxMarginAt_mono marginAt_6029 (by decide +kernel)
open private BoxTrial.VBox6038.whole_ok BoxTrial.VBox6038.node_checks BoxTrial.VBox6038.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6038
/-- archive line 6038: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6038 : BoxMarginAt BoxTrial.VBox6038.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox6038.whole_ok BoxTrial.VBox6038.node_checks (by decide +kernel)
theorem marginK_6038 : BoxMarginAt BoxTrial.VBox6038.target (floorOfK 4000 6038 BoxTrial.VBox6038.target) :=
  boxMarginAt_mono marginAt_6038 (by decide +kernel)
open private BoxTrial.VBox6039.whole_ok BoxTrial.VBox6039.node_checks BoxTrial.VBox6039.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6039
/-- archive line 6039: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6039 : BoxMarginAt BoxTrial.VBox6039.target (97/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6039.whole_ok BoxTrial.VBox6039.node_checks (by decide +kernel)
theorem marginK_6039 : BoxMarginAt BoxTrial.VBox6039.target (floorOfK 4000 6039 BoxTrial.VBox6039.target) :=
  boxMarginAt_mono marginAt_6039 (by decide +kernel)
open private BoxTrial.VBox6041.whole_ok BoxTrial.VBox6041.node_checks BoxTrial.VBox6041.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6041
/-- archive line 6041: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6041 : BoxMarginAt BoxTrial.VBox6041.target (17/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6041.whole_ok BoxTrial.VBox6041.node_checks (by decide +kernel)
theorem marginK_6041 : BoxMarginAt BoxTrial.VBox6041.target (floorOfK 4000 6041 BoxTrial.VBox6041.target) :=
  boxMarginAt_mono marginAt_6041 (by decide +kernel)
open private BoxTrial.VBox6043.whole_ok BoxTrial.VBox6043.node_checks BoxTrial.VBox6043.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6043
/-- archive line 6043: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6043 : BoxMarginAt BoxTrial.VBox6043.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox6043.whole_ok BoxTrial.VBox6043.node_checks (by decide +kernel)
theorem marginK_6043 : BoxMarginAt BoxTrial.VBox6043.target (floorOfK 4000 6043 BoxTrial.VBox6043.target) :=
  boxMarginAt_mono marginAt_6043 (by decide +kernel)
open private BoxTrial.VBox6044.whole_ok BoxTrial.VBox6044.node_checks BoxTrial.VBox6044.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6044
/-- archive line 6044: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6044 : BoxMarginAt BoxTrial.VBox6044.target (49/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6044.whole_ok BoxTrial.VBox6044.node_checks (by decide +kernel)
theorem marginK_6044 : BoxMarginAt BoxTrial.VBox6044.target (floorOfK 4000 6044 BoxTrial.VBox6044.target) :=
  boxMarginAt_mono marginAt_6044 (by decide +kernel)
open private BoxTrial.VBox6048.whole_ok BoxTrial.VBox6048.node_checks BoxTrial.VBox6048.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6048
/-- archive line 6048: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6048 : BoxMarginAt BoxTrial.VBox6048.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6048.whole_ok BoxTrial.VBox6048.node_checks (by decide +kernel)
theorem marginK_6048 : BoxMarginAt BoxTrial.VBox6048.target (floorOfK 4000 6048 BoxTrial.VBox6048.target) :=
  boxMarginAt_mono marginAt_6048 (by decide +kernel)
open private BoxTrial.VBox6049.whole_ok BoxTrial.VBox6049.node_checks BoxTrial.VBox6049.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6049
/-- archive line 6049: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6049 : BoxMarginAt BoxTrial.VBox6049.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox6049.whole_ok BoxTrial.VBox6049.node_checks (by decide +kernel)
theorem marginK_6049 : BoxMarginAt BoxTrial.VBox6049.target (floorOfK 4000 6049 BoxTrial.VBox6049.target) :=
  boxMarginAt_mono marginAt_6049 (by decide +kernel)
open private BoxTrial.VBox6051.whole_ok BoxTrial.VBox6051.node_checks BoxTrial.VBox6051.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6051
/-- archive line 6051: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6051 : BoxMarginAt BoxTrial.VBox6051.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6051.whole_ok BoxTrial.VBox6051.node_checks (by decide +kernel)
theorem marginK_6051 : BoxMarginAt BoxTrial.VBox6051.target (floorOfK 4000 6051 BoxTrial.VBox6051.target) :=
  boxMarginAt_mono marginAt_6051 (by decide +kernel)
open private BoxTrial.VBox6052.whole_ok BoxTrial.VBox6052.node_checks BoxTrial.VBox6052.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6052
/-- archive line 6052: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6052 : BoxMarginAt BoxTrial.VBox6052.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox6052.whole_ok BoxTrial.VBox6052.node_checks (by decide +kernel)
theorem marginK_6052 : BoxMarginAt BoxTrial.VBox6052.target (floorOfK 4000 6052 BoxTrial.VBox6052.target) :=
  boxMarginAt_mono marginAt_6052 (by decide +kernel)
open private BoxTrial.VBox6055.whole_ok BoxTrial.VBox6055.node_checks BoxTrial.VBox6055.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6055
/-- archive line 6055: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6055 : BoxMarginAt BoxTrial.VBox6055.target (19/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6055.whole_ok BoxTrial.VBox6055.node_checks (by decide +kernel)
theorem marginK_6055 : BoxMarginAt BoxTrial.VBox6055.target (floorOfK 4000 6055 BoxTrial.VBox6055.target) :=
  boxMarginAt_mono marginAt_6055 (by decide +kernel)
open private BoxTrial.VBox6056.whole_ok BoxTrial.VBox6056.node_checks BoxTrial.VBox6056.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6056
/-- archive line 6056: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6056 : BoxMarginAt BoxTrial.VBox6056.target (91/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6056.whole_ok BoxTrial.VBox6056.node_checks (by decide +kernel)
theorem marginK_6056 : BoxMarginAt BoxTrial.VBox6056.target (floorOfK 4000 6056 BoxTrial.VBox6056.target) :=
  boxMarginAt_mono marginAt_6056 (by decide +kernel)
open private BoxTrial.VBox6058.whole_ok BoxTrial.VBox6058.node_checks BoxTrial.VBox6058.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6058
/-- archive line 6058: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6058 : BoxMarginAt BoxTrial.VBox6058.target (19/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6058.whole_ok BoxTrial.VBox6058.node_checks (by decide +kernel)
theorem marginK_6058 : BoxMarginAt BoxTrial.VBox6058.target (floorOfK 4000 6058 BoxTrial.VBox6058.target) :=
  boxMarginAt_mono marginAt_6058 (by decide +kernel)
open private BoxTrial.VBox6059.whole_ok BoxTrial.VBox6059.node_checks BoxTrial.VBox6059.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6059
/-- archive line 6059: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6059 : BoxMarginAt BoxTrial.VBox6059.target (91/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6059.whole_ok BoxTrial.VBox6059.node_checks (by decide +kernel)
theorem marginK_6059 : BoxMarginAt BoxTrial.VBox6059.target (floorOfK 4000 6059 BoxTrial.VBox6059.target) :=
  boxMarginAt_mono marginAt_6059 (by decide +kernel)
open private BoxTrial.VBox6064.whole_ok BoxTrial.VBox6064.node_checks BoxTrial.VBox6064.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6064
/-- archive line 6064: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6064 : BoxMarginAt BoxTrial.VBox6064.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6064.whole_ok BoxTrial.VBox6064.node_checks (by decide +kernel)
theorem marginK_6064 : BoxMarginAt BoxTrial.VBox6064.target (floorOfK 4000 6064 BoxTrial.VBox6064.target) :=
  boxMarginAt_mono marginAt_6064 (by decide +kernel)
open private BoxTrial.VBox6065.whole_ok BoxTrial.VBox6065.node_checks BoxTrial.VBox6065.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6065
/-- archive line 6065: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6065 : BoxMarginAt BoxTrial.VBox6065.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6065.whole_ok BoxTrial.VBox6065.node_checks (by decide +kernel)
theorem marginK_6065 : BoxMarginAt BoxTrial.VBox6065.target (floorOfK 4000 6065 BoxTrial.VBox6065.target) :=
  boxMarginAt_mono marginAt_6065 (by decide +kernel)
open private BoxTrial.VBox6067.whole_ok BoxTrial.VBox6067.node_checks BoxTrial.VBox6067.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6067
/-- archive line 6067: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6067 : BoxMarginAt BoxTrial.VBox6067.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6067.whole_ok BoxTrial.VBox6067.node_checks (by decide +kernel)
theorem marginK_6067 : BoxMarginAt BoxTrial.VBox6067.target (floorOfK 4000 6067 BoxTrial.VBox6067.target) :=
  boxMarginAt_mono marginAt_6067 (by decide +kernel)
open private BoxTrial.VBox6068.whole_ok BoxTrial.VBox6068.node_checks BoxTrial.VBox6068.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6068
/-- archive line 6068: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6068 : BoxMarginAt BoxTrial.VBox6068.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6068.whole_ok BoxTrial.VBox6068.node_checks (by decide +kernel)
theorem marginK_6068 : BoxMarginAt BoxTrial.VBox6068.target (floorOfK 4000 6068 BoxTrial.VBox6068.target) :=
  boxMarginAt_mono marginAt_6068 (by decide +kernel)
open private BoxTrial.VBox6071.whole_ok BoxTrial.VBox6071.node_checks BoxTrial.VBox6071.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6071
/-- archive line 6071: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6071 : BoxMarginAt BoxTrial.VBox6071.target (97/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6071.whole_ok BoxTrial.VBox6071.node_checks (by decide +kernel)
theorem marginK_6071 : BoxMarginAt BoxTrial.VBox6071.target (floorOfK 4000 6071 BoxTrial.VBox6071.target) :=
  boxMarginAt_mono marginAt_6071 (by decide +kernel)
open private BoxTrial.VBox6072.whole_ok BoxTrial.VBox6072.node_checks BoxTrial.VBox6072.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6072
/-- archive line 6072: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6072 : BoxMarginAt BoxTrial.VBox6072.target (47/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6072.whole_ok BoxTrial.VBox6072.node_checks (by decide +kernel)
theorem marginK_6072 : BoxMarginAt BoxTrial.VBox6072.target (floorOfK 4000 6072 BoxTrial.VBox6072.target) :=
  boxMarginAt_mono marginAt_6072 (by decide +kernel)
open private BoxTrial.VBox6074.whole_ok BoxTrial.VBox6074.node_checks BoxTrial.VBox6074.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6074
/-- archive line 6074: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6074 : BoxMarginAt BoxTrial.VBox6074.target (97/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6074.whole_ok BoxTrial.VBox6074.node_checks (by decide +kernel)
theorem marginK_6074 : BoxMarginAt BoxTrial.VBox6074.target (floorOfK 4000 6074 BoxTrial.VBox6074.target) :=
  boxMarginAt_mono marginAt_6074 (by decide +kernel)
open private BoxTrial.VBox6075.whole_ok BoxTrial.VBox6075.node_checks BoxTrial.VBox6075.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6075
/-- archive line 6075: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6075 : BoxMarginAt BoxTrial.VBox6075.target (93/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6075.whole_ok BoxTrial.VBox6075.node_checks (by decide +kernel)
theorem marginK_6075 : BoxMarginAt BoxTrial.VBox6075.target (floorOfK 4000 6075 BoxTrial.VBox6075.target) :=
  boxMarginAt_mono marginAt_6075 (by decide +kernel)
open private BoxTrial.VBox6079.whole_ok BoxTrial.VBox6079.node_checks BoxTrial.VBox6079.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6079
/-- archive line 6079: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6079 : BoxMarginAt BoxTrial.VBox6079.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6079.whole_ok BoxTrial.VBox6079.node_checks (by decide +kernel)
theorem marginK_6079 : BoxMarginAt BoxTrial.VBox6079.target (floorOfK 4000 6079 BoxTrial.VBox6079.target) :=
  boxMarginAt_mono marginAt_6079 (by decide +kernel)
end BoxTrial.VAt_c043
