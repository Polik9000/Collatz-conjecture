import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 96..99
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_96 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_96 = true := by
  decide +kernel

theorem certs114_97 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_97 = true := by
  decide +kernel

theorem certs114_98 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_98 = true := by
  decide +kernel

theorem certs114_99 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_99 = true := by
  decide +kernel

end Collatz
