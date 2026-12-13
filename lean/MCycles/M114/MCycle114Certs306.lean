import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1220..1223
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1220 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1220 = true := by
  decide +kernel

theorem certs114_1221 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1221 = true := by
  decide +kernel

theorem certs114_1222 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1222 = true := by
  decide +kernel

theorem certs114_1223 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1223 = true := by
  decide +kernel

end Collatz
