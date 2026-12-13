import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2440..2443
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2440 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2440 = true := by
  decide +kernel

theorem certs114_2441 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2441 = true := by
  decide +kernel

theorem certs114_2442 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2442 = true := by
  decide +kernel

theorem certs114_2443 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2443 = true := by
  decide +kernel

end Collatz
