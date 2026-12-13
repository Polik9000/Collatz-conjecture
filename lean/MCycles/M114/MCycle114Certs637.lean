import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2544..2547
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2544 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2544 = true := by
  decide +kernel

theorem certs114_2545 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2545 = true := by
  decide +kernel

theorem certs114_2546 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2546 = true := by
  decide +kernel

theorem certs114_2547 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2547 = true := by
  decide +kernel

end Collatz
