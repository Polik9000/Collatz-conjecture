import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2736..2739
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2736 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2736 = true := by
  decide +kernel

theorem certs114_2737 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2737 = true := by
  decide +kernel

theorem certs114_2738 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2738 = true := by
  decide +kernel

theorem certs114_2739 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2739 = true := by
  decide +kernel

end Collatz
