import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2484..2487
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2484 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2484 = true := by
  decide +kernel

theorem certs114_2485 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2485 = true := by
  decide +kernel

theorem certs114_2486 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2486 = true := by
  decide +kernel

theorem certs114_2487 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2487 = true := by
  decide +kernel

end Collatz
