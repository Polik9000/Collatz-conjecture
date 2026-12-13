import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1504..1507
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1504 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1504 = true := by
  decide +kernel

theorem certs114_1505 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1505 = true := by
  decide +kernel

theorem certs114_1506 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1506 = true := by
  decide +kernel

theorem certs114_1507 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1507 = true := by
  decide +kernel

end Collatz
