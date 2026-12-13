import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 88..91
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_88 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_88 = true := by
  decide +kernel

theorem certs114_89 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_89 = true := by
  decide +kernel

theorem certs114_90 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_90 = true := by
  decide +kernel

theorem certs114_91 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_91 = true := by
  decide +kernel

end Collatz
