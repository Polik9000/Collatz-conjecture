import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 192..195
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_192 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_192 = true := by
  decide +kernel

theorem certs114_193 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_193 = true := by
  decide +kernel

theorem certs114_194 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_194 = true := by
  decide +kernel

theorem certs114_195 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_195 = true := by
  decide +kernel

end Collatz
