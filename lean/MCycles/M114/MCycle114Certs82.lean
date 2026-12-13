import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 324..327
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_324 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_324 = true := by
  decide +kernel

theorem certs114_325 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_325 = true := by
  decide +kernel

theorem certs114_326 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_326 = true := by
  decide +kernel

theorem certs114_327 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_327 = true := by
  decide +kernel

end Collatz
