import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1292..1295
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1292 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1292 = true := by
  decide +kernel

theorem certs114_1293 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1293 = true := by
  decide +kernel

theorem certs114_1294 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1294 = true := by
  decide +kernel

theorem certs114_1295 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1295 = true := by
  decide +kernel

end Collatz
