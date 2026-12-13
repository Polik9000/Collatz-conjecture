import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1040..1043
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1040 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1040 = true := by
  decide +kernel

theorem certs114_1041 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1041 = true := by
  decide +kernel

theorem certs114_1042 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1042 = true := by
  decide +kernel

theorem certs114_1043 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1043 = true := by
  decide +kernel

end Collatz
