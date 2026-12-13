import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 488..491
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_488 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_488 = true := by
  decide +kernel

theorem certs114_489 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_489 = true := by
  decide +kernel

theorem certs114_490 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_490 = true := by
  decide +kernel

theorem certs114_491 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_491 = true := by
  decide +kernel

end Collatz
