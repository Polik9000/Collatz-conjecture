import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1280..1283
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1280 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1280 = true := by
  decide +kernel

theorem certs114_1281 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1281 = true := by
  decide +kernel

theorem certs114_1282 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1282 = true := by
  decide +kernel

theorem certs114_1283 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1283 = true := by
  decide +kernel

end Collatz
