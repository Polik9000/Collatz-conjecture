import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 340..343
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_340 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_340 = true := by
  decide +kernel

theorem certs114_341 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_341 = true := by
  decide +kernel

theorem certs114_342 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_342 = true := by
  decide +kernel

theorem certs114_343 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_343 = true := by
  decide +kernel

end Collatz
