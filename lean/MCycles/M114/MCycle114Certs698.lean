import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2788..2791
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2788 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2788 = true := by
  decide +kernel

theorem certs114_2789 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2789 = true := by
  decide +kernel

theorem certs114_2790 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2790 = true := by
  decide +kernel

theorem certs114_2791 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2791 = true := by
  decide +kernel

end Collatz
