import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1512..1515
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1512 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1512 = true := by
  decide +kernel

theorem certs114_1513 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1513 = true := by
  decide +kernel

theorem certs114_1514 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1514 = true := by
  decide +kernel

theorem certs114_1515 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1515 = true := by
  decide +kernel

end Collatz
