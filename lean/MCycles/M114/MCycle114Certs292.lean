import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1164..1167
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1164 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1164 = true := by
  decide +kernel

theorem certs114_1165 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1165 = true := by
  decide +kernel

theorem certs114_1166 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1166 = true := by
  decide +kernel

theorem certs114_1167 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1167 = true := by
  decide +kernel

end Collatz
