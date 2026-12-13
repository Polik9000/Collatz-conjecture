import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1212..1215
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1212 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1212 = true := by
  decide +kernel

theorem certs114_1213 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1213 = true := by
  decide +kernel

theorem certs114_1214 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1214 = true := by
  decide +kernel

theorem certs114_1215 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1215 = true := by
  decide +kernel

end Collatz
