import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 572..575
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_572 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_572 = true := by
  decide +kernel

theorem certs114_573 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_573 = true := by
  decide +kernel

theorem certs114_574 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_574 = true := by
  decide +kernel

theorem certs114_575 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_575 = true := by
  decide +kernel

end Collatz
