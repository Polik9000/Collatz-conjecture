import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 532..535
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_532 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_532 = true := by
  decide +kernel

theorem certs114_533 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_533 = true := by
  decide +kernel

theorem certs114_534 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_534 = true := by
  decide +kernel

theorem certs114_535 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_535 = true := by
  decide +kernel

end Collatz
