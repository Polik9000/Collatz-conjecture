import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 776..779
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_776 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_776 = true := by
  decide +kernel

theorem certs114_777 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_777 = true := by
  decide +kernel

theorem certs114_778 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_778 = true := by
  decide +kernel

theorem certs114_779 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_779 = true := by
  decide +kernel

end Collatz
