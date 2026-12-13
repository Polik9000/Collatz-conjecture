import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 640..643
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_640 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_640 = true := by
  decide +kernel

theorem certs114_641 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_641 = true := by
  decide +kernel

theorem certs114_642 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_642 = true := by
  decide +kernel

theorem certs114_643 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_643 = true := by
  decide +kernel

end Collatz
