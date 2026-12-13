import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 344..347
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_344 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_344 = true := by
  decide +kernel

theorem certs114_345 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_345 = true := by
  decide +kernel

theorem certs114_346 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_346 = true := by
  decide +kernel

theorem certs114_347 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_347 = true := by
  decide +kernel

end Collatz
