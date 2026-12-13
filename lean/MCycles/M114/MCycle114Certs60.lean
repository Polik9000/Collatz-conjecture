import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 236..239
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_236 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_236 = true := by
  decide +kernel

theorem certs114_237 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_237 = true := by
  decide +kernel

theorem certs114_238 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_238 = true := by
  decide +kernel

theorem certs114_239 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_239 = true := by
  decide +kernel

end Collatz
