import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1016..1019
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1016 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1016 = true := by
  decide +kernel

theorem certs114_1017 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1017 = true := by
  decide +kernel

theorem certs114_1018 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1018 = true := by
  decide +kernel

theorem certs114_1019 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1019 = true := by
  decide +kernel

end Collatz
