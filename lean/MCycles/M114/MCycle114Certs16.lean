import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 60..63
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_60 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_60 = true := by
  decide +kernel

theorem certs114_61 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_61 = true := by
  decide +kernel

theorem certs114_62 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_62 = true := by
  decide +kernel

theorem certs114_63 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_63 = true := by
  decide +kernel

end Collatz
