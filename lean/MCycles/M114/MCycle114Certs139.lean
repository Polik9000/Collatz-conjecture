import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 552..555
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_552 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_552 = true := by
  decide +kernel

theorem certs114_553 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_553 = true := by
  decide +kernel

theorem certs114_554 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_554 = true := by
  decide +kernel

theorem certs114_555 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_555 = true := by
  decide +kernel

end Collatz
