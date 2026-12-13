import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 348..351
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_348 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_348 = true := by
  decide +kernel

theorem certs114_349 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_349 = true := by
  decide +kernel

theorem certs114_350 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_350 = true := by
  decide +kernel

theorem certs114_351 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_351 = true := by
  decide +kernel

end Collatz
