import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 696..699
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_696 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_696 = true := by
  decide +kernel

theorem certs114_697 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_697 = true := by
  decide +kernel

theorem certs114_698 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_698 = true := by
  decide +kernel

theorem certs114_699 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_699 = true := by
  decide +kernel

end Collatz
