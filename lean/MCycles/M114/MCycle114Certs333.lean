import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1328..1331
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1328 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1328 = true := by
  decide +kernel

theorem certs114_1329 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1329 = true := by
  decide +kernel

theorem certs114_1330 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1330 = true := by
  decide +kernel

theorem certs114_1331 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1331 = true := by
  decide +kernel

end Collatz
