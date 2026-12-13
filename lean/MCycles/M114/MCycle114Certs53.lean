import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 208..211
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_208 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_208 = true := by
  decide +kernel

theorem certs114_209 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_209 = true := by
  decide +kernel

theorem certs114_210 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_210 = true := by
  decide +kernel

theorem certs114_211 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_211 = true := by
  decide +kernel

end Collatz
