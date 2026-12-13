import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 376..379
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_376 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_376 = true := by
  decide +kernel

theorem certs114_377 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_377 = true := by
  decide +kernel

theorem certs114_378 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_378 = true := by
  decide +kernel

theorem certs114_379 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_379 = true := by
  decide +kernel

end Collatz
