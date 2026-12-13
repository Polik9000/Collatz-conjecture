import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1112..1115
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1112 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1112 = true := by
  decide +kernel

theorem certs114_1113 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1113 = true := by
  decide +kernel

theorem certs114_1114 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1114 = true := by
  decide +kernel

theorem certs114_1115 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1115 = true := by
  decide +kernel

end Collatz
