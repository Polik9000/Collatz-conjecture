import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 144..147
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_144 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_144 = true := by
  decide +kernel

theorem certs114_145 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_145 = true := by
  decide +kernel

theorem certs114_146 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_146 = true := by
  decide +kernel

theorem certs114_147 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_147 = true := by
  decide +kernel

end Collatz
