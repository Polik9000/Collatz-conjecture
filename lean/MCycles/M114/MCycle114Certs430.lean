import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1716..1719
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1716 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1716 = true := by
  decide +kernel

theorem certs114_1717 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1717 = true := by
  decide +kernel

theorem certs114_1718 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1718 = true := by
  decide +kernel

theorem certs114_1719 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1719 = true := by
  decide +kernel

end Collatz
