import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2680..2683
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2680 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2680 = true := by
  decide +kernel

theorem certs114_2681 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2681 = true := by
  decide +kernel

theorem certs114_2682 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2682 = true := by
  decide +kernel

theorem certs114_2683 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2683 = true := by
  decide +kernel

end Collatz
