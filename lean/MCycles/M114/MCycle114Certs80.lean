import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 316..319
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_316 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_316 = true := by
  decide +kernel

theorem certs114_317 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_317 = true := by
  decide +kernel

theorem certs114_318 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_318 = true := by
  decide +kernel

theorem certs114_319 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_319 = true := by
  decide +kernel

end Collatz
