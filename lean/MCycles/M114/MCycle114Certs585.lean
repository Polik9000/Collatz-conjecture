import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2336..2339
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2336 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2336 = true := by
  decide +kernel

theorem certs114_2337 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2337 = true := by
  decide +kernel

theorem certs114_2338 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2338 = true := by
  decide +kernel

theorem certs114_2339 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2339 = true := by
  decide +kernel

end Collatz
