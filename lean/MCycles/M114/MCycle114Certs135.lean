import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 536..539
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_536 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_536 = true := by
  decide +kernel

theorem certs114_537 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_537 = true := by
  decide +kernel

theorem certs114_538 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_538 = true := by
  decide +kernel

theorem certs114_539 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_539 = true := by
  decide +kernel

end Collatz
