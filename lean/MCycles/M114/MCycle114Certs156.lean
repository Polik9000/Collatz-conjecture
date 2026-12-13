import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 620..623
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_620 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_620 = true := by
  decide +kernel

theorem certs114_621 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_621 = true := by
  decide +kernel

theorem certs114_622 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_622 = true := by
  decide +kernel

theorem certs114_623 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_623 = true := by
  decide +kernel

end Collatz
