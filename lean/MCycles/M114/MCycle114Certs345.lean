import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1376..1379
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1376 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1376 = true := by
  decide +kernel

theorem certs114_1377 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1377 = true := by
  decide +kernel

theorem certs114_1378 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1378 = true := by
  decide +kernel

theorem certs114_1379 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1379 = true := by
  decide +kernel

end Collatz
