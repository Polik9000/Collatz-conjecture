import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2284..2287
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2284 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2284 = true := by
  decide +kernel

theorem certs114_2285 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2285 = true := by
  decide +kernel

theorem certs114_2286 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2286 = true := by
  decide +kernel

theorem certs114_2287 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2287 = true := by
  decide +kernel

end Collatz
