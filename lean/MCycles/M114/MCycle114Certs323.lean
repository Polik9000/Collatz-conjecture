import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1288..1291
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1288 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1288 = true := by
  decide +kernel

theorem certs114_1289 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1289 = true := by
  decide +kernel

theorem certs114_1290 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1290 = true := by
  decide +kernel

theorem certs114_1291 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1291 = true := by
  decide +kernel

end Collatz
