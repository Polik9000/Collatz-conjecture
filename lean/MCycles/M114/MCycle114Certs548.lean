import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2188..2191
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2188 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2188 = true := by
  decide +kernel

theorem certs114_2189 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2189 = true := by
  decide +kernel

theorem certs114_2190 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2190 = true := by
  decide +kernel

theorem certs114_2191 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2191 = true := by
  decide +kernel

end Collatz
