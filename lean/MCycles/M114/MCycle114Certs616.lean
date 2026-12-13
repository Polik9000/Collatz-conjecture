import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2460..2463
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2460 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2460 = true := by
  decide +kernel

theorem certs114_2461 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2461 = true := by
  decide +kernel

theorem certs114_2462 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2462 = true := by
  decide +kernel

theorem certs114_2463 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2463 = true := by
  decide +kernel

end Collatz
