import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2332..2335
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2332 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2332 = true := by
  decide +kernel

theorem certs114_2333 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2333 = true := by
  decide +kernel

theorem certs114_2334 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2334 = true := by
  decide +kernel

theorem certs114_2335 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2335 = true := by
  decide +kernel

end Collatz
