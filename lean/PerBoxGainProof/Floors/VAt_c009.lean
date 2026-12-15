import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1263
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1265
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1269
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1270
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1272
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1283
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1284
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1286
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1288
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1289
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1292
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1293
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1296
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1297
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1300
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1303
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1309
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1310
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1316
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1317
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1326
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1327
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1329
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1337
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1340
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1350
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1351
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1354
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1355
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1359
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1360
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1363
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1364
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1382
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1387
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1389
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1390
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1396
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1399
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1402
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1408
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1420
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1424
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1425
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1428
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1432
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1435
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1441
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1447
import PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1464
namespace BoxTrial.VAt_c009
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox1263.whole_ok BoxTrial.VBox1263.node_checks BoxTrial.VBox1263.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1263
/-- archive line 1263: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1263 : BoxMarginAt BoxTrial.VBox1263.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1263.whole_ok BoxTrial.VBox1263.node_checks (by decide +kernel)
theorem marginK_1263 : BoxMarginAt BoxTrial.VBox1263.target (floorOfK 4000 1263 BoxTrial.VBox1263.target) :=
  boxMarginAt_mono marginAt_1263 (by decide +kernel)
open private BoxTrial.VBox1265.whole_ok BoxTrial.VBox1265.node_checks BoxTrial.VBox1265.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1265
/-- archive line 1265: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1265 : BoxMarginAt BoxTrial.VBox1265.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1265.whole_ok BoxTrial.VBox1265.node_checks (by decide +kernel)
theorem marginK_1265 : BoxMarginAt BoxTrial.VBox1265.target (floorOfK 4000 1265 BoxTrial.VBox1265.target) :=
  boxMarginAt_mono marginAt_1265 (by decide +kernel)
open private BoxTrial.VBox1269.whole_ok BoxTrial.VBox1269.node_checks BoxTrial.VBox1269.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1269
/-- archive line 1269: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1269 : BoxMarginAt BoxTrial.VBox1269.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1269.whole_ok BoxTrial.VBox1269.node_checks (by decide +kernel)
theorem marginK_1269 : BoxMarginAt BoxTrial.VBox1269.target (floorOfK 4000 1269 BoxTrial.VBox1269.target) :=
  boxMarginAt_mono marginAt_1269 (by decide +kernel)
open private BoxTrial.VBox1270.whole_ok BoxTrial.VBox1270.node_checks BoxTrial.VBox1270.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1270
/-- archive line 1270: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1270 : BoxMarginAt BoxTrial.VBox1270.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1270.whole_ok BoxTrial.VBox1270.node_checks (by decide +kernel)
theorem marginK_1270 : BoxMarginAt BoxTrial.VBox1270.target (floorOfK 4000 1270 BoxTrial.VBox1270.target) :=
  boxMarginAt_mono marginAt_1270 (by decide +kernel)
open private BoxTrial.VBox1272.whole_ok BoxTrial.VBox1272.node_checks BoxTrial.VBox1272.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1272
/-- archive line 1272: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1272 : BoxMarginAt BoxTrial.VBox1272.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1272.whole_ok BoxTrial.VBox1272.node_checks (by decide +kernel)
theorem marginK_1272 : BoxMarginAt BoxTrial.VBox1272.target (floorOfK 4000 1272 BoxTrial.VBox1272.target) :=
  boxMarginAt_mono marginAt_1272 (by decide +kernel)
open private BoxTrial.VBox1283.whole_ok BoxTrial.VBox1283.node_checks BoxTrial.VBox1283.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1283
/-- archive line 1283: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1283 : BoxMarginAt BoxTrial.VBox1283.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox1283.whole_ok BoxTrial.VBox1283.node_checks (by decide +kernel)
theorem marginK_1283 : BoxMarginAt BoxTrial.VBox1283.target (floorOfK 4000 1283 BoxTrial.VBox1283.target) :=
  boxMarginAt_mono marginAt_1283 (by decide +kernel)
open private BoxTrial.VBox1284.whole_ok BoxTrial.VBox1284.node_checks BoxTrial.VBox1284.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1284
/-- archive line 1284: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1284 : BoxMarginAt BoxTrial.VBox1284.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1284.whole_ok BoxTrial.VBox1284.node_checks (by decide +kernel)
theorem marginK_1284 : BoxMarginAt BoxTrial.VBox1284.target (floorOfK 4000 1284 BoxTrial.VBox1284.target) :=
  boxMarginAt_mono marginAt_1284 (by decide +kernel)
open private BoxTrial.VBox1286.whole_ok BoxTrial.VBox1286.node_checks BoxTrial.VBox1286.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1286
/-- archive line 1286: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1286 : BoxMarginAt BoxTrial.VBox1286.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1286.whole_ok BoxTrial.VBox1286.node_checks (by decide +kernel)
theorem marginK_1286 : BoxMarginAt BoxTrial.VBox1286.target (floorOfK 4000 1286 BoxTrial.VBox1286.target) :=
  boxMarginAt_mono marginAt_1286 (by decide +kernel)
open private BoxTrial.VBox1288.whole_ok BoxTrial.VBox1288.node_checks BoxTrial.VBox1288.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1288
/-- archive line 1288: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1288 : BoxMarginAt BoxTrial.VBox1288.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1288.whole_ok BoxTrial.VBox1288.node_checks (by decide +kernel)
theorem marginK_1288 : BoxMarginAt BoxTrial.VBox1288.target (floorOfK 4000 1288 BoxTrial.VBox1288.target) :=
  boxMarginAt_mono marginAt_1288 (by decide +kernel)
open private BoxTrial.VBox1289.whole_ok BoxTrial.VBox1289.node_checks BoxTrial.VBox1289.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1289
/-- archive line 1289: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1289 : BoxMarginAt BoxTrial.VBox1289.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1289.whole_ok BoxTrial.VBox1289.node_checks (by decide +kernel)
theorem marginK_1289 : BoxMarginAt BoxTrial.VBox1289.target (floorOfK 4000 1289 BoxTrial.VBox1289.target) :=
  boxMarginAt_mono marginAt_1289 (by decide +kernel)
open private BoxTrial.VBox1292.whole_ok BoxTrial.VBox1292.node_checks BoxTrial.VBox1292.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1292
/-- archive line 1292: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1292 : BoxMarginAt BoxTrial.VBox1292.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1292.whole_ok BoxTrial.VBox1292.node_checks (by decide +kernel)
theorem marginK_1292 : BoxMarginAt BoxTrial.VBox1292.target (floorOfK 4000 1292 BoxTrial.VBox1292.target) :=
  boxMarginAt_mono marginAt_1292 (by decide +kernel)
open private BoxTrial.VBox1293.whole_ok BoxTrial.VBox1293.node_checks BoxTrial.VBox1293.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1293
/-- archive line 1293: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1293 : BoxMarginAt BoxTrial.VBox1293.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1293.whole_ok BoxTrial.VBox1293.node_checks (by decide +kernel)
theorem marginK_1293 : BoxMarginAt BoxTrial.VBox1293.target (floorOfK 4000 1293 BoxTrial.VBox1293.target) :=
  boxMarginAt_mono marginAt_1293 (by decide +kernel)
open private BoxTrial.VBox1296.whole_ok BoxTrial.VBox1296.node_checks BoxTrial.VBox1296.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1296
/-- archive line 1296: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1296 : BoxMarginAt BoxTrial.VBox1296.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1296.whole_ok BoxTrial.VBox1296.node_checks (by decide +kernel)
theorem marginK_1296 : BoxMarginAt BoxTrial.VBox1296.target (floorOfK 4000 1296 BoxTrial.VBox1296.target) :=
  boxMarginAt_mono marginAt_1296 (by decide +kernel)
open private BoxTrial.VBox1297.whole_ok BoxTrial.VBox1297.node_checks BoxTrial.VBox1297.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1297
/-- archive line 1297: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1297 : BoxMarginAt BoxTrial.VBox1297.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1297.whole_ok BoxTrial.VBox1297.node_checks (by decide +kernel)
theorem marginK_1297 : BoxMarginAt BoxTrial.VBox1297.target (floorOfK 4000 1297 BoxTrial.VBox1297.target) :=
  boxMarginAt_mono marginAt_1297 (by decide +kernel)
open private BoxTrial.VBox1300.whole_ok BoxTrial.VBox1300.node_checks BoxTrial.VBox1300.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1300
/-- archive line 1300: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1300 : BoxMarginAt BoxTrial.VBox1300.target (4/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1300.whole_ok BoxTrial.VBox1300.node_checks (by decide +kernel)
theorem marginK_1300 : BoxMarginAt BoxTrial.VBox1300.target (floorOfK 4000 1300 BoxTrial.VBox1300.target) :=
  boxMarginAt_mono marginAt_1300 (by decide +kernel)
open private BoxTrial.VBox1303.whole_ok BoxTrial.VBox1303.node_checks BoxTrial.VBox1303.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1303
/-- archive line 1303: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1303 : BoxMarginAt BoxTrial.VBox1303.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1303.whole_ok BoxTrial.VBox1303.node_checks (by decide +kernel)
theorem marginK_1303 : BoxMarginAt BoxTrial.VBox1303.target (floorOfK 4000 1303 BoxTrial.VBox1303.target) :=
  boxMarginAt_mono marginAt_1303 (by decide +kernel)
open private BoxTrial.VBox1309.whole_ok BoxTrial.VBox1309.node_checks BoxTrial.VBox1309.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1309
/-- archive line 1309: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1309 : BoxMarginAt BoxTrial.VBox1309.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1309.whole_ok BoxTrial.VBox1309.node_checks (by decide +kernel)
theorem marginK_1309 : BoxMarginAt BoxTrial.VBox1309.target (floorOfK 4000 1309 BoxTrial.VBox1309.target) :=
  boxMarginAt_mono marginAt_1309 (by decide +kernel)
open private BoxTrial.VBox1310.whole_ok BoxTrial.VBox1310.node_checks BoxTrial.VBox1310.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1310
/-- archive line 1310: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1310 : BoxMarginAt BoxTrial.VBox1310.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1310.whole_ok BoxTrial.VBox1310.node_checks (by decide +kernel)
theorem marginK_1310 : BoxMarginAt BoxTrial.VBox1310.target (floorOfK 4000 1310 BoxTrial.VBox1310.target) :=
  boxMarginAt_mono marginAt_1310 (by decide +kernel)
open private BoxTrial.VBox1316.whole_ok BoxTrial.VBox1316.node_checks BoxTrial.VBox1316.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1316
/-- archive line 1316: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1316 : BoxMarginAt BoxTrial.VBox1316.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox1316.whole_ok BoxTrial.VBox1316.node_checks (by decide +kernel)
theorem marginK_1316 : BoxMarginAt BoxTrial.VBox1316.target (floorOfK 4000 1316 BoxTrial.VBox1316.target) :=
  boxMarginAt_mono marginAt_1316 (by decide +kernel)
open private BoxTrial.VBox1317.whole_ok BoxTrial.VBox1317.node_checks BoxTrial.VBox1317.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1317
/-- archive line 1317: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1317 : BoxMarginAt BoxTrial.VBox1317.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1317.whole_ok BoxTrial.VBox1317.node_checks (by decide +kernel)
theorem marginK_1317 : BoxMarginAt BoxTrial.VBox1317.target (floorOfK 4000 1317 BoxTrial.VBox1317.target) :=
  boxMarginAt_mono marginAt_1317 (by decide +kernel)
open private BoxTrial.VBox1326.whole_ok BoxTrial.VBox1326.node_checks BoxTrial.VBox1326.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1326
/-- archive line 1326: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1326 : BoxMarginAt BoxTrial.VBox1326.target (33/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1326.whole_ok BoxTrial.VBox1326.node_checks (by decide +kernel)
theorem marginK_1326 : BoxMarginAt BoxTrial.VBox1326.target (floorOfK 4000 1326 BoxTrial.VBox1326.target) :=
  boxMarginAt_mono marginAt_1326 (by decide +kernel)
open private BoxTrial.VBox1327.whole_ok BoxTrial.VBox1327.node_checks BoxTrial.VBox1327.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1327
/-- archive line 1327: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1327 : BoxMarginAt BoxTrial.VBox1327.target (33/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1327.whole_ok BoxTrial.VBox1327.node_checks (by decide +kernel)
theorem marginK_1327 : BoxMarginAt BoxTrial.VBox1327.target (floorOfK 4000 1327 BoxTrial.VBox1327.target) :=
  boxMarginAt_mono marginAt_1327 (by decide +kernel)
open private BoxTrial.VBox1329.whole_ok BoxTrial.VBox1329.node_checks BoxTrial.VBox1329.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1329
/-- archive line 1329: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1329 : BoxMarginAt BoxTrial.VBox1329.target (4/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1329.whole_ok BoxTrial.VBox1329.node_checks (by decide +kernel)
theorem marginK_1329 : BoxMarginAt BoxTrial.VBox1329.target (floorOfK 4000 1329 BoxTrial.VBox1329.target) :=
  boxMarginAt_mono marginAt_1329 (by decide +kernel)
open private BoxTrial.VBox1337.whole_ok BoxTrial.VBox1337.node_checks BoxTrial.VBox1337.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1337
/-- archive line 1337: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1337 : BoxMarginAt BoxTrial.VBox1337.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1337.whole_ok BoxTrial.VBox1337.node_checks (by decide +kernel)
theorem marginK_1337 : BoxMarginAt BoxTrial.VBox1337.target (floorOfK 4000 1337 BoxTrial.VBox1337.target) :=
  boxMarginAt_mono marginAt_1337 (by decide +kernel)
open private BoxTrial.VBox1340.whole_ok BoxTrial.VBox1340.node_checks BoxTrial.VBox1340.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1340
/-- archive line 1340: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1340 : BoxMarginAt BoxTrial.VBox1340.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1340.whole_ok BoxTrial.VBox1340.node_checks (by decide +kernel)
theorem marginK_1340 : BoxMarginAt BoxTrial.VBox1340.target (floorOfK 4000 1340 BoxTrial.VBox1340.target) :=
  boxMarginAt_mono marginAt_1340 (by decide +kernel)
open private BoxTrial.VBox1350.whole_ok BoxTrial.VBox1350.node_checks BoxTrial.VBox1350.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1350
/-- archive line 1350: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1350 : BoxMarginAt BoxTrial.VBox1350.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1350.whole_ok BoxTrial.VBox1350.node_checks (by decide +kernel)
theorem marginK_1350 : BoxMarginAt BoxTrial.VBox1350.target (floorOfK 4000 1350 BoxTrial.VBox1350.target) :=
  boxMarginAt_mono marginAt_1350 (by decide +kernel)
open private BoxTrial.VBox1351.whole_ok BoxTrial.VBox1351.node_checks BoxTrial.VBox1351.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1351
/-- archive line 1351: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1351 : BoxMarginAt BoxTrial.VBox1351.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1351.whole_ok BoxTrial.VBox1351.node_checks (by decide +kernel)
theorem marginK_1351 : BoxMarginAt BoxTrial.VBox1351.target (floorOfK 4000 1351 BoxTrial.VBox1351.target) :=
  boxMarginAt_mono marginAt_1351 (by decide +kernel)
open private BoxTrial.VBox1354.whole_ok BoxTrial.VBox1354.node_checks BoxTrial.VBox1354.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1354
/-- archive line 1354: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1354 : BoxMarginAt BoxTrial.VBox1354.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox1354.whole_ok BoxTrial.VBox1354.node_checks (by decide +kernel)
theorem marginK_1354 : BoxMarginAt BoxTrial.VBox1354.target (floorOfK 4000 1354 BoxTrial.VBox1354.target) :=
  boxMarginAt_mono marginAt_1354 (by decide +kernel)
open private BoxTrial.VBox1355.whole_ok BoxTrial.VBox1355.node_checks BoxTrial.VBox1355.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1355
/-- archive line 1355: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1355 : BoxMarginAt BoxTrial.VBox1355.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1355.whole_ok BoxTrial.VBox1355.node_checks (by decide +kernel)
theorem marginK_1355 : BoxMarginAt BoxTrial.VBox1355.target (floorOfK 4000 1355 BoxTrial.VBox1355.target) :=
  boxMarginAt_mono marginAt_1355 (by decide +kernel)
open private BoxTrial.VBox1359.whole_ok BoxTrial.VBox1359.node_checks BoxTrial.VBox1359.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1359
/-- archive line 1359: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1359 : BoxMarginAt BoxTrial.VBox1359.target (37/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1359.whole_ok BoxTrial.VBox1359.node_checks (by decide +kernel)
theorem marginK_1359 : BoxMarginAt BoxTrial.VBox1359.target (floorOfK 4000 1359 BoxTrial.VBox1359.target) :=
  boxMarginAt_mono marginAt_1359 (by decide +kernel)
open private BoxTrial.VBox1360.whole_ok BoxTrial.VBox1360.node_checks BoxTrial.VBox1360.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1360
/-- archive line 1360: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1360 : BoxMarginAt BoxTrial.VBox1360.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox1360.whole_ok BoxTrial.VBox1360.node_checks (by decide +kernel)
theorem marginK_1360 : BoxMarginAt BoxTrial.VBox1360.target (floorOfK 4000 1360 BoxTrial.VBox1360.target) :=
  boxMarginAt_mono marginAt_1360 (by decide +kernel)
open private BoxTrial.VBox1363.whole_ok BoxTrial.VBox1363.node_checks BoxTrial.VBox1363.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1363
/-- archive line 1363: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1363 : BoxMarginAt BoxTrial.VBox1363.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1363.whole_ok BoxTrial.VBox1363.node_checks (by decide +kernel)
theorem marginK_1363 : BoxMarginAt BoxTrial.VBox1363.target (floorOfK 4000 1363 BoxTrial.VBox1363.target) :=
  boxMarginAt_mono marginAt_1363 (by decide +kernel)
open private BoxTrial.VBox1364.whole_ok BoxTrial.VBox1364.node_checks BoxTrial.VBox1364.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1364
/-- archive line 1364: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1364 : BoxMarginAt BoxTrial.VBox1364.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1364.whole_ok BoxTrial.VBox1364.node_checks (by decide +kernel)
theorem marginK_1364 : BoxMarginAt BoxTrial.VBox1364.target (floorOfK 4000 1364 BoxTrial.VBox1364.target) :=
  boxMarginAt_mono marginAt_1364 (by decide +kernel)
open private BoxTrial.VBox1382.whole_ok BoxTrial.VBox1382.node_checks BoxTrial.VBox1382.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1382
/-- archive line 1382: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1382 : BoxMarginAt BoxTrial.VBox1382.target (13/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1382.whole_ok BoxTrial.VBox1382.node_checks (by decide +kernel)
theorem marginK_1382 : BoxMarginAt BoxTrial.VBox1382.target (floorOfK 4000 1382 BoxTrial.VBox1382.target) :=
  boxMarginAt_mono marginAt_1382 (by decide +kernel)
open private BoxTrial.VBox1387.whole_ok BoxTrial.VBox1387.node_checks BoxTrial.VBox1387.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1387
/-- archive line 1387: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1387 : BoxMarginAt BoxTrial.VBox1387.target (13/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1387.whole_ok BoxTrial.VBox1387.node_checks (by decide +kernel)
theorem marginK_1387 : BoxMarginAt BoxTrial.VBox1387.target (floorOfK 4000 1387 BoxTrial.VBox1387.target) :=
  boxMarginAt_mono marginAt_1387 (by decide +kernel)
open private BoxTrial.VBox1389.whole_ok BoxTrial.VBox1389.node_checks BoxTrial.VBox1389.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1389
/-- archive line 1389: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1389 : BoxMarginAt BoxTrial.VBox1389.target (29/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1389.whole_ok BoxTrial.VBox1389.node_checks (by decide +kernel)
theorem marginK_1389 : BoxMarginAt BoxTrial.VBox1389.target (floorOfK 4000 1389 BoxTrial.VBox1389.target) :=
  boxMarginAt_mono marginAt_1389 (by decide +kernel)
open private BoxTrial.VBox1390.whole_ok BoxTrial.VBox1390.node_checks BoxTrial.VBox1390.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1390
/-- archive line 1390: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1390 : BoxMarginAt BoxTrial.VBox1390.target (59/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1390.whole_ok BoxTrial.VBox1390.node_checks (by decide +kernel)
theorem marginK_1390 : BoxMarginAt BoxTrial.VBox1390.target (floorOfK 4000 1390 BoxTrial.VBox1390.target) :=
  boxMarginAt_mono marginAt_1390 (by decide +kernel)
open private BoxTrial.VBox1396.whole_ok BoxTrial.VBox1396.node_checks BoxTrial.VBox1396.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1396
/-- archive line 1396: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1396 : BoxMarginAt BoxTrial.VBox1396.target (27/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1396.whole_ok BoxTrial.VBox1396.node_checks (by decide +kernel)
theorem marginK_1396 : BoxMarginAt BoxTrial.VBox1396.target (floorOfK 4000 1396 BoxTrial.VBox1396.target) :=
  boxMarginAt_mono marginAt_1396 (by decide +kernel)
open private BoxTrial.VBox1399.whole_ok BoxTrial.VBox1399.node_checks BoxTrial.VBox1399.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1399
/-- archive line 1399: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1399 : BoxMarginAt BoxTrial.VBox1399.target (8/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox1399.whole_ok BoxTrial.VBox1399.node_checks (by decide +kernel)
theorem marginK_1399 : BoxMarginAt BoxTrial.VBox1399.target (floorOfK 4000 1399 BoxTrial.VBox1399.target) :=
  boxMarginAt_mono marginAt_1399 (by decide +kernel)
open private BoxTrial.VBox1402.whole_ok BoxTrial.VBox1402.node_checks BoxTrial.VBox1402.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1402
/-- archive line 1402: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1402 : BoxMarginAt BoxTrial.VBox1402.target (63/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1402.whole_ok BoxTrial.VBox1402.node_checks (by decide +kernel)
theorem marginK_1402 : BoxMarginAt BoxTrial.VBox1402.target (floorOfK 4000 1402 BoxTrial.VBox1402.target) :=
  boxMarginAt_mono marginAt_1402 (by decide +kernel)
open private BoxTrial.VBox1408.whole_ok BoxTrial.VBox1408.node_checks BoxTrial.VBox1408.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1408
/-- archive line 1408: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1408 : BoxMarginAt BoxTrial.VBox1408.target (63/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1408.whole_ok BoxTrial.VBox1408.node_checks (by decide +kernel)
theorem marginK_1408 : BoxMarginAt BoxTrial.VBox1408.target (floorOfK 4000 1408 BoxTrial.VBox1408.target) :=
  boxMarginAt_mono marginAt_1408 (by decide +kernel)
open private BoxTrial.VBox1420.whole_ok BoxTrial.VBox1420.node_checks BoxTrial.VBox1420.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1420
/-- archive line 1420: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1420 : BoxMarginAt BoxTrial.VBox1420.target (49/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1420.whole_ok BoxTrial.VBox1420.node_checks (by decide +kernel)
theorem marginK_1420 : BoxMarginAt BoxTrial.VBox1420.target (floorOfK 4000 1420 BoxTrial.VBox1420.target) :=
  boxMarginAt_mono marginAt_1420 (by decide +kernel)
open private BoxTrial.VBox1424.whole_ok BoxTrial.VBox1424.node_checks BoxTrial.VBox1424.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1424
/-- archive line 1424: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1424 : BoxMarginAt BoxTrial.VBox1424.target (23/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox1424.whole_ok BoxTrial.VBox1424.node_checks (by decide +kernel)
theorem marginK_1424 : BoxMarginAt BoxTrial.VBox1424.target (floorOfK 4000 1424 BoxTrial.VBox1424.target) :=
  boxMarginAt_mono marginAt_1424 (by decide +kernel)
open private BoxTrial.VBox1425.whole_ok BoxTrial.VBox1425.node_checks BoxTrial.VBox1425.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1425
/-- archive line 1425: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1425 : BoxMarginAt BoxTrial.VBox1425.target (11/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1425.whole_ok BoxTrial.VBox1425.node_checks (by decide +kernel)
theorem marginK_1425 : BoxMarginAt BoxTrial.VBox1425.target (floorOfK 4000 1425 BoxTrial.VBox1425.target) :=
  boxMarginAt_mono marginAt_1425 (by decide +kernel)
open private BoxTrial.VBox1428.whole_ok BoxTrial.VBox1428.node_checks BoxTrial.VBox1428.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1428
/-- archive line 1428: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1428 : BoxMarginAt BoxTrial.VBox1428.target (9/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox1428.whole_ok BoxTrial.VBox1428.node_checks (by decide +kernel)
theorem marginK_1428 : BoxMarginAt BoxTrial.VBox1428.target (floorOfK 4000 1428 BoxTrial.VBox1428.target) :=
  boxMarginAt_mono marginAt_1428 (by decide +kernel)
open private BoxTrial.VBox1432.whole_ok BoxTrial.VBox1432.node_checks BoxTrial.VBox1432.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1432
/-- archive line 1432: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1432 : BoxMarginAt BoxTrial.VBox1432.target (1/20 : ℚ) :=
  valueMarginAt BoxTrial.VBox1432.whole_ok BoxTrial.VBox1432.node_checks (by decide +kernel)
theorem marginK_1432 : BoxMarginAt BoxTrial.VBox1432.target (floorOfK 4000 1432 BoxTrial.VBox1432.target) :=
  boxMarginAt_mono marginAt_1432 (by decide +kernel)
open private BoxTrial.VBox1435.whole_ok BoxTrial.VBox1435.node_checks BoxTrial.VBox1435.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1435
/-- archive line 1435: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1435 : BoxMarginAt BoxTrial.VBox1435.target (59/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1435.whole_ok BoxTrial.VBox1435.node_checks (by decide +kernel)
theorem marginK_1435 : BoxMarginAt BoxTrial.VBox1435.target (floorOfK 4000 1435 BoxTrial.VBox1435.target) :=
  boxMarginAt_mono marginAt_1435 (by decide +kernel)
open private BoxTrial.VBox1441.whole_ok BoxTrial.VBox1441.node_checks BoxTrial.VBox1441.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1441
/-- archive line 1441: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1441 : BoxMarginAt BoxTrial.VBox1441.target (59/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox1441.whole_ok BoxTrial.VBox1441.node_checks (by decide +kernel)
theorem marginK_1441 : BoxMarginAt BoxTrial.VBox1441.target (floorOfK 4000 1441 BoxTrial.VBox1441.target) :=
  boxMarginAt_mono marginAt_1441 (by decide +kernel)
open private BoxTrial.VBox1447.whole_ok BoxTrial.VBox1447.node_checks BoxTrial.VBox1447.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1447
/-- archive line 1447: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1447 : BoxMarginAt BoxTrial.VBox1447.target (11/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox1447.whole_ok BoxTrial.VBox1447.node_checks (by decide +kernel)
theorem marginK_1447 : BoxMarginAt BoxTrial.VBox1447.target (floorOfK 4000 1447 BoxTrial.VBox1447.target) :=
  boxMarginAt_mono marginAt_1447 (by decide +kernel)
open private BoxTrial.VBox1464.whole_ok BoxTrial.VBox1464.node_checks BoxTrial.VBox1464.lower from PerBoxGainProof.Enclosures.ValueBoxes.R01.VBox1464
/-- archive line 1464: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_1464 : BoxMarginAt BoxTrial.VBox1464.target (1/25 : ℚ) :=
  valueMarginAt BoxTrial.VBox1464.whole_ok BoxTrial.VBox1464.node_checks (by decide +kernel)
theorem marginK_1464 : BoxMarginAt BoxTrial.VBox1464.target (floorOfK 4000 1464 BoxTrial.VBox1464.target) :=
  boxMarginAt_mono marginAt_1464 (by decide +kernel)
end BoxTrial.VAt_c009
