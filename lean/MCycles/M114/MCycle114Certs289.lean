import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1152..1155
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1152 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1152 = true := by
  decide +kernel

theorem certs114_1153 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1153 = true := by
  decide +kernel

theorem certs114_1154 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1154 = true := by
  decide +kernel

theorem certs114_1155 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1155 = true := by
  decide +kernel

end Collatz
