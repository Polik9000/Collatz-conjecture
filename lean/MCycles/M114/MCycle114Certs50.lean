import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 196..199
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_196 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_196 = true := by
  decide +kernel

theorem certs114_197 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_197 = true := by
  decide +kernel

theorem certs114_198 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_198 = true := by
  decide +kernel

theorem certs114_199 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_199 = true := by
  decide +kernel

end Collatz
