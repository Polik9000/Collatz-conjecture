import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1744..1747
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1744 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1744 = true := by
  decide +kernel

theorem certs114_1745 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1745 = true := by
  decide +kernel

theorem certs114_1746 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1746 = true := by
  decide +kernel

theorem certs114_1747 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1747 = true := by
  decide +kernel

end Collatz
