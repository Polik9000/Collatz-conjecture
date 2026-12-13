import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 604..607
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_604 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_604 = true := by
  decide +kernel

theorem certs114_605 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_605 = true := by
  decide +kernel

theorem certs114_606 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_606 = true := by
  decide +kernel

theorem certs114_607 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_607 = true := by
  decide +kernel

end Collatz
