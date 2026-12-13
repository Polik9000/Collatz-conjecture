import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2256..2259
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2256 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2256 = true := by
  decide +kernel

theorem certs114_2257 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2257 = true := by
  decide +kernel

theorem certs114_2258 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2258 = true := by
  decide +kernel

theorem certs114_2259 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2259 = true := by
  decide +kernel

end Collatz
