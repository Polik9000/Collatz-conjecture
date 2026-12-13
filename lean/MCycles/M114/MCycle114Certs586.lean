import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2340..2343
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2340 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2340 = true := by
  decide +kernel

theorem certs114_2341 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2341 = true := by
  decide +kernel

theorem certs114_2342 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2342 = true := by
  decide +kernel

theorem certs114_2343 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2343 = true := by
  decide +kernel

end Collatz
