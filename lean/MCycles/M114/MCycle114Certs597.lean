import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2384..2387
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2384 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2384 = true := by
  decide +kernel

theorem certs114_2385 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2385 = true := by
  decide +kernel

theorem certs114_2386 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2386 = true := by
  decide +kernel

theorem certs114_2387 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2387 = true := by
  decide +kernel

end Collatz
