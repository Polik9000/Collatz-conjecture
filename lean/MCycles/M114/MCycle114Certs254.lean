import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1012..1015
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1012 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1012 = true := by
  decide +kernel

theorem certs114_1013 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1013 = true := by
  decide +kernel

theorem certs114_1014 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1014 = true := by
  decide +kernel

theorem certs114_1015 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1015 = true := by
  decide +kernel

end Collatz
