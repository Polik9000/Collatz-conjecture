import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 472..475
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_472 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_472 = true := by
  decide +kernel

theorem certs114_473 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_473 = true := by
  decide +kernel

theorem certs114_474 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_474 = true := by
  decide +kernel

theorem certs114_475 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_475 = true := by
  decide +kernel

end Collatz
