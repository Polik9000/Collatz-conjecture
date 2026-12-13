import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 380..383
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_380 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_380 = true := by
  decide +kernel

theorem certs114_381 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_381 = true := by
  decide +kernel

theorem certs114_382 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_382 = true := by
  decide +kernel

theorem certs114_383 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_383 = true := by
  decide +kernel

end Collatz
