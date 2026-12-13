import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2488..2491
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2488 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2488 = true := by
  decide +kernel

theorem certs114_2489 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2489 = true := by
  decide +kernel

theorem certs114_2490 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2490 = true := by
  decide +kernel

theorem certs114_2491 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2491 = true := by
  decide +kernel

end Collatz
