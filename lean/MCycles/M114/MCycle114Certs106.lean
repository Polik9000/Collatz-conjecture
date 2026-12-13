import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 420..423
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_420 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_420 = true := by
  decide +kernel

theorem certs114_421 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_421 = true := by
  decide +kernel

theorem certs114_422 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_422 = true := by
  decide +kernel

theorem certs114_423 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_423 = true := by
  decide +kernel

end Collatz
