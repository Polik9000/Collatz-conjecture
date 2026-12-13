import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 656..659
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_656 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_656 = true := by
  decide +kernel

theorem certs114_657 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_657 = true := by
  decide +kernel

theorem certs114_658 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_658 = true := by
  decide +kernel

theorem certs114_659 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_659 = true := by
  decide +kernel

end Collatz
