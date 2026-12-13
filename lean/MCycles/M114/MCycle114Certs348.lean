import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1388..1391
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1388 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1388 = true := by
  decide +kernel

theorem certs114_1389 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1389 = true := by
  decide +kernel

theorem certs114_1390 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1390 = true := by
  decide +kernel

theorem certs114_1391 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1391 = true := by
  decide +kernel

end Collatz
