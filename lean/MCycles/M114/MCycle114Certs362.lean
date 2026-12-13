import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1444..1447
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1444 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1444 = true := by
  decide +kernel

theorem certs114_1445 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1445 = true := by
  decide +kernel

theorem certs114_1446 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1446 = true := by
  decide +kernel

theorem certs114_1447 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1447 = true := by
  decide +kernel

end Collatz
