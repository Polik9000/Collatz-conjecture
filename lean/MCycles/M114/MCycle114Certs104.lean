import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 412..415
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_412 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_412 = true := by
  decide +kernel

theorem certs114_413 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_413 = true := by
  decide +kernel

theorem certs114_414 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_414 = true := by
  decide +kernel

theorem certs114_415 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_415 = true := by
  decide +kernel

end Collatz
