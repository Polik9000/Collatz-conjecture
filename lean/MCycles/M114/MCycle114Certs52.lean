import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 204..207
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_204 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_204 = true := by
  decide +kernel

theorem certs114_205 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_205 = true := by
  decide +kernel

theorem certs114_206 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_206 = true := by
  decide +kernel

theorem certs114_207 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_207 = true := by
  decide +kernel

end Collatz
