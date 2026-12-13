import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 84..87
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_84 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_84 = true := by
  decide +kernel

theorem certs114_85 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_85 = true := by
  decide +kernel

theorem certs114_86 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_86 = true := by
  decide +kernel

theorem certs114_87 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_87 = true := by
  decide +kernel

end Collatz
