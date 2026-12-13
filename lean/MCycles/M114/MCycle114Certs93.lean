import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 368..371
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_368 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_368 = true := by
  decide +kernel

theorem certs114_369 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_369 = true := by
  decide +kernel

theorem certs114_370 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_370 = true := by
  decide +kernel

theorem certs114_371 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_371 = true := by
  decide +kernel

end Collatz
