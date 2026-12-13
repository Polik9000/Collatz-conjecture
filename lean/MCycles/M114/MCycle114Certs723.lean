import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2888..2891
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2888 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2888 = true := by
  decide +kernel

theorem certs114_2889 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2889 = true := by
  decide +kernel

theorem certs114_2890 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2890 = true := by
  decide +kernel

theorem certs114_2891 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2891 = true := by
  decide +kernel

end Collatz
