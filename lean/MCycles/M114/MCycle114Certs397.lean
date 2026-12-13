import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1584..1587
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1584 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1584 = true := by
  decide +kernel

theorem certs114_1585 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1585 = true := by
  decide +kernel

theorem certs114_1586 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1586 = true := by
  decide +kernel

theorem certs114_1587 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1587 = true := by
  decide +kernel

end Collatz
