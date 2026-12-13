import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1308..1311
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1308 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1308 = true := by
  decide +kernel

theorem certs114_1309 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1309 = true := by
  decide +kernel

theorem certs114_1310 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1310 = true := by
  decide +kernel

theorem certs114_1311 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1311 = true := by
  decide +kernel

end Collatz
