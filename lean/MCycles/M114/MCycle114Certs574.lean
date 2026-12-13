import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2292..2295
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2292 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2292 = true := by
  decide +kernel

theorem certs114_2293 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2293 = true := by
  decide +kernel

theorem certs114_2294 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2294 = true := by
  decide +kernel

theorem certs114_2295 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2295 = true := by
  decide +kernel

end Collatz
