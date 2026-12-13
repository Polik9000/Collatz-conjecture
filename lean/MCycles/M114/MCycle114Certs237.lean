import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 944..947
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_944 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_944 = true := by
  decide +kernel

theorem certs114_945 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_945 = true := by
  decide +kernel

theorem certs114_946 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_946 = true := by
  decide +kernel

theorem certs114_947 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_947 = true := by
  decide +kernel

end Collatz
