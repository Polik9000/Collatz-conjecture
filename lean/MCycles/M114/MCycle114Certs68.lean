import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 268..271
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_268 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_268 = true := by
  decide +kernel

theorem certs114_269 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_269 = true := by
  decide +kernel

theorem certs114_270 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_270 = true := by
  decide +kernel

theorem certs114_271 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_271 = true := by
  decide +kernel

end Collatz
