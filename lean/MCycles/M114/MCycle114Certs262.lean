import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1044..1047
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1044 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1044 = true := by
  decide +kernel

theorem certs114_1045 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1045 = true := by
  decide +kernel

theorem certs114_1046 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1046 = true := by
  decide +kernel

theorem certs114_1047 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1047 = true := by
  decide +kernel

end Collatz
