import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 568..571
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_568 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_568 = true := by
  decide +kernel

theorem certs114_569 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_569 = true := by
  decide +kernel

theorem certs114_570 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_570 = true := by
  decide +kernel

theorem certs114_571 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_571 = true := by
  decide +kernel

end Collatz
