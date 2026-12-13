import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2604..2607
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2604 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2604 = true := by
  decide +kernel

theorem certs114_2605 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2605 = true := by
  decide +kernel

theorem certs114_2606 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2606 = true := by
  decide +kernel

theorem certs114_2607 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2607 = true := by
  decide +kernel

end Collatz
