import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2408..2411
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2408 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2408 = true := by
  decide +kernel

theorem certs114_2409 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2409 = true := by
  decide +kernel

theorem certs114_2410 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2410 = true := by
  decide +kernel

theorem certs114_2411 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2411 = true := by
  decide +kernel

end Collatz
