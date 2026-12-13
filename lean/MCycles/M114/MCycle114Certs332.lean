import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1324..1327
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1324 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1324 = true := by
  decide +kernel

theorem certs114_1325 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1325 = true := by
  decide +kernel

theorem certs114_1326 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1326 = true := by
  decide +kernel

theorem certs114_1327 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1327 = true := by
  decide +kernel

end Collatz
