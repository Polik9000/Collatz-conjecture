import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 272..275
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_272 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_272 = true := by
  decide +kernel

theorem certs114_273 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_273 = true := by
  decide +kernel

theorem certs114_274 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_274 = true := by
  decide +kernel

theorem certs114_275 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_275 = true := by
  decide +kernel

end Collatz
