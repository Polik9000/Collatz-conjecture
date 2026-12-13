import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 300..303
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_300 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_300 = true := by
  decide +kernel

theorem certs114_301 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_301 = true := by
  decide +kernel

theorem certs114_302 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_302 = true := by
  decide +kernel

theorem certs114_303 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_303 = true := by
  decide +kernel

end Collatz
