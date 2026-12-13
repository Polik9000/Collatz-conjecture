import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1316..1319
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1316 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1316 = true := by
  decide +kernel

theorem certs114_1317 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1317 = true := by
  decide +kernel

theorem certs114_1318 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1318 = true := by
  decide +kernel

theorem certs114_1319 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1319 = true := by
  decide +kernel

end Collatz
