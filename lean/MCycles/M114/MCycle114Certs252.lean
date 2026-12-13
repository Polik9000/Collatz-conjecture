import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1004..1007
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1004 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1004 = true := by
  decide +kernel

theorem certs114_1005 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1005 = true := by
  decide +kernel

theorem certs114_1006 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1006 = true := by
  decide +kernel

theorem certs114_1007 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1007 = true := by
  decide +kernel

end Collatz
