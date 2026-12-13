import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1532..1535
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1532 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1532 = true := by
  decide +kernel

theorem certs114_1533 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1533 = true := by
  decide +kernel

theorem certs114_1534 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1534 = true := by
  decide +kernel

theorem certs114_1535 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1535 = true := by
  decide +kernel

end Collatz
