import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 448..451
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_448 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_448 = true := by
  decide +kernel

theorem certs114_449 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_449 = true := by
  decide +kernel

theorem certs114_450 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_450 = true := by
  decide +kernel

theorem certs114_451 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_451 = true := by
  decide +kernel

end Collatz
