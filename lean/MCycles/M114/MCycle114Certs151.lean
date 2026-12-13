import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 600..603
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_600 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_600 = true := by
  decide +kernel

theorem certs114_601 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_601 = true := by
  decide +kernel

theorem certs114_602 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_602 = true := by
  decide +kernel

theorem certs114_603 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_603 = true := by
  decide +kernel

end Collatz
