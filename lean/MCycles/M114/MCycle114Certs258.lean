import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1028..1031
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1028 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1028 = true := by
  decide +kernel

theorem certs114_1029 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1029 = true := by
  decide +kernel

theorem certs114_1030 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1030 = true := by
  decide +kernel

theorem certs114_1031 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1031 = true := by
  decide +kernel

end Collatz
