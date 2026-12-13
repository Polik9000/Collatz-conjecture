import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2432..2435
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2432 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2432 = true := by
  decide +kernel

theorem certs114_2433 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2433 = true := by
  decide +kernel

theorem certs114_2434 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2434 = true := by
  decide +kernel

theorem certs114_2435 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2435 = true := by
  decide +kernel

end Collatz
