import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1340..1343
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1340 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1340 = true := by
  decide +kernel

theorem certs114_1341 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1341 = true := by
  decide +kernel

theorem certs114_1342 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1342 = true := by
  decide +kernel

theorem certs114_1343 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1343 = true := by
  decide +kernel

end Collatz
