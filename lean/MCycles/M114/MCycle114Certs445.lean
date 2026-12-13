import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1776..1779
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1776 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1776 = true := by
  decide +kernel

theorem certs114_1777 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1777 = true := by
  decide +kernel

theorem certs114_1778 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1778 = true := by
  decide +kernel

theorem certs114_1779 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1779 = true := by
  decide +kernel

end Collatz
