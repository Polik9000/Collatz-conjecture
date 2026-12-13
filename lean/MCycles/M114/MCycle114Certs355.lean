import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1416..1419
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1416 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1416 = true := by
  decide +kernel

theorem certs114_1417 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1417 = true := by
  decide +kernel

theorem certs114_1418 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1418 = true := by
  decide +kernel

theorem certs114_1419 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1419 = true := by
  decide +kernel

end Collatz
