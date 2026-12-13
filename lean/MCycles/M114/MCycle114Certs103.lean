import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 408..411
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_408 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_408 = true := by
  decide +kernel

theorem certs114_409 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_409 = true := by
  decide +kernel

theorem certs114_410 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_410 = true := by
  decide +kernel

theorem certs114_411 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_411 = true := by
  decide +kernel

end Collatz
