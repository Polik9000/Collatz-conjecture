import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2276..2279
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2276 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2276 = true := by
  decide +kernel

theorem certs114_2277 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2277 = true := by
  decide +kernel

theorem certs114_2278 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2278 = true := by
  decide +kernel

theorem certs114_2279 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2279 = true := by
  decide +kernel

end Collatz
