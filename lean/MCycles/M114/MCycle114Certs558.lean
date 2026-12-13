import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2228..2231
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2228 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2228 = true := by
  decide +kernel

theorem certs114_2229 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2229 = true := by
  decide +kernel

theorem certs114_2230 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2230 = true := by
  decide +kernel

theorem certs114_2231 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2231 = true := by
  decide +kernel

end Collatz
