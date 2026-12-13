import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 836..839
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_836 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_836 = true := by
  decide +kernel

theorem certs114_837 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_837 = true := by
  decide +kernel

theorem certs114_838 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_838 = true := by
  decide +kernel

theorem certs114_839 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_839 = true := by
  decide +kernel

end Collatz
