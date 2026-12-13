import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 896..899
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_896 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_896 = true := by
  decide +kernel

theorem certs114_897 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_897 = true := by
  decide +kernel

theorem certs114_898 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_898 = true := by
  decide +kernel

theorem certs114_899 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_899 = true := by
  decide +kernel

end Collatz
