import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2164..2167
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2164 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2164 = true := by
  decide +kernel

theorem certs114_2165 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2165 = true := by
  decide +kernel

theorem certs114_2166 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2166 = true := by
  decide +kernel

theorem certs114_2167 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2167 = true := by
  decide +kernel

end Collatz
