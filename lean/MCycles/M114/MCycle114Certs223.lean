import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 888..891
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_888 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_888 = true := by
  decide +kernel

theorem certs114_889 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_889 = true := by
  decide +kernel

theorem certs114_890 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_890 = true := by
  decide +kernel

theorem certs114_891 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_891 = true := by
  decide +kernel

end Collatz
