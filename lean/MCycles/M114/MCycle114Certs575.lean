import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2296..2299
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2296 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2296 = true := by
  decide +kernel

theorem certs114_2297 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2297 = true := by
  decide +kernel

theorem certs114_2298 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2298 = true := by
  decide +kernel

theorem certs114_2299 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2299 = true := by
  decide +kernel

end Collatz
