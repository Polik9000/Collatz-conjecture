import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 544..547
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_544 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_544 = true := by
  decide +kernel

theorem certs114_545 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_545 = true := by
  decide +kernel

theorem certs114_546 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_546 = true := by
  decide +kernel

theorem certs114_547 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_547 = true := by
  decide +kernel

end Collatz
