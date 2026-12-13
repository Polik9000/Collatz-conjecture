import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2648..2651
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2648 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2648 = true := by
  decide +kernel

theorem certs114_2649 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2649 = true := by
  decide +kernel

theorem certs114_2650 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2650 = true := by
  decide +kernel

theorem certs114_2651 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2651 = true := by
  decide +kernel

end Collatz
