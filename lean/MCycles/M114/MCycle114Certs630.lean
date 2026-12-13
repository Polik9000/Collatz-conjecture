import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2516..2519
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2516 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2516 = true := by
  decide +kernel

theorem certs114_2517 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2517 = true := by
  decide +kernel

theorem certs114_2518 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2518 = true := by
  decide +kernel

theorem certs114_2519 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2519 = true := by
  decide +kernel

end Collatz
