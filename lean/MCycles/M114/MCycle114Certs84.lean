import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 332..335
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_332 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_332 = true := by
  decide +kernel

theorem certs114_333 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_333 = true := by
  decide +kernel

theorem certs114_334 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_334 = true := by
  decide +kernel

theorem certs114_335 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_335 = true := by
  decide +kernel

end Collatz
