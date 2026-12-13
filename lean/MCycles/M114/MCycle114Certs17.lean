import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 64..67
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_64 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_64 = true := by
  decide +kernel

theorem certs114_65 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_65 = true := by
  decide +kernel

theorem certs114_66 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_66 = true := by
  decide +kernel

theorem certs114_67 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_67 = true := by
  decide +kernel

end Collatz
