import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 880..883
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_880 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_880 = true := by
  decide +kernel

theorem certs114_881 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_881 = true := by
  decide +kernel

theorem certs114_882 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_882 = true := by
  decide +kernel

theorem certs114_883 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_883 = true := by
  decide +kernel

end Collatz
