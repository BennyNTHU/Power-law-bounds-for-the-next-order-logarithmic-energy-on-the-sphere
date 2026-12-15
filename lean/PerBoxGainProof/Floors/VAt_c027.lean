import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3844
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3848
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3849
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3854
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3858
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3859
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3861
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3862
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3865
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3867
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3868
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3871
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3872
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3874
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3875
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3888
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3899
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3905
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3906
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3908
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3909
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3915
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3921
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3922
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3924
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3925
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3930
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3934
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3935
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3937
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3938
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3942
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3945
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3946
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3949
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3950
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3952
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3953
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3959
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3960
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3962
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3963
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3967
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3970
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3971
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3974
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3975
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3977
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3978
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3982
namespace BoxTrial.VAt_c027
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox3844.whole_ok BoxTrial.VBox3844.node_checks BoxTrial.VBox3844.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3844
/-- archive line 3844: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3844 : BoxMarginAt BoxTrial.VBox3844.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3844.whole_ok BoxTrial.VBox3844.node_checks (by decide +kernel)
theorem marginK_3844 : BoxMarginAt BoxTrial.VBox3844.target (floorOfK 4000 3844 BoxTrial.VBox3844.target) :=
  boxMarginAt_mono marginAt_3844 (by decide +kernel)
open private BoxTrial.VBox3848.whole_ok BoxTrial.VBox3848.node_checks BoxTrial.VBox3848.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3848
/-- archive line 3848: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3848 : BoxMarginAt BoxTrial.VBox3848.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox3848.whole_ok BoxTrial.VBox3848.node_checks (by decide +kernel)
theorem marginK_3848 : BoxMarginAt BoxTrial.VBox3848.target (floorOfK 4000 3848 BoxTrial.VBox3848.target) :=
  boxMarginAt_mono marginAt_3848 (by decide +kernel)
open private BoxTrial.VBox3849.whole_ok BoxTrial.VBox3849.node_checks BoxTrial.VBox3849.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3849
/-- archive line 3849: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3849 : BoxMarginAt BoxTrial.VBox3849.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3849.whole_ok BoxTrial.VBox3849.node_checks (by decide +kernel)
theorem marginK_3849 : BoxMarginAt BoxTrial.VBox3849.target (floorOfK 4000 3849 BoxTrial.VBox3849.target) :=
  boxMarginAt_mono marginAt_3849 (by decide +kernel)
open private BoxTrial.VBox3854.whole_ok BoxTrial.VBox3854.node_checks BoxTrial.VBox3854.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3854
/-- archive line 3854: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3854 : BoxMarginAt BoxTrial.VBox3854.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3854.whole_ok BoxTrial.VBox3854.node_checks (by decide +kernel)
theorem marginK_3854 : BoxMarginAt BoxTrial.VBox3854.target (floorOfK 4000 3854 BoxTrial.VBox3854.target) :=
  boxMarginAt_mono marginAt_3854 (by decide +kernel)
open private BoxTrial.VBox3858.whole_ok BoxTrial.VBox3858.node_checks BoxTrial.VBox3858.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3858
/-- archive line 3858: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3858 : BoxMarginAt BoxTrial.VBox3858.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3858.whole_ok BoxTrial.VBox3858.node_checks (by decide +kernel)
theorem marginK_3858 : BoxMarginAt BoxTrial.VBox3858.target (floorOfK 4000 3858 BoxTrial.VBox3858.target) :=
  boxMarginAt_mono marginAt_3858 (by decide +kernel)
open private BoxTrial.VBox3859.whole_ok BoxTrial.VBox3859.node_checks BoxTrial.VBox3859.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3859
/-- archive line 3859: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3859 : BoxMarginAt BoxTrial.VBox3859.target (31/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3859.whole_ok BoxTrial.VBox3859.node_checks (by decide +kernel)
theorem marginK_3859 : BoxMarginAt BoxTrial.VBox3859.target (floorOfK 4000 3859 BoxTrial.VBox3859.target) :=
  boxMarginAt_mono marginAt_3859 (by decide +kernel)
open private BoxTrial.VBox3861.whole_ok BoxTrial.VBox3861.node_checks BoxTrial.VBox3861.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3861
/-- archive line 3861: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3861 : BoxMarginAt BoxTrial.VBox3861.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3861.whole_ok BoxTrial.VBox3861.node_checks (by decide +kernel)
theorem marginK_3861 : BoxMarginAt BoxTrial.VBox3861.target (floorOfK 4000 3861 BoxTrial.VBox3861.target) :=
  boxMarginAt_mono marginAt_3861 (by decide +kernel)
open private BoxTrial.VBox3862.whole_ok BoxTrial.VBox3862.node_checks BoxTrial.VBox3862.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3862
/-- archive line 3862: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3862 : BoxMarginAt BoxTrial.VBox3862.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3862.whole_ok BoxTrial.VBox3862.node_checks (by decide +kernel)
theorem marginK_3862 : BoxMarginAt BoxTrial.VBox3862.target (floorOfK 4000 3862 BoxTrial.VBox3862.target) :=
  boxMarginAt_mono marginAt_3862 (by decide +kernel)
open private BoxTrial.VBox3865.whole_ok BoxTrial.VBox3865.node_checks BoxTrial.VBox3865.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3865
/-- archive line 3865: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3865 : BoxMarginAt BoxTrial.VBox3865.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3865.whole_ok BoxTrial.VBox3865.node_checks (by decide +kernel)
theorem marginK_3865 : BoxMarginAt BoxTrial.VBox3865.target (floorOfK 4000 3865 BoxTrial.VBox3865.target) :=
  boxMarginAt_mono marginAt_3865 (by decide +kernel)
open private BoxTrial.VBox3867.whole_ok BoxTrial.VBox3867.node_checks BoxTrial.VBox3867.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3867
/-- archive line 3867: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3867 : BoxMarginAt BoxTrial.VBox3867.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3867.whole_ok BoxTrial.VBox3867.node_checks (by decide +kernel)
theorem marginK_3867 : BoxMarginAt BoxTrial.VBox3867.target (floorOfK 4000 3867 BoxTrial.VBox3867.target) :=
  boxMarginAt_mono marginAt_3867 (by decide +kernel)
open private BoxTrial.VBox3868.whole_ok BoxTrial.VBox3868.node_checks BoxTrial.VBox3868.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3868
/-- archive line 3868: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3868 : BoxMarginAt BoxTrial.VBox3868.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3868.whole_ok BoxTrial.VBox3868.node_checks (by decide +kernel)
theorem marginK_3868 : BoxMarginAt BoxTrial.VBox3868.target (floorOfK 4000 3868 BoxTrial.VBox3868.target) :=
  boxMarginAt_mono marginAt_3868 (by decide +kernel)
open private BoxTrial.VBox3871.whole_ok BoxTrial.VBox3871.node_checks BoxTrial.VBox3871.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3871
/-- archive line 3871: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3871 : BoxMarginAt BoxTrial.VBox3871.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox3871.whole_ok BoxTrial.VBox3871.node_checks (by decide +kernel)
theorem marginK_3871 : BoxMarginAt BoxTrial.VBox3871.target (floorOfK 4000 3871 BoxTrial.VBox3871.target) :=
  boxMarginAt_mono marginAt_3871 (by decide +kernel)
open private BoxTrial.VBox3872.whole_ok BoxTrial.VBox3872.node_checks BoxTrial.VBox3872.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3872
/-- archive line 3872: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3872 : BoxMarginAt BoxTrial.VBox3872.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3872.whole_ok BoxTrial.VBox3872.node_checks (by decide +kernel)
theorem marginK_3872 : BoxMarginAt BoxTrial.VBox3872.target (floorOfK 4000 3872 BoxTrial.VBox3872.target) :=
  boxMarginAt_mono marginAt_3872 (by decide +kernel)
open private BoxTrial.VBox3874.whole_ok BoxTrial.VBox3874.node_checks BoxTrial.VBox3874.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3874
/-- archive line 3874: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3874 : BoxMarginAt BoxTrial.VBox3874.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3874.whole_ok BoxTrial.VBox3874.node_checks (by decide +kernel)
theorem marginK_3874 : BoxMarginAt BoxTrial.VBox3874.target (floorOfK 4000 3874 BoxTrial.VBox3874.target) :=
  boxMarginAt_mono marginAt_3874 (by decide +kernel)
open private BoxTrial.VBox3875.whole_ok BoxTrial.VBox3875.node_checks BoxTrial.VBox3875.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3875
/-- archive line 3875: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3875 : BoxMarginAt BoxTrial.VBox3875.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3875.whole_ok BoxTrial.VBox3875.node_checks (by decide +kernel)
theorem marginK_3875 : BoxMarginAt BoxTrial.VBox3875.target (floorOfK 4000 3875 BoxTrial.VBox3875.target) :=
  boxMarginAt_mono marginAt_3875 (by decide +kernel)
open private BoxTrial.VBox3888.whole_ok BoxTrial.VBox3888.node_checks BoxTrial.VBox3888.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3888
/-- archive line 3888: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3888 : BoxMarginAt BoxTrial.VBox3888.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3888.whole_ok BoxTrial.VBox3888.node_checks (by decide +kernel)
theorem marginK_3888 : BoxMarginAt BoxTrial.VBox3888.target (floorOfK 4000 3888 BoxTrial.VBox3888.target) :=
  boxMarginAt_mono marginAt_3888 (by decide +kernel)
open private BoxTrial.VBox3899.whole_ok BoxTrial.VBox3899.node_checks BoxTrial.VBox3899.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3899
/-- archive line 3899: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3899 : BoxMarginAt BoxTrial.VBox3899.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3899.whole_ok BoxTrial.VBox3899.node_checks (by decide +kernel)
theorem marginK_3899 : BoxMarginAt BoxTrial.VBox3899.target (floorOfK 4000 3899 BoxTrial.VBox3899.target) :=
  boxMarginAt_mono marginAt_3899 (by decide +kernel)
open private BoxTrial.VBox3905.whole_ok BoxTrial.VBox3905.node_checks BoxTrial.VBox3905.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3905
/-- archive line 3905: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3905 : BoxMarginAt BoxTrial.VBox3905.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3905.whole_ok BoxTrial.VBox3905.node_checks (by decide +kernel)
theorem marginK_3905 : BoxMarginAt BoxTrial.VBox3905.target (floorOfK 4000 3905 BoxTrial.VBox3905.target) :=
  boxMarginAt_mono marginAt_3905 (by decide +kernel)
open private BoxTrial.VBox3906.whole_ok BoxTrial.VBox3906.node_checks BoxTrial.VBox3906.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3906
/-- archive line 3906: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3906 : BoxMarginAt BoxTrial.VBox3906.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3906.whole_ok BoxTrial.VBox3906.node_checks (by decide +kernel)
theorem marginK_3906 : BoxMarginAt BoxTrial.VBox3906.target (floorOfK 4000 3906 BoxTrial.VBox3906.target) :=
  boxMarginAt_mono marginAt_3906 (by decide +kernel)
open private BoxTrial.VBox3908.whole_ok BoxTrial.VBox3908.node_checks BoxTrial.VBox3908.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3908
/-- archive line 3908: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3908 : BoxMarginAt BoxTrial.VBox3908.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3908.whole_ok BoxTrial.VBox3908.node_checks (by decide +kernel)
theorem marginK_3908 : BoxMarginAt BoxTrial.VBox3908.target (floorOfK 4000 3908 BoxTrial.VBox3908.target) :=
  boxMarginAt_mono marginAt_3908 (by decide +kernel)
open private BoxTrial.VBox3909.whole_ok BoxTrial.VBox3909.node_checks BoxTrial.VBox3909.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3909
/-- archive line 3909: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3909 : BoxMarginAt BoxTrial.VBox3909.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3909.whole_ok BoxTrial.VBox3909.node_checks (by decide +kernel)
theorem marginK_3909 : BoxMarginAt BoxTrial.VBox3909.target (floorOfK 4000 3909 BoxTrial.VBox3909.target) :=
  boxMarginAt_mono marginAt_3909 (by decide +kernel)
open private BoxTrial.VBox3915.whole_ok BoxTrial.VBox3915.node_checks BoxTrial.VBox3915.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3915
/-- archive line 3915: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3915 : BoxMarginAt BoxTrial.VBox3915.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3915.whole_ok BoxTrial.VBox3915.node_checks (by decide +kernel)
theorem marginK_3915 : BoxMarginAt BoxTrial.VBox3915.target (floorOfK 4000 3915 BoxTrial.VBox3915.target) :=
  boxMarginAt_mono marginAt_3915 (by decide +kernel)
open private BoxTrial.VBox3921.whole_ok BoxTrial.VBox3921.node_checks BoxTrial.VBox3921.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3921
/-- archive line 3921: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3921 : BoxMarginAt BoxTrial.VBox3921.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3921.whole_ok BoxTrial.VBox3921.node_checks (by decide +kernel)
theorem marginK_3921 : BoxMarginAt BoxTrial.VBox3921.target (floorOfK 4000 3921 BoxTrial.VBox3921.target) :=
  boxMarginAt_mono marginAt_3921 (by decide +kernel)
open private BoxTrial.VBox3922.whole_ok BoxTrial.VBox3922.node_checks BoxTrial.VBox3922.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3922
/-- archive line 3922: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3922 : BoxMarginAt BoxTrial.VBox3922.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3922.whole_ok BoxTrial.VBox3922.node_checks (by decide +kernel)
theorem marginK_3922 : BoxMarginAt BoxTrial.VBox3922.target (floorOfK 4000 3922 BoxTrial.VBox3922.target) :=
  boxMarginAt_mono marginAt_3922 (by decide +kernel)
open private BoxTrial.VBox3924.whole_ok BoxTrial.VBox3924.node_checks BoxTrial.VBox3924.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3924
/-- archive line 3924: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3924 : BoxMarginAt BoxTrial.VBox3924.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3924.whole_ok BoxTrial.VBox3924.node_checks (by decide +kernel)
theorem marginK_3924 : BoxMarginAt BoxTrial.VBox3924.target (floorOfK 4000 3924 BoxTrial.VBox3924.target) :=
  boxMarginAt_mono marginAt_3924 (by decide +kernel)
open private BoxTrial.VBox3925.whole_ok BoxTrial.VBox3925.node_checks BoxTrial.VBox3925.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3925
/-- archive line 3925: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3925 : BoxMarginAt BoxTrial.VBox3925.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3925.whole_ok BoxTrial.VBox3925.node_checks (by decide +kernel)
theorem marginK_3925 : BoxMarginAt BoxTrial.VBox3925.target (floorOfK 4000 3925 BoxTrial.VBox3925.target) :=
  boxMarginAt_mono marginAt_3925 (by decide +kernel)
open private BoxTrial.VBox3930.whole_ok BoxTrial.VBox3930.node_checks BoxTrial.VBox3930.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3930
/-- archive line 3930: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3930 : BoxMarginAt BoxTrial.VBox3930.target (3/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3930.whole_ok BoxTrial.VBox3930.node_checks (by decide +kernel)
theorem marginK_3930 : BoxMarginAt BoxTrial.VBox3930.target (floorOfK 4000 3930 BoxTrial.VBox3930.target) :=
  boxMarginAt_mono marginAt_3930 (by decide +kernel)
open private BoxTrial.VBox3934.whole_ok BoxTrial.VBox3934.node_checks BoxTrial.VBox3934.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3934
/-- archive line 3934: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3934 : BoxMarginAt BoxTrial.VBox3934.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox3934.whole_ok BoxTrial.VBox3934.node_checks (by decide +kernel)
theorem marginK_3934 : BoxMarginAt BoxTrial.VBox3934.target (floorOfK 4000 3934 BoxTrial.VBox3934.target) :=
  boxMarginAt_mono marginAt_3934 (by decide +kernel)
open private BoxTrial.VBox3935.whole_ok BoxTrial.VBox3935.node_checks BoxTrial.VBox3935.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3935
/-- archive line 3935: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3935 : BoxMarginAt BoxTrial.VBox3935.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3935.whole_ok BoxTrial.VBox3935.node_checks (by decide +kernel)
theorem marginK_3935 : BoxMarginAt BoxTrial.VBox3935.target (floorOfK 4000 3935 BoxTrial.VBox3935.target) :=
  boxMarginAt_mono marginAt_3935 (by decide +kernel)
open private BoxTrial.VBox3937.whole_ok BoxTrial.VBox3937.node_checks BoxTrial.VBox3937.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3937
/-- archive line 3937: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3937 : BoxMarginAt BoxTrial.VBox3937.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3937.whole_ok BoxTrial.VBox3937.node_checks (by decide +kernel)
theorem marginK_3937 : BoxMarginAt BoxTrial.VBox3937.target (floorOfK 4000 3937 BoxTrial.VBox3937.target) :=
  boxMarginAt_mono marginAt_3937 (by decide +kernel)
open private BoxTrial.VBox3938.whole_ok BoxTrial.VBox3938.node_checks BoxTrial.VBox3938.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3938
/-- archive line 3938: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3938 : BoxMarginAt BoxTrial.VBox3938.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3938.whole_ok BoxTrial.VBox3938.node_checks (by decide +kernel)
theorem marginK_3938 : BoxMarginAt BoxTrial.VBox3938.target (floorOfK 4000 3938 BoxTrial.VBox3938.target) :=
  boxMarginAt_mono marginAt_3938 (by decide +kernel)
open private BoxTrial.VBox3942.whole_ok BoxTrial.VBox3942.node_checks BoxTrial.VBox3942.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3942
/-- archive line 3942: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3942 : BoxMarginAt BoxTrial.VBox3942.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3942.whole_ok BoxTrial.VBox3942.node_checks (by decide +kernel)
theorem marginK_3942 : BoxMarginAt BoxTrial.VBox3942.target (floorOfK 4000 3942 BoxTrial.VBox3942.target) :=
  boxMarginAt_mono marginAt_3942 (by decide +kernel)
open private BoxTrial.VBox3945.whole_ok BoxTrial.VBox3945.node_checks BoxTrial.VBox3945.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3945
/-- archive line 3945: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3945 : BoxMarginAt BoxTrial.VBox3945.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3945.whole_ok BoxTrial.VBox3945.node_checks (by decide +kernel)
theorem marginK_3945 : BoxMarginAt BoxTrial.VBox3945.target (floorOfK 4000 3945 BoxTrial.VBox3945.target) :=
  boxMarginAt_mono marginAt_3945 (by decide +kernel)
open private BoxTrial.VBox3946.whole_ok BoxTrial.VBox3946.node_checks BoxTrial.VBox3946.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3946
/-- archive line 3946: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3946 : BoxMarginAt BoxTrial.VBox3946.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3946.whole_ok BoxTrial.VBox3946.node_checks (by decide +kernel)
theorem marginK_3946 : BoxMarginAt BoxTrial.VBox3946.target (floorOfK 4000 3946 BoxTrial.VBox3946.target) :=
  boxMarginAt_mono marginAt_3946 (by decide +kernel)
open private BoxTrial.VBox3949.whole_ok BoxTrial.VBox3949.node_checks BoxTrial.VBox3949.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3949
/-- archive line 3949: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3949 : BoxMarginAt BoxTrial.VBox3949.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3949.whole_ok BoxTrial.VBox3949.node_checks (by decide +kernel)
theorem marginK_3949 : BoxMarginAt BoxTrial.VBox3949.target (floorOfK 4000 3949 BoxTrial.VBox3949.target) :=
  boxMarginAt_mono marginAt_3949 (by decide +kernel)
open private BoxTrial.VBox3950.whole_ok BoxTrial.VBox3950.node_checks BoxTrial.VBox3950.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3950
/-- archive line 3950: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3950 : BoxMarginAt BoxTrial.VBox3950.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3950.whole_ok BoxTrial.VBox3950.node_checks (by decide +kernel)
theorem marginK_3950 : BoxMarginAt BoxTrial.VBox3950.target (floorOfK 4000 3950 BoxTrial.VBox3950.target) :=
  boxMarginAt_mono marginAt_3950 (by decide +kernel)
open private BoxTrial.VBox3952.whole_ok BoxTrial.VBox3952.node_checks BoxTrial.VBox3952.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3952
/-- archive line 3952: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3952 : BoxMarginAt BoxTrial.VBox3952.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3952.whole_ok BoxTrial.VBox3952.node_checks (by decide +kernel)
theorem marginK_3952 : BoxMarginAt BoxTrial.VBox3952.target (floorOfK 4000 3952 BoxTrial.VBox3952.target) :=
  boxMarginAt_mono marginAt_3952 (by decide +kernel)
open private BoxTrial.VBox3953.whole_ok BoxTrial.VBox3953.node_checks BoxTrial.VBox3953.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3953
/-- archive line 3953: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3953 : BoxMarginAt BoxTrial.VBox3953.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3953.whole_ok BoxTrial.VBox3953.node_checks (by decide +kernel)
theorem marginK_3953 : BoxMarginAt BoxTrial.VBox3953.target (floorOfK 4000 3953 BoxTrial.VBox3953.target) :=
  boxMarginAt_mono marginAt_3953 (by decide +kernel)
open private BoxTrial.VBox3959.whole_ok BoxTrial.VBox3959.node_checks BoxTrial.VBox3959.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3959
/-- archive line 3959: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3959 : BoxMarginAt BoxTrial.VBox3959.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3959.whole_ok BoxTrial.VBox3959.node_checks (by decide +kernel)
theorem marginK_3959 : BoxMarginAt BoxTrial.VBox3959.target (floorOfK 4000 3959 BoxTrial.VBox3959.target) :=
  boxMarginAt_mono marginAt_3959 (by decide +kernel)
open private BoxTrial.VBox3960.whole_ok BoxTrial.VBox3960.node_checks BoxTrial.VBox3960.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3960
/-- archive line 3960: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3960 : BoxMarginAt BoxTrial.VBox3960.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3960.whole_ok BoxTrial.VBox3960.node_checks (by decide +kernel)
theorem marginK_3960 : BoxMarginAt BoxTrial.VBox3960.target (floorOfK 4000 3960 BoxTrial.VBox3960.target) :=
  boxMarginAt_mono marginAt_3960 (by decide +kernel)
open private BoxTrial.VBox3962.whole_ok BoxTrial.VBox3962.node_checks BoxTrial.VBox3962.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3962
/-- archive line 3962: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3962 : BoxMarginAt BoxTrial.VBox3962.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3962.whole_ok BoxTrial.VBox3962.node_checks (by decide +kernel)
theorem marginK_3962 : BoxMarginAt BoxTrial.VBox3962.target (floorOfK 4000 3962 BoxTrial.VBox3962.target) :=
  boxMarginAt_mono marginAt_3962 (by decide +kernel)
open private BoxTrial.VBox3963.whole_ok BoxTrial.VBox3963.node_checks BoxTrial.VBox3963.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3963
/-- archive line 3963: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3963 : BoxMarginAt BoxTrial.VBox3963.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3963.whole_ok BoxTrial.VBox3963.node_checks (by decide +kernel)
theorem marginK_3963 : BoxMarginAt BoxTrial.VBox3963.target (floorOfK 4000 3963 BoxTrial.VBox3963.target) :=
  boxMarginAt_mono marginAt_3963 (by decide +kernel)
open private BoxTrial.VBox3967.whole_ok BoxTrial.VBox3967.node_checks BoxTrial.VBox3967.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3967
/-- archive line 3967: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3967 : BoxMarginAt BoxTrial.VBox3967.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3967.whole_ok BoxTrial.VBox3967.node_checks (by decide +kernel)
theorem marginK_3967 : BoxMarginAt BoxTrial.VBox3967.target (floorOfK 4000 3967 BoxTrial.VBox3967.target) :=
  boxMarginAt_mono marginAt_3967 (by decide +kernel)
open private BoxTrial.VBox3970.whole_ok BoxTrial.VBox3970.node_checks BoxTrial.VBox3970.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3970
/-- archive line 3970: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3970 : BoxMarginAt BoxTrial.VBox3970.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3970.whole_ok BoxTrial.VBox3970.node_checks (by decide +kernel)
theorem marginK_3970 : BoxMarginAt BoxTrial.VBox3970.target (floorOfK 4000 3970 BoxTrial.VBox3970.target) :=
  boxMarginAt_mono marginAt_3970 (by decide +kernel)
open private BoxTrial.VBox3971.whole_ok BoxTrial.VBox3971.node_checks BoxTrial.VBox3971.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3971
/-- archive line 3971: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3971 : BoxMarginAt BoxTrial.VBox3971.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3971.whole_ok BoxTrial.VBox3971.node_checks (by decide +kernel)
theorem marginK_3971 : BoxMarginAt BoxTrial.VBox3971.target (floorOfK 4000 3971 BoxTrial.VBox3971.target) :=
  boxMarginAt_mono marginAt_3971 (by decide +kernel)
open private BoxTrial.VBox3974.whole_ok BoxTrial.VBox3974.node_checks BoxTrial.VBox3974.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3974
/-- archive line 3974: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3974 : BoxMarginAt BoxTrial.VBox3974.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox3974.whole_ok BoxTrial.VBox3974.node_checks (by decide +kernel)
theorem marginK_3974 : BoxMarginAt BoxTrial.VBox3974.target (floorOfK 4000 3974 BoxTrial.VBox3974.target) :=
  boxMarginAt_mono marginAt_3974 (by decide +kernel)
open private BoxTrial.VBox3975.whole_ok BoxTrial.VBox3975.node_checks BoxTrial.VBox3975.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3975
/-- archive line 3975: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3975 : BoxMarginAt BoxTrial.VBox3975.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3975.whole_ok BoxTrial.VBox3975.node_checks (by decide +kernel)
theorem marginK_3975 : BoxMarginAt BoxTrial.VBox3975.target (floorOfK 4000 3975 BoxTrial.VBox3975.target) :=
  boxMarginAt_mono marginAt_3975 (by decide +kernel)
open private BoxTrial.VBox3977.whole_ok BoxTrial.VBox3977.node_checks BoxTrial.VBox3977.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3977
/-- archive line 3977: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3977 : BoxMarginAt BoxTrial.VBox3977.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3977.whole_ok BoxTrial.VBox3977.node_checks (by decide +kernel)
theorem marginK_3977 : BoxMarginAt BoxTrial.VBox3977.target (floorOfK 4000 3977 BoxTrial.VBox3977.target) :=
  boxMarginAt_mono marginAt_3977 (by decide +kernel)
open private BoxTrial.VBox3978.whole_ok BoxTrial.VBox3978.node_checks BoxTrial.VBox3978.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3978
/-- archive line 3978: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3978 : BoxMarginAt BoxTrial.VBox3978.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3978.whole_ok BoxTrial.VBox3978.node_checks (by decide +kernel)
theorem marginK_3978 : BoxMarginAt BoxTrial.VBox3978.target (floorOfK 4000 3978 BoxTrial.VBox3978.target) :=
  boxMarginAt_mono marginAt_3978 (by decide +kernel)
open private BoxTrial.VBox3982.whole_ok BoxTrial.VBox3982.node_checks BoxTrial.VBox3982.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3982
/-- archive line 3982: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3982 : BoxMarginAt BoxTrial.VBox3982.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3982.whole_ok BoxTrial.VBox3982.node_checks (by decide +kernel)
theorem marginK_3982 : BoxMarginAt BoxTrial.VBox3982.target (floorOfK 4000 3982 BoxTrial.VBox3982.target) :=
  boxMarginAt_mono marginAt_3982 (by decide +kernel)
end BoxTrial.VAt_c027
