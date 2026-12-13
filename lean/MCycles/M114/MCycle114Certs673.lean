import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2688..2691
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2688 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2688 = true := by
  decide +kernel

theorem certs114_2689 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2689 = true := by
  decide +kernel

theorem certs114_2690 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2690 = true := by
  decide +kernel

theorem certs114_2691 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2691 = true := by
  decide +kernel

end Collatz
