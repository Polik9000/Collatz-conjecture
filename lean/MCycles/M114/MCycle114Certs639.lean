import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2552..2555
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2552 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2552 = true := by
  decide +kernel

theorem certs114_2553 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2553 = true := by
  decide +kernel

theorem certs114_2554 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2554 = true := by
  decide +kernel

theorem certs114_2555 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2555 = true := by
  decide +kernel

end Collatz
