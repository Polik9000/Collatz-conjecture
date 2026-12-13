import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 224..227
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_224 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_224 = true := by
  decide +kernel

theorem certs114_225 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_225 = true := by
  decide +kernel

theorem certs114_226 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_226 = true := by
  decide +kernel

theorem certs114_227 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_227 = true := by
  decide +kernel

end Collatz
