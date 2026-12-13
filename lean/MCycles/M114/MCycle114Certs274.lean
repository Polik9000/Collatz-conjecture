import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1092..1095
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1092 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1092 = true := by
  decide +kernel

theorem certs114_1093 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1093 = true := by
  decide +kernel

theorem certs114_1094 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1094 = true := by
  decide +kernel

theorem certs114_1095 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1095 = true := by
  decide +kernel

end Collatz
