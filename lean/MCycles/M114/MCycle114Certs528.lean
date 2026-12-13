import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2108..2111
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2108 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2108 = true := by
  decide +kernel

theorem certs114_2109 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2109 = true := by
  decide +kernel

theorem certs114_2110 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2110 = true := by
  decide +kernel

theorem certs114_2111 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2111 = true := by
  decide +kernel

end Collatz
