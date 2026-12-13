import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 404..407
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_404 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_404 = true := by
  decide +kernel

theorem certs114_405 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_405 = true := by
  decide +kernel

theorem certs114_406 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_406 = true := by
  decide +kernel

theorem certs114_407 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_407 = true := by
  decide +kernel

end Collatz
