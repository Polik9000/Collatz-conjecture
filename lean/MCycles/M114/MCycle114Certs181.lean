import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 720..723
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_720 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_720 = true := by
  decide +kernel

theorem certs114_721 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_721 = true := by
  decide +kernel

theorem certs114_722 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_722 = true := by
  decide +kernel

theorem certs114_723 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_723 = true := by
  decide +kernel

end Collatz
