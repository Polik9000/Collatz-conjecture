import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1176..1179
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1176 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1176 = true := by
  decide +kernel

theorem certs114_1177 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1177 = true := by
  decide +kernel

theorem certs114_1178 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1178 = true := by
  decide +kernel

theorem certs114_1179 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1179 = true := by
  decide +kernel

end Collatz
