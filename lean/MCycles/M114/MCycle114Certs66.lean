import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 260..263
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_260 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_260 = true := by
  decide +kernel

theorem certs114_261 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_261 = true := by
  decide +kernel

theorem certs114_262 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_262 = true := by
  decide +kernel

theorem certs114_263 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_263 = true := by
  decide +kernel

end Collatz
