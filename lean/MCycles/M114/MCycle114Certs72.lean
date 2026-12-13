import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 284..287
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_284 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_284 = true := by
  decide +kernel

theorem certs114_285 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_285 = true := by
  decide +kernel

theorem certs114_286 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_286 = true := by
  decide +kernel

theorem certs114_287 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_287 = true := by
  decide +kernel

end Collatz
