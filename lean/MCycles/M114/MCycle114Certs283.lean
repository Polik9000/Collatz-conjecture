import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1128..1131
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1128 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1128 = true := by
  decide +kernel

theorem certs114_1129 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1129 = true := by
  decide +kernel

theorem certs114_1130 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1130 = true := by
  decide +kernel

theorem certs114_1131 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1131 = true := by
  decide +kernel

end Collatz
