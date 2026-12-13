import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 396..399
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_396 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_396 = true := by
  decide +kernel

theorem certs114_397 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_397 = true := by
  decide +kernel

theorem certs114_398 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_398 = true := by
  decide +kernel

theorem certs114_399 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_399 = true := by
  decide +kernel

end Collatz
