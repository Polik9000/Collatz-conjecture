import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2240..2243
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2240 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2240 = true := by
  decide +kernel

theorem certs114_2241 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2241 = true := by
  decide +kernel

theorem certs114_2242 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2242 = true := by
  decide +kernel

theorem certs114_2243 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2243 = true := by
  decide +kernel

end Collatz
