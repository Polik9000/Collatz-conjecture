import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 44..47
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_44 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_44 = true := by
  decide +kernel

theorem certs114_45 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_45 = true := by
  decide +kernel

theorem certs114_46 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_46 = true := by
  decide +kernel

theorem certs114_47 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_47 = true := by
  decide +kernel

end Collatz
