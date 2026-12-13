import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2152..2155
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2152 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2152 = true := by
  decide +kernel

theorem certs114_2153 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2153 = true := by
  decide +kernel

theorem certs114_2154 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2154 = true := by
  decide +kernel

theorem certs114_2155 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2155 = true := by
  decide +kernel

end Collatz
