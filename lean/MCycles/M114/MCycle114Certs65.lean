import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 256..259
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_256 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_256 = true := by
  decide +kernel

theorem certs114_257 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_257 = true := by
  decide +kernel

theorem certs114_258 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_258 = true := by
  decide +kernel

theorem certs114_259 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_259 = true := by
  decide +kernel

end Collatz
