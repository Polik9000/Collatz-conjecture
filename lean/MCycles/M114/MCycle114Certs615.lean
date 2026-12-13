import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2456..2459
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2456 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2456 = true := by
  decide +kernel

theorem certs114_2457 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2457 = true := by
  decide +kernel

theorem certs114_2458 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2458 = true := by
  decide +kernel

theorem certs114_2459 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2459 = true := by
  decide +kernel

end Collatz
