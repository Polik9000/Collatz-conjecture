import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 704..707
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_704 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_704 = true := by
  decide +kernel

theorem certs114_705 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_705 = true := by
  decide +kernel

theorem certs114_706 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_706 = true := by
  decide +kernel

theorem certs114_707 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_707 = true := by
  decide +kernel

end Collatz
