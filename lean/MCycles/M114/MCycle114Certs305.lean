import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1216..1219
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1216 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1216 = true := by
  decide +kernel

theorem certs114_1217 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1217 = true := by
  decide +kernel

theorem certs114_1218 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1218 = true := by
  decide +kernel

theorem certs114_1219 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1219 = true := by
  decide +kernel

end Collatz
