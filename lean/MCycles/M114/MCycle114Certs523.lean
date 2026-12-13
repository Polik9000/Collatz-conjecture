import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2088..2091
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2088 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2088 = true := by
  decide +kernel

theorem certs114_2089 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2089 = true := by
  decide +kernel

theorem certs114_2090 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2090 = true := by
  decide +kernel

theorem certs114_2091 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2091 = true := by
  decide +kernel

end Collatz
