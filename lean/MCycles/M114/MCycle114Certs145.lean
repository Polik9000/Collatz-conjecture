import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 576..579
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_576 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_576 = true := by
  decide +kernel

theorem certs114_577 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_577 = true := by
  decide +kernel

theorem certs114_578 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_578 = true := by
  decide +kernel

theorem certs114_579 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_579 = true := by
  decide +kernel

end Collatz
