import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 176..179
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_176 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_176 = true := by
  decide +kernel

theorem certs114_177 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_177 = true := by
  decide +kernel

theorem certs114_178 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_178 = true := by
  decide +kernel

theorem certs114_179 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_179 = true := by
  decide +kernel

end Collatz
