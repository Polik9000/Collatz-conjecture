import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 152..155
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_152 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_152 = true := by
  decide +kernel

theorem certs114_153 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_153 = true := by
  decide +kernel

theorem certs114_154 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_154 = true := by
  decide +kernel

theorem certs114_155 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_155 = true := by
  decide +kernel

end Collatz
