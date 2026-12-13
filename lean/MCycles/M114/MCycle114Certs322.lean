import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1284..1287
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1284 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1284 = true := by
  decide +kernel

theorem certs114_1285 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1285 = true := by
  decide +kernel

theorem certs114_1286 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1286 = true := by
  decide +kernel

theorem certs114_1287 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1287 = true := by
  decide +kernel

end Collatz
