import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 68..71
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_68 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_68 = true := by
  decide +kernel

theorem certs114_69 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_69 = true := by
  decide +kernel

theorem certs114_70 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_70 = true := by
  decide +kernel

theorem certs114_71 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_71 = true := by
  decide +kernel

end Collatz
