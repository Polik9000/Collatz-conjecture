import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2248..2251
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2248 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2248 = true := by
  decide +kernel

theorem certs114_2249 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2249 = true := by
  decide +kernel

theorem certs114_2250 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2250 = true := by
  decide +kernel

theorem certs114_2251 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2251 = true := by
  decide +kernel

end Collatz
