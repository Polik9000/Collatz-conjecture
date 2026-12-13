import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 172..175
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_172 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_172 = true := by
  decide +kernel

theorem certs114_173 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_173 = true := by
  decide +kernel

theorem certs114_174 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_174 = true := by
  decide +kernel

theorem certs114_175 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_175 = true := by
  decide +kernel

end Collatz
