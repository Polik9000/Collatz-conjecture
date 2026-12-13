import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 180..183
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_180 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_180 = true := by
  decide +kernel

theorem certs114_181 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_181 = true := by
  decide +kernel

theorem certs114_182 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_182 = true := by
  decide +kernel

theorem certs114_183 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_183 = true := by
  decide +kernel

end Collatz
