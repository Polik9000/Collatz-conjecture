import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 560..563
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_560 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_560 = true := by
  decide +kernel

theorem certs114_561 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_561 = true := by
  decide +kernel

theorem certs114_562 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_562 = true := by
  decide +kernel

theorem certs114_563 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_563 = true := by
  decide +kernel

end Collatz
