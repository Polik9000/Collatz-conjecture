import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1392..1395
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1392 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1392 = true := by
  decide +kernel

theorem certs114_1393 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1393 = true := by
  decide +kernel

theorem certs114_1394 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1394 = true := by
  decide +kernel

theorem certs114_1395 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1395 = true := by
  decide +kernel

end Collatz
