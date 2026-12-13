import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 760..763
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_760 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_760 = true := by
  decide +kernel

theorem certs114_761 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_761 = true := by
  decide +kernel

theorem certs114_762 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_762 = true := by
  decide +kernel

theorem certs114_763 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_763 = true := by
  decide +kernel

end Collatz
