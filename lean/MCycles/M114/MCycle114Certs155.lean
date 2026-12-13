import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 616..619
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_616 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_616 = true := by
  decide +kernel

theorem certs114_617 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_617 = true := by
  decide +kernel

theorem certs114_618 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_618 = true := by
  decide +kernel

theorem certs114_619 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_619 = true := by
  decide +kernel

end Collatz
