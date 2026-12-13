import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 892..895
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_892 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_892 = true := by
  decide +kernel

theorem certs114_893 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_893 = true := by
  decide +kernel

theorem certs114_894 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_894 = true := by
  decide +kernel

theorem certs114_895 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_895 = true := by
  decide +kernel

end Collatz
