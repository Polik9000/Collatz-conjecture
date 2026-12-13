import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1084..1087
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1084 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1084 = true := by
  decide +kernel

theorem certs114_1085 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1085 = true := by
  decide +kernel

theorem certs114_1086 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1086 = true := by
  decide +kernel

theorem certs114_1087 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1087 = true := by
  decide +kernel

end Collatz
