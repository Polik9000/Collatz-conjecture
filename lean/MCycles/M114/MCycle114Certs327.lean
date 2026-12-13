import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1304..1307
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1304 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1304 = true := by
  decide +kernel

theorem certs114_1305 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1305 = true := by
  decide +kernel

theorem certs114_1306 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1306 = true := by
  decide +kernel

theorem certs114_1307 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1307 = true := by
  decide +kernel

end Collatz
