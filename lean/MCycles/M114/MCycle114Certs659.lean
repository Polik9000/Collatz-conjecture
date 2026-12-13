import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2632..2635
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2632 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2632 = true := by
  decide +kernel

theorem certs114_2633 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2633 = true := by
  decide +kernel

theorem certs114_2634 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2634 = true := by
  decide +kernel

theorem certs114_2635 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2635 = true := by
  decide +kernel

end Collatz
