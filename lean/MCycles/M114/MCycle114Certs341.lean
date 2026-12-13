import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1360..1363
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1360 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1360 = true := by
  decide +kernel

theorem certs114_1361 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1361 = true := by
  decide +kernel

theorem certs114_1362 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1362 = true := by
  decide +kernel

theorem certs114_1363 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1363 = true := by
  decide +kernel

end Collatz
