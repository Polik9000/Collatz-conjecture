import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2144..2147
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2144 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2144 = true := by
  decide +kernel

theorem certs114_2145 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2145 = true := by
  decide +kernel

theorem certs114_2146 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2146 = true := by
  decide +kernel

theorem certs114_2147 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2147 = true := by
  decide +kernel

end Collatz
