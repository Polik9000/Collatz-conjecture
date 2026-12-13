import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1332..1335
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1332 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1332 = true := by
  decide +kernel

theorem certs114_1333 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1333 = true := by
  decide +kernel

theorem certs114_1334 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1334 = true := by
  decide +kernel

theorem certs114_1335 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1335 = true := by
  decide +kernel

end Collatz
