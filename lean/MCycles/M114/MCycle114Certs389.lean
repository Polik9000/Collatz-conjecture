import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1552..1555
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1552 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1552 = true := by
  decide +kernel

theorem certs114_1553 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1553 = true := by
  decide +kernel

theorem certs114_1554 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1554 = true := by
  decide +kernel

theorem certs114_1555 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1555 = true := by
  decide +kernel

end Collatz
