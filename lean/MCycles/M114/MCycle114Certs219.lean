import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 872..875
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_872 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_872 = true := by
  decide +kernel

theorem certs114_873 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_873 = true := by
  decide +kernel

theorem certs114_874 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_874 = true := by
  decide +kernel

theorem certs114_875 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_875 = true := by
  decide +kernel

end Collatz
