import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 928..931
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_928 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_928 = true := by
  decide +kernel

theorem certs114_929 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_929 = true := by
  decide +kernel

theorem certs114_930 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_930 = true := by
  decide +kernel

theorem certs114_931 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_931 = true := by
  decide +kernel

end Collatz
