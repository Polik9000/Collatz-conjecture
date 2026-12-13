import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2492..2495
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2492 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2492 = true := by
  decide +kernel

theorem certs114_2493 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2493 = true := by
  decide +kernel

theorem certs114_2494 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2494 = true := by
  decide +kernel

theorem certs114_2495 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2495 = true := by
  decide +kernel

end Collatz
