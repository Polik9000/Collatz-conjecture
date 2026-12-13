import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2060..2063
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2060 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2060 = true := by
  decide +kernel

theorem certs114_2061 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2061 = true := by
  decide +kernel

theorem certs114_2062 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2062 = true := by
  decide +kernel

theorem certs114_2063 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2063 = true := by
  decide +kernel

end Collatz
