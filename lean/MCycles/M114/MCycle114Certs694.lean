import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2772..2775
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2772 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2772 = true := by
  decide +kernel

theorem certs114_2773 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2773 = true := by
  decide +kernel

theorem certs114_2774 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2774 = true := by
  decide +kernel

theorem certs114_2775 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2775 = true := by
  decide +kernel

end Collatz
