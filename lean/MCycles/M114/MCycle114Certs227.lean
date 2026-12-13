import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 904..907
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_904 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_904 = true := by
  decide +kernel

theorem certs114_905 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_905 = true := by
  decide +kernel

theorem certs114_906 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_906 = true := by
  decide +kernel

theorem certs114_907 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_907 = true := by
  decide +kernel

end Collatz
