import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1616..1619
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1616 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1616 = true := by
  decide +kernel

theorem certs114_1617 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1617 = true := by
  decide +kernel

theorem certs114_1618 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1618 = true := by
  decide +kernel

theorem certs114_1619 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1619 = true := by
  decide +kernel

end Collatz
