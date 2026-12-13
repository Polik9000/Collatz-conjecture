import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2328..2331
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2328 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2328 = true := by
  decide +kernel

theorem certs114_2329 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2329 = true := by
  decide +kernel

theorem certs114_2330 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2330 = true := by
  decide +kernel

theorem certs114_2331 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2331 = true := by
  decide +kernel

end Collatz
