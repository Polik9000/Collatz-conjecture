import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1420..1423
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1420 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1420 = true := by
  decide +kernel

theorem certs114_1421 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1421 = true := by
  decide +kernel

theorem certs114_1422 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1422 = true := by
  decide +kernel

theorem certs114_1423 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1423 = true := by
  decide +kernel

end Collatz
