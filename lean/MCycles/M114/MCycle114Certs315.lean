import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1256..1259
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1256 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1256 = true := by
  decide +kernel

theorem certs114_1257 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1257 = true := by
  decide +kernel

theorem certs114_1258 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1258 = true := by
  decide +kernel

theorem certs114_1259 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1259 = true := by
  decide +kernel

end Collatz
