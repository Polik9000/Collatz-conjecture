import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1072..1075
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1072 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1072 = true := by
  decide +kernel

theorem certs114_1073 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1073 = true := by
  decide +kernel

theorem certs114_1074 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1074 = true := by
  decide +kernel

theorem certs114_1075 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1075 = true := by
  decide +kernel

end Collatz
