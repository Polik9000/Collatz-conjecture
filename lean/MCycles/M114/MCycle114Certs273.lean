import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1088..1091
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1088 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1088 = true := by
  decide +kernel

theorem certs114_1089 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1089 = true := by
  decide +kernel

theorem certs114_1090 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1090 = true := by
  decide +kernel

theorem certs114_1091 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1091 = true := by
  decide +kernel

end Collatz
