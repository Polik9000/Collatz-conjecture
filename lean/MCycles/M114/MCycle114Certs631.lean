import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2520..2523
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2520 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2520 = true := by
  decide +kernel

theorem certs114_2521 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2521 = true := by
  decide +kernel

theorem certs114_2522 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2522 = true := by
  decide +kernel

theorem certs114_2523 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2523 = true := by
  decide +kernel

end Collatz
