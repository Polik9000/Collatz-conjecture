import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 292..295
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_292 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_292 = true := by
  decide +kernel

theorem certs114_293 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_293 = true := by
  decide +kernel

theorem certs114_294 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_294 = true := by
  decide +kernel

theorem certs114_295 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_295 = true := by
  decide +kernel

end Collatz
