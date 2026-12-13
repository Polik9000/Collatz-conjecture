import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 468..471
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_468 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_468 = true := by
  decide +kernel

theorem certs114_469 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_469 = true := by
  decide +kernel

theorem certs114_470 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_470 = true := by
  decide +kernel

theorem certs114_471 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_471 = true := by
  decide +kernel

end Collatz
