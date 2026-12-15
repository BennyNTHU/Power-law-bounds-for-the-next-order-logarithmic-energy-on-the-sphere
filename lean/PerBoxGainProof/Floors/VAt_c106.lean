import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17325
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17326
import PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17328
namespace BoxTrial.VAt_c106
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox17325.whole_ok BoxTrial.VBox17325.node_checks BoxTrial.VBox17325.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17325
/-- archive line 17325: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17325 : BoxMarginAt BoxTrial.VBox17325.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17325.whole_ok BoxTrial.VBox17325.node_checks (by decide +kernel)
theorem marginK_17325 : BoxMarginAt BoxTrial.VBox17325.target (floorOfK 4000 17325 BoxTrial.VBox17325.target) :=
  boxMarginAt_mono marginAt_17325 (by decide +kernel)
open private BoxTrial.VBox17326.whole_ok BoxTrial.VBox17326.node_checks BoxTrial.VBox17326.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17326
/-- archive line 17326: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17326 : BoxMarginAt BoxTrial.VBox17326.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17326.whole_ok BoxTrial.VBox17326.node_checks (by decide +kernel)
theorem marginK_17326 : BoxMarginAt BoxTrial.VBox17326.target (floorOfK 4000 17326 BoxTrial.VBox17326.target) :=
  boxMarginAt_mono marginAt_17326 (by decide +kernel)
open private BoxTrial.VBox17328.whole_ok BoxTrial.VBox17328.node_checks BoxTrial.VBox17328.lower from PerBoxGainProof.Enclosures.ValueBoxes.R17.VBox17328
/-- archive line 17328: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_17328 : BoxMarginAt BoxTrial.VBox17328.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox17328.whole_ok BoxTrial.VBox17328.node_checks (by decide +kernel)
theorem marginK_17328 : BoxMarginAt BoxTrial.VBox17328.target (floorOfK 4000 17328 BoxTrial.VBox17328.target) :=
  boxMarginAt_mono marginAt_17328 (by decide +kernel)
end BoxTrial.VAt_c106
