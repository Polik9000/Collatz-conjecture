import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1160..1163
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1160 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1160 = true := by
  decide +kernel

theorem certs114_1161 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1161 = true := by
  decide +kernel

theorem certs114_1162 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1162 = true := by
  decide +kernel

theorem certs114_1163 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1163 = true := by
  decide +kernel

end Collatz
