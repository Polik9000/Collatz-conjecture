import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1056..1059
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1056 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1056 = true := by
  decide +kernel

theorem certs114_1057 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1057 = true := by
  decide +kernel

theorem certs114_1058 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1058 = true := by
  decide +kernel

theorem certs114_1059 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1059 = true := by
  decide +kernel

end Collatz
