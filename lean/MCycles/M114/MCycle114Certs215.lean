import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 856..859
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_856 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_856 = true := by
  decide +kernel

theorem certs114_857 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_857 = true := by
  decide +kernel

theorem certs114_858 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_858 = true := by
  decide +kernel

theorem certs114_859 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_859 = true := by
  decide +kernel

end Collatz
