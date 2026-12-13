import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 648..651
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_648 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_648 = true := by
  decide +kernel

theorem certs114_649 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_649 = true := by
  decide +kernel

theorem certs114_650 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_650 = true := by
  decide +kernel

theorem certs114_651 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_651 = true := by
  decide +kernel

end Collatz
