import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1944..1947
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1944 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1944 = true := by
  decide +kernel

theorem certs114_1945 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1945 = true := by
  decide +kernel

theorem certs114_1946 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1946 = true := by
  decide +kernel

theorem certs114_1947 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1947 = true := by
  decide +kernel

end Collatz
