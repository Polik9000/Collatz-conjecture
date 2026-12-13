import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 76..79
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_76 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_76 = true := by
  decide +kernel

theorem certs114_77 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_77 = true := by
  decide +kernel

theorem certs114_78 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_78 = true := by
  decide +kernel

theorem certs114_79 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_79 = true := by
  decide +kernel

end Collatz
