import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 108..111
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_108 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_108 = true := by
  decide +kernel

theorem certs114_109 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_109 = true := by
  decide +kernel

theorem certs114_110 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_110 = true := by
  decide +kernel

theorem certs114_111 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_111 = true := by
  decide +kernel

end Collatz
