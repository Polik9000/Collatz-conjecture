import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 480..483
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_480 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_480 = true := by
  decide +kernel

theorem certs114_481 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_481 = true := by
  decide +kernel

theorem certs114_482 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_482 = true := by
  decide +kernel

theorem certs114_483 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_483 = true := by
  decide +kernel

end Collatz
