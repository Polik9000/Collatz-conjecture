import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2160..2163
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2160 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2160 = true := by
  decide +kernel

theorem certs114_2161 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2161 = true := by
  decide +kernel

theorem certs114_2162 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2162 = true := by
  decide +kernel

theorem certs114_2163 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2163 = true := by
  decide +kernel

end Collatz
