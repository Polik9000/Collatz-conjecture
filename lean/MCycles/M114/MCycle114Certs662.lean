import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2644..2647
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2644 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2644 = true := by
  decide +kernel

theorem certs114_2645 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2645 = true := by
  decide +kernel

theorem certs114_2646 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2646 = true := by
  decide +kernel

theorem certs114_2647 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2647 = true := by
  decide +kernel

end Collatz
