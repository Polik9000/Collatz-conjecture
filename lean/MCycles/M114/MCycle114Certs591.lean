import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2360..2363
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2360 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2360 = true := by
  decide +kernel

theorem certs114_2361 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2361 = true := by
  decide +kernel

theorem certs114_2362 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2362 = true := by
  decide +kernel

theorem certs114_2363 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2363 = true := by
  decide +kernel

end Collatz
