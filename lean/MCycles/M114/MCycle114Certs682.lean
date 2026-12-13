import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2724..2727
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2724 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2724 = true := by
  decide +kernel

theorem certs114_2725 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2725 = true := by
  decide +kernel

theorem certs114_2726 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2726 = true := by
  decide +kernel

theorem certs114_2727 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2727 = true := by
  decide +kernel

end Collatz
