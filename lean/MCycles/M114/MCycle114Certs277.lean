import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1104..1107
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1104 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1104 = true := by
  decide +kernel

theorem certs114_1105 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1105 = true := by
  decide +kernel

theorem certs114_1106 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1106 = true := by
  decide +kernel

theorem certs114_1107 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1107 = true := by
  decide +kernel

end Collatz
