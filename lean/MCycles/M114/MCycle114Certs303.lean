import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1208..1211
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1208 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1208 = true := by
  decide +kernel

theorem certs114_1209 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1209 = true := by
  decide +kernel

theorem certs114_1210 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1210 = true := by
  decide +kernel

theorem certs114_1211 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1211 = true := by
  decide +kernel

end Collatz
