import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2288..2291
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2288 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2288 = true := by
  decide +kernel

theorem certs114_2289 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2289 = true := by
  decide +kernel

theorem certs114_2290 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2290 = true := by
  decide +kernel

theorem certs114_2291 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2291 = true := by
  decide +kernel

end Collatz
