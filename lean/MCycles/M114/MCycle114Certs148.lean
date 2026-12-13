import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 588..591
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_588 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_588 = true := by
  decide +kernel

theorem certs114_589 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_589 = true := by
  decide +kernel

theorem certs114_590 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_590 = true := by
  decide +kernel

theorem certs114_591 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_591 = true := by
  decide +kernel

end Collatz
