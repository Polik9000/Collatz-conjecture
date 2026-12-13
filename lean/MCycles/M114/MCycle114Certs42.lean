import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 164..167
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_164 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_164 = true := by
  decide +kernel

theorem certs114_165 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_165 = true := by
  decide +kernel

theorem certs114_166 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_166 = true := by
  decide +kernel

theorem certs114_167 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_167 = true := by
  decide +kernel

end Collatz
