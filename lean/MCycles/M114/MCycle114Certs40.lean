import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 156..159
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_156 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_156 = true := by
  decide +kernel

theorem certs114_157 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_157 = true := by
  decide +kernel

theorem certs114_158 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_158 = true := by
  decide +kernel

theorem certs114_159 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_159 = true := by
  decide +kernel

end Collatz
