import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2444..2447
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2444 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2444 = true := by
  decide +kernel

theorem certs114_2445 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2445 = true := by
  decide +kernel

theorem certs114_2446 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2446 = true := by
  decide +kernel

theorem certs114_2447 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2447 = true := by
  decide +kernel

end Collatz
