import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 436..439
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_436 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_436 = true := by
  decide +kernel

theorem certs114_437 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_437 = true := by
  decide +kernel

theorem certs114_438 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_438 = true := by
  decide +kernel

theorem certs114_439 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_439 = true := by
  decide +kernel

end Collatz
