import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1052..1055
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1052 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1052 = true := by
  decide +kernel

theorem certs114_1053 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1053 = true := by
  decide +kernel

theorem certs114_1054 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1054 = true := by
  decide +kernel

theorem certs114_1055 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1055 = true := by
  decide +kernel

end Collatz
