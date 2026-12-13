import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2312..2315
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2312 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2312 = true := by
  decide +kernel

theorem certs114_2313 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2313 = true := by
  decide +kernel

theorem certs114_2314 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2314 = true := by
  decide +kernel

theorem certs114_2315 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2315 = true := by
  decide +kernel

end Collatz
