import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 52..55
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_52 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_52 = true := by
  decide +kernel

theorem certs114_53 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_53 = true := by
  decide +kernel

theorem certs114_54 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_54 = true := by
  decide +kernel

theorem certs114_55 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_55 = true := by
  decide +kernel

end Collatz
