import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 184..187
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_184 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_184 = true := by
  decide +kernel

theorem certs114_185 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_185 = true := by
  decide +kernel

theorem certs114_186 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_186 = true := by
  decide +kernel

theorem certs114_187 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_187 = true := by
  decide +kernel

end Collatz
