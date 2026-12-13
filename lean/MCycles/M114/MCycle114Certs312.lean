import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1244..1247
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1244 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1244 = true := by
  decide +kernel

theorem certs114_1245 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1245 = true := by
  decide +kernel

theorem certs114_1246 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1246 = true := by
  decide +kernel

theorem certs114_1247 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1247 = true := by
  decide +kernel

end Collatz
