import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1564..1567
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1564 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1564 = true := by
  decide +kernel

theorem certs114_1565 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1565 = true := by
  decide +kernel

theorem certs114_1566 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1566 = true := by
  decide +kernel

theorem certs114_1567 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1567 = true := by
  decide +kernel

end Collatz
