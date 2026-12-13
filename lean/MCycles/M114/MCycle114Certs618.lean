import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2468..2471
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2468 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2468 = true := by
  decide +kernel

theorem certs114_2469 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2469 = true := by
  decide +kernel

theorem certs114_2470 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2470 = true := by
  decide +kernel

theorem certs114_2471 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2471 = true := by
  decide +kernel

end Collatz
