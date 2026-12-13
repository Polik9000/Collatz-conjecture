import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 400..403
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_400 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_400 = true := by
  decide +kernel

theorem certs114_401 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_401 = true := by
  decide +kernel

theorem certs114_402 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_402 = true := by
  decide +kernel

theorem certs114_403 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_403 = true := by
  decide +kernel

end Collatz
