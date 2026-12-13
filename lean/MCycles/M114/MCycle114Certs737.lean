import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2944..2947
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2944 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2944 = true := by
  decide +kernel

theorem certs114_2945 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2945 = true := by
  decide +kernel

theorem certs114_2946 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2946 = true := by
  decide +kernel

theorem certs114_2947 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2947 = true := by
  decide +kernel

end Collatz
