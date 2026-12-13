import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1172..1175
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1172 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1172 = true := by
  decide +kernel

theorem certs114_1173 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1173 = true := by
  decide +kernel

theorem certs114_1174 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1174 = true := by
  decide +kernel

theorem certs114_1175 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1175 = true := by
  decide +kernel

end Collatz
