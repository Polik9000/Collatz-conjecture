import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1920..1923
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1920 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1920 = true := by
  decide +kernel

theorem certs114_1921 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1921 = true := by
  decide +kernel

theorem certs114_1922 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1922 = true := by
  decide +kernel

theorem certs114_1923 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1923 = true := by
  decide +kernel

end Collatz
