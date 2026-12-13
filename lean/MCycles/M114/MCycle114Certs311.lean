import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1240..1243
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1240 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1240 = true := by
  decide +kernel

theorem certs114_1241 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1241 = true := by
  decide +kernel

theorem certs114_1242 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1242 = true := by
  decide +kernel

theorem certs114_1243 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1243 = true := by
  decide +kernel

end Collatz
