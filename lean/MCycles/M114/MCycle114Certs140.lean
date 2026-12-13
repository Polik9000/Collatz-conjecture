import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 556..559
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_556 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_556 = true := by
  decide +kernel

theorem certs114_557 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_557 = true := by
  decide +kernel

theorem certs114_558 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_558 = true := by
  decide +kernel

theorem certs114_559 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_559 = true := by
  decide +kernel

end Collatz
