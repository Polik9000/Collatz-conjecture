import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2576..2579
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2576 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2576 = true := by
  decide +kernel

theorem certs114_2577 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2577 = true := by
  decide +kernel

theorem certs114_2578 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2578 = true := by
  decide +kernel

theorem certs114_2579 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2579 = true := by
  decide +kernel

end Collatz
