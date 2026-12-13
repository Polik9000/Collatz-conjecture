import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2372..2375
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2372 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2372 = true := by
  decide +kernel

theorem certs114_2373 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2373 = true := by
  decide +kernel

theorem certs114_2374 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2374 = true := by
  decide +kernel

theorem certs114_2375 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2375 = true := by
  decide +kernel

end Collatz
