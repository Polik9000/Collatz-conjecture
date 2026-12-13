import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 508..511
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_508 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_508 = true := by
  decide +kernel

theorem certs114_509 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_509 = true := by
  decide +kernel

theorem certs114_510 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_510 = true := by
  decide +kernel

theorem certs114_511 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_511 = true := by
  decide +kernel

end Collatz
