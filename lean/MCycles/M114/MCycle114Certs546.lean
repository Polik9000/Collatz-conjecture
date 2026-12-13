import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2180..2183
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2180 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2180 = true := by
  decide +kernel

theorem certs114_2181 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2181 = true := by
  decide +kernel

theorem certs114_2182 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2182 = true := by
  decide +kernel

theorem certs114_2183 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2183 = true := by
  decide +kernel

end Collatz
