import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1412..1415
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1412 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1412 = true := by
  decide +kernel

theorem certs114_1413 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1413 = true := by
  decide +kernel

theorem certs114_1414 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1414 = true := by
  decide +kernel

theorem certs114_1415 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1415 = true := by
  decide +kernel

end Collatz
