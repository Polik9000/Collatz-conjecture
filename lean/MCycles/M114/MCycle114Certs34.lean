import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 132..135
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_132 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_132 = true := by
  decide +kernel

theorem certs114_133 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_133 = true := by
  decide +kernel

theorem certs114_134 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_134 = true := by
  decide +kernel

theorem certs114_135 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_135 = true := by
  decide +kernel

end Collatz
