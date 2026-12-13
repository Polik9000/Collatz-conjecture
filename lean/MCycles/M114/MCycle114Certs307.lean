import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1224..1227
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1224 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1224 = true := by
  decide +kernel

theorem certs114_1225 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1225 = true := by
  decide +kernel

theorem certs114_1226 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1226 = true := by
  decide +kernel

theorem certs114_1227 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1227 = true := by
  decide +kernel

end Collatz
