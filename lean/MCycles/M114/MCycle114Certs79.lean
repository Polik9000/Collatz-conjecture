import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 312..315
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_312 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_312 = true := by
  decide +kernel

theorem certs114_313 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_313 = true := by
  decide +kernel

theorem certs114_314 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_314 = true := by
  decide +kernel

theorem certs114_315 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_315 = true := by
  decide +kernel

end Collatz
