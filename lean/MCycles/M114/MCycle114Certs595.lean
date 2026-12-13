import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2376..2379
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2376 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2376 = true := by
  decide +kernel

theorem certs114_2377 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2377 = true := by
  decide +kernel

theorem certs114_2378 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2378 = true := by
  decide +kernel

theorem certs114_2379 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2379 = true := by
  decide +kernel

end Collatz
