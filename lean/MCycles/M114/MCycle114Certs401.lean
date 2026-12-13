import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1600..1603
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1600 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1600 = true := by
  decide +kernel

theorem certs114_1601 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1601 = true := by
  decide +kernel

theorem certs114_1602 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1602 = true := by
  decide +kernel

theorem certs114_1603 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1603 = true := by
  decide +kernel

end Collatz
