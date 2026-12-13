import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1528..1531
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1528 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1528 = true := by
  decide +kernel

theorem certs114_1529 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1529 = true := by
  decide +kernel

theorem certs114_1530 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1530 = true := by
  decide +kernel

theorem certs114_1531 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1531 = true := by
  decide +kernel

end Collatz
