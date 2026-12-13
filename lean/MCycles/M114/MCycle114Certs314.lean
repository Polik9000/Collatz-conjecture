import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1252..1255
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1252 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1252 = true := by
  decide +kernel

theorem certs114_1253 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1253 = true := by
  decide +kernel

theorem certs114_1254 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1254 = true := by
  decide +kernel

theorem certs114_1255 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1255 = true := by
  decide +kernel

end Collatz
