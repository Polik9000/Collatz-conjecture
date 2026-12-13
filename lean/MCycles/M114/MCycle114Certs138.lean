import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 548..551
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_548 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_548 = true := by
  decide +kernel

theorem certs114_549 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_549 = true := by
  decide +kernel

theorem certs114_550 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_550 = true := by
  decide +kernel

theorem certs114_551 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_551 = true := by
  decide +kernel

end Collatz
