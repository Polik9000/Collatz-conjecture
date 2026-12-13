import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 540..543
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_540 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_540 = true := by
  decide +kernel

theorem certs114_541 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_541 = true := by
  decide +kernel

theorem certs114_542 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_542 = true := by
  decide +kernel

theorem certs114_543 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_543 = true := by
  decide +kernel

end Collatz
