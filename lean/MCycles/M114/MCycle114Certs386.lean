import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1540..1543
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1540 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1540 = true := by
  decide +kernel

theorem certs114_1541 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1541 = true := by
  decide +kernel

theorem certs114_1542 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1542 = true := by
  decide +kernel

theorem certs114_1543 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1543 = true := by
  decide +kernel

end Collatz
