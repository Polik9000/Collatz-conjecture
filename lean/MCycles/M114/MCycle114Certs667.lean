import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2664..2667
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2664 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2664 = true := by
  decide +kernel

theorem certs114_2665 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2665 = true := by
  decide +kernel

theorem certs114_2666 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2666 = true := by
  decide +kernel

theorem certs114_2667 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2667 = true := by
  decide +kernel

end Collatz
