import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2548..2551
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2548 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2548 = true := by
  decide +kernel

theorem certs114_2549 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2549 = true := by
  decide +kernel

theorem certs114_2550 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2550 = true := by
  decide +kernel

theorem certs114_2551 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2551 = true := by
  decide +kernel

end Collatz
