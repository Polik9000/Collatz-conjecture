import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2316..2319
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2316 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2316 = true := by
  decide +kernel

theorem certs114_2317 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2317 = true := by
  decide +kernel

theorem certs114_2318 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2318 = true := by
  decide +kernel

theorem certs114_2319 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2319 = true := by
  decide +kernel

end Collatz
