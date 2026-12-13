import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 140..143
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_140 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_140 = true := by
  decide +kernel

theorem certs114_141 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_141 = true := by
  decide +kernel

theorem certs114_142 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_142 = true := by
  decide +kernel

theorem certs114_143 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_143 = true := by
  decide +kernel

end Collatz
