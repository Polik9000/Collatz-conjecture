import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1468..1471
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1468 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1468 = true := by
  decide +kernel

theorem certs114_1469 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1469 = true := by
  decide +kernel

theorem certs114_1470 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1470 = true := by
  decide +kernel

theorem certs114_1471 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1471 = true := by
  decide +kernel

end Collatz
