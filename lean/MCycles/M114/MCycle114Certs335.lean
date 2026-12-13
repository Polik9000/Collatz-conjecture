import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1336..1339
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1336 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1336 = true := by
  decide +kernel

theorem certs114_1337 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1337 = true := by
  decide +kernel

theorem certs114_1338 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1338 = true := by
  decide +kernel

theorem certs114_1339 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1339 = true := by
  decide +kernel

end Collatz
