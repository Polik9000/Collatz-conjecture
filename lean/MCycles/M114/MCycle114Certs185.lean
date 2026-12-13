import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 736..739
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_736 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_736 = true := by
  decide +kernel

theorem certs114_737 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_737 = true := by
  decide +kernel

theorem certs114_738 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_738 = true := by
  decide +kernel

theorem certs114_739 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_739 = true := by
  decide +kernel

end Collatz
