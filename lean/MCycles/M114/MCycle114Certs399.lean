import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1592..1595
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1592 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1592 = true := by
  decide +kernel

theorem certs114_1593 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1593 = true := by
  decide +kernel

theorem certs114_1594 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1594 = true := by
  decide +kernel

theorem certs114_1595 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1595 = true := by
  decide +kernel

end Collatz
