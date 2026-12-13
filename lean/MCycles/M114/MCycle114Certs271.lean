import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1080..1083
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1080 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1080 = true := by
  decide +kernel

theorem certs114_1081 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1081 = true := by
  decide +kernel

theorem certs114_1082 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1082 = true := by
  decide +kernel

theorem certs114_1083 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1083 = true := by
  decide +kernel

end Collatz
