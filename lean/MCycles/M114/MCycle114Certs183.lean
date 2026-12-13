import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 728..731
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_728 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_728 = true := by
  decide +kernel

theorem certs114_729 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_729 = true := by
  decide +kernel

theorem certs114_730 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_730 = true := by
  decide +kernel

theorem certs114_731 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_731 = true := by
  decide +kernel

end Collatz
