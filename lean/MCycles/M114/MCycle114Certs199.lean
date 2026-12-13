import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 792..795
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_792 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_792 = true := by
  decide +kernel

theorem certs114_793 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_793 = true := by
  decide +kernel

theorem certs114_794 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_794 = true := by
  decide +kernel

theorem certs114_795 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_795 = true := by
  decide +kernel

end Collatz
