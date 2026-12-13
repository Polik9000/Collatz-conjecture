import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1520..1523
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1520 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1520 = true := by
  decide +kernel

theorem certs114_1521 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1521 = true := by
  decide +kernel

theorem certs114_1522 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1522 = true := by
  decide +kernel

theorem certs114_1523 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1523 = true := by
  decide +kernel

end Collatz
