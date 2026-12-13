import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1488..1491
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1488 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1488 = true := by
  decide +kernel

theorem certs114_1489 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1489 = true := by
  decide +kernel

theorem certs114_1490 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1490 = true := by
  decide +kernel

theorem certs114_1491 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1491 = true := by
  decide +kernel

end Collatz
