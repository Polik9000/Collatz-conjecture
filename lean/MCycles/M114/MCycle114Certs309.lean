import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1232..1235
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1232 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1232 = true := by
  decide +kernel

theorem certs114_1233 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1233 = true := by
  decide +kernel

theorem certs114_1234 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1234 = true := by
  decide +kernel

theorem certs114_1235 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1235 = true := by
  decide +kernel

end Collatz
