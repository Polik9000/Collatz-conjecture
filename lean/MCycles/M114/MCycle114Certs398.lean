import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1588..1591
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1588 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1588 = true := by
  decide +kernel

theorem certs114_1589 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1589 = true := by
  decide +kernel

theorem certs114_1590 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1590 = true := by
  decide +kernel

theorem certs114_1591 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1591 = true := by
  decide +kernel

end Collatz
