import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1068..1071
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1068 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1068 = true := by
  decide +kernel

theorem certs114_1069 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1069 = true := by
  decide +kernel

theorem certs114_1070 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1070 = true := by
  decide +kernel

theorem certs114_1071 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1071 = true := by
  decide +kernel

end Collatz
