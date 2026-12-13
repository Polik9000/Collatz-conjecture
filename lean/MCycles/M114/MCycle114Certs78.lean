import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 308..311
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_308 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_308 = true := by
  decide +kernel

theorem certs114_309 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_309 = true := by
  decide +kernel

theorem certs114_310 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_310 = true := by
  decide +kernel

theorem certs114_311 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_311 = true := by
  decide +kernel

end Collatz
