import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1156..1159
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1156 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1156 = true := by
  decide +kernel

theorem certs114_1157 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1157 = true := by
  decide +kernel

theorem certs114_1158 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1158 = true := by
  decide +kernel

theorem certs114_1159 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1159 = true := by
  decide +kernel

end Collatz
