import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1264..1267
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1264 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1264 = true := by
  decide +kernel

theorem certs114_1265 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1265 = true := by
  decide +kernel

theorem certs114_1266 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1266 = true := by
  decide +kernel

theorem certs114_1267 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1267 = true := by
  decide +kernel

end Collatz
