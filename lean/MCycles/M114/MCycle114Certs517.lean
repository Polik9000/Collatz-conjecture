import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2064..2067
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2064 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2064 = true := by
  decide +kernel

theorem certs114_2065 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2065 = true := by
  decide +kernel

theorem certs114_2066 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2066 = true := by
  decide +kernel

theorem certs114_2067 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2067 = true := by
  decide +kernel

end Collatz
