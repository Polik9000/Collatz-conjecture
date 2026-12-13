import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2584..2587
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2584 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2584 = true := by
  decide +kernel

theorem certs114_2585 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2585 = true := by
  decide +kernel

theorem certs114_2586 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2586 = true := by
  decide +kernel

theorem certs114_2587 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2587 = true := by
  decide +kernel

end Collatz
