import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 512..515
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_512 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_512 = true := by
  decide +kernel

theorem certs114_513 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_513 = true := by
  decide +kernel

theorem certs114_514 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_514 = true := by
  decide +kernel

theorem certs114_515 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_515 = true := by
  decide +kernel

end Collatz
