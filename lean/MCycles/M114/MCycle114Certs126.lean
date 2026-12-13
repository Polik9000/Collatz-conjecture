import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 500..503
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_500 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_500 = true := by
  decide +kernel

theorem certs114_501 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_501 = true := by
  decide +kernel

theorem certs114_502 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_502 = true := by
  decide +kernel

theorem certs114_503 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_503 = true := by
  decide +kernel

end Collatz
