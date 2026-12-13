import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1356..1359
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1356 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1356 = true := by
  decide +kernel

theorem certs114_1357 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1357 = true := by
  decide +kernel

theorem certs114_1358 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1358 = true := by
  decide +kernel

theorem certs114_1359 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1359 = true := by
  decide +kernel

end Collatz
