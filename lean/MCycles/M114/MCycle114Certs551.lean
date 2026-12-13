import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2200..2203
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2200 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2200 = true := by
  decide +kernel

theorem certs114_2201 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2201 = true := by
  decide +kernel

theorem certs114_2202 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2202 = true := by
  decide +kernel

theorem certs114_2203 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2203 = true := by
  decide +kernel

end Collatz
