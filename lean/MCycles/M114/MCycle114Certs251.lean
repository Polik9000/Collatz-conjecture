import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1000..1003
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1000 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1000 = true := by
  decide +kernel

theorem certs114_1001 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1001 = true := by
  decide +kernel

theorem certs114_1002 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1002 = true := by
  decide +kernel

theorem certs114_1003 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1003 = true := by
  decide +kernel

end Collatz
