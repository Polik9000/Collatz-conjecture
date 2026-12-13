import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 516..519
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_516 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_516 = true := by
  decide +kernel

theorem certs114_517 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_517 = true := by
  decide +kernel

theorem certs114_518 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_518 = true := by
  decide +kernel

theorem certs114_519 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_519 = true := by
  decide +kernel

end Collatz
