import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1476..1479
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1476 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1476 = true := by
  decide +kernel

theorem certs114_1477 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1477 = true := by
  decide +kernel

theorem certs114_1478 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1478 = true := by
  decide +kernel

theorem certs114_1479 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1479 = true := by
  decide +kernel

end Collatz
