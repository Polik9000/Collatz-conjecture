import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 564..567
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_564 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_564 = true := by
  decide +kernel

theorem certs114_565 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_565 = true := by
  decide +kernel

theorem certs114_566 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_566 = true := by
  decide +kernel

theorem certs114_567 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_567 = true := by
  decide +kernel

end Collatz
