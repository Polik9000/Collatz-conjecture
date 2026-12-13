import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1204..1207
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1204 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1204 = true := by
  decide +kernel

theorem certs114_1205 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1205 = true := by
  decide +kernel

theorem certs114_1206 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1206 = true := by
  decide +kernel

theorem certs114_1207 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1207 = true := by
  decide +kernel

end Collatz
