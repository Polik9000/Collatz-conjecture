import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1372..1375
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1372 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1372 = true := by
  decide +kernel

theorem certs114_1373 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1373 = true := by
  decide +kernel

theorem certs114_1374 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1374 = true := by
  decide +kernel

theorem certs114_1375 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1375 = true := by
  decide +kernel

end Collatz
