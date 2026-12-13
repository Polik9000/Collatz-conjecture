import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 820..823
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_820 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_820 = true := by
  decide +kernel

theorem certs114_821 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_821 = true := by
  decide +kernel

theorem certs114_822 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_822 = true := by
  decide +kernel

theorem certs114_823 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_823 = true := by
  decide +kernel

end Collatz
