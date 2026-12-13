import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2572..2575
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2572 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2572 = true := by
  decide +kernel

theorem certs114_2573 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2573 = true := by
  decide +kernel

theorem certs114_2574 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2574 = true := by
  decide +kernel

theorem certs114_2575 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2575 = true := by
  decide +kernel

end Collatz
