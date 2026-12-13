import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 520..523
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_520 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_520 = true := by
  decide +kernel

theorem certs114_521 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_521 = true := by
  decide +kernel

theorem certs114_522 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_522 = true := by
  decide +kernel

theorem certs114_523 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_523 = true := by
  decide +kernel

end Collatz
