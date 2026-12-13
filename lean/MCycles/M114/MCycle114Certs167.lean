import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 664..667
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_664 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_664 = true := by
  decide +kernel

theorem certs114_665 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_665 = true := by
  decide +kernel

theorem certs114_666 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_666 = true := by
  decide +kernel

theorem certs114_667 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_667 = true := by
  decide +kernel

end Collatz
