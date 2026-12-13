import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2028..2031
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2028 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2028 = true := by
  decide +kernel

theorem certs114_2029 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2029 = true := by
  decide +kernel

theorem certs114_2030 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2030 = true := by
  decide +kernel

theorem certs114_2031 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2031 = true := by
  decide +kernel

end Collatz
