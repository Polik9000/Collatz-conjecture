import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 392..395
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_392 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_392 = true := by
  decide +kernel

theorem certs114_393 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_393 = true := by
  decide +kernel

theorem certs114_394 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_394 = true := by
  decide +kernel

theorem certs114_395 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_395 = true := by
  decide +kernel

end Collatz
