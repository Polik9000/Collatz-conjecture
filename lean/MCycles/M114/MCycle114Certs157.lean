import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 624..627
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_624 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_624 = true := by
  decide +kernel

theorem certs114_625 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_625 = true := by
  decide +kernel

theorem certs114_626 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_626 = true := by
  decide +kernel

theorem certs114_627 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_627 = true := by
  decide +kernel

end Collatz
