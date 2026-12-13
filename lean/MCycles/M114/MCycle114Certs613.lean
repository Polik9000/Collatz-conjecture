import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2448..2451
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2448 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2448 = true := by
  decide +kernel

theorem certs114_2449 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2449 = true := by
  decide +kernel

theorem certs114_2450 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2450 = true := by
  decide +kernel

theorem certs114_2451 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2451 = true := by
  decide +kernel

end Collatz
