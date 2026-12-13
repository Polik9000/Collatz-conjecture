import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 492..495
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_492 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_492 = true := by
  decide +kernel

theorem certs114_493 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_493 = true := by
  decide +kernel

theorem certs114_494 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_494 = true := by
  decide +kernel

theorem certs114_495 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_495 = true := by
  decide +kernel

end Collatz
