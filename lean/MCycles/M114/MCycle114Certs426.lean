import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1700..1703
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1700 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1700 = true := by
  decide +kernel

theorem certs114_1701 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1701 = true := by
  decide +kernel

theorem certs114_1702 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1702 = true := by
  decide +kernel

theorem certs114_1703 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1703 = true := by
  decide +kernel

end Collatz
