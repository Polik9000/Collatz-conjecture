import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2656..2659
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2656 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2656 = true := by
  decide +kernel

theorem certs114_2657 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2657 = true := by
  decide +kernel

theorem certs114_2658 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2658 = true := by
  decide +kernel

theorem certs114_2659 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2659 = true := by
  decide +kernel

end Collatz
