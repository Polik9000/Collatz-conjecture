import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1008..1011
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1008 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1008 = true := by
  decide +kernel

theorem certs114_1009 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1009 = true := by
  decide +kernel

theorem certs114_1010 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1010 = true := by
  decide +kernel

theorem certs114_1011 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1011 = true := by
  decide +kernel

end Collatz
