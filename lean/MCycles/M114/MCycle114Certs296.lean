import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1180..1183
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1180 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1180 = true := by
  decide +kernel

theorem certs114_1181 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1181 = true := by
  decide +kernel

theorem certs114_1182 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1182 = true := by
  decide +kernel

theorem certs114_1183 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1183 = true := by
  decide +kernel

end Collatz
