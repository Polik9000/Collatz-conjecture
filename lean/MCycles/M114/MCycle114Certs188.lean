import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 748..751
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_748 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_748 = true := by
  decide +kernel

theorem certs114_749 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_749 = true := by
  decide +kernel

theorem certs114_750 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_750 = true := by
  decide +kernel

theorem certs114_751 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_751 = true := by
  decide +kernel

end Collatz
