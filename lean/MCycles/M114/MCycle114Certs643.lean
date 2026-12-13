import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2568..2571
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2568 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2568 = true := by
  decide +kernel

theorem certs114_2569 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2569 = true := by
  decide +kernel

theorem certs114_2570 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2570 = true := by
  decide +kernel

theorem certs114_2571 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2571 = true := by
  decide +kernel

end Collatz
