import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2692..2695
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2692 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2692 = true := by
  decide +kernel

theorem certs114_2693 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2693 = true := by
  decide +kernel

theorem certs114_2694 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2694 = true := by
  decide +kernel

theorem certs114_2695 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2695 = true := by
  decide +kernel

end Collatz
