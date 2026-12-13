import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2424..2427
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2424 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2424 = true := by
  decide +kernel

theorem certs114_2425 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2425 = true := by
  decide +kernel

theorem certs114_2426 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2426 = true := by
  decide +kernel

theorem certs114_2427 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2427 = true := by
  decide +kernel

end Collatz
