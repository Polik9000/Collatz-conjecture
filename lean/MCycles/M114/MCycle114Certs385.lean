import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1536..1539
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1536 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1536 = true := by
  decide +kernel

theorem certs114_1537 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1537 = true := by
  decide +kernel

theorem certs114_1538 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1538 = true := by
  decide +kernel

theorem certs114_1539 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1539 = true := by
  decide +kernel

end Collatz
