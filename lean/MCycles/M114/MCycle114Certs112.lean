import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 444..447
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_444 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_444 = true := by
  decide +kernel

theorem certs114_445 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_445 = true := by
  decide +kernel

theorem certs114_446 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_446 = true := by
  decide +kernel

theorem certs114_447 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_447 = true := by
  decide +kernel

end Collatz
