import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1168..1171
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1168 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1168 = true := by
  decide +kernel

theorem certs114_1169 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1169 = true := by
  decide +kernel

theorem certs114_1170 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1170 = true := by
  decide +kernel

theorem certs114_1171 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1171 = true := by
  decide +kernel

end Collatz
