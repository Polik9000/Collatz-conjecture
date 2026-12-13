import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 72..75
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_72 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_72 = true := by
  decide +kernel

theorem certs114_73 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_73 = true := by
  decide +kernel

theorem certs114_74 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_74 = true := by
  decide +kernel

theorem certs114_75 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_75 = true := by
  decide +kernel

end Collatz
