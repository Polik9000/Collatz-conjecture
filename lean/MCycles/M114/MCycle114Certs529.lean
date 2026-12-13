import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2112..2115
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2112 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2112 = true := by
  decide +kernel

theorem certs114_2113 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2113 = true := by
  decide +kernel

theorem certs114_2114 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2114 = true := by
  decide +kernel

theorem certs114_2115 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2115 = true := by
  decide +kernel

end Collatz
