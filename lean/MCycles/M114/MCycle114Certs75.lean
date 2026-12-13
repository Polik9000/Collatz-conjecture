import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 296..299
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_296 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_296 = true := by
  decide +kernel

theorem certs114_297 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_297 = true := by
  decide +kernel

theorem certs114_298 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_298 = true := by
  decide +kernel

theorem certs114_299 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_299 = true := by
  decide +kernel

end Collatz
