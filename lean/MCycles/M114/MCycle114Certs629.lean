import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2512..2515
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2512 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2512 = true := by
  decide +kernel

theorem certs114_2513 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2513 = true := by
  decide +kernel

theorem certs114_2514 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2514 = true := by
  decide +kernel

theorem certs114_2515 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2515 = true := by
  decide +kernel

end Collatz
