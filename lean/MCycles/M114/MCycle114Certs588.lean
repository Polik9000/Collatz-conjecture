import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2348..2351
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2348 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2348 = true := by
  decide +kernel

theorem certs114_2349 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2349 = true := by
  decide +kernel

theorem certs114_2350 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2350 = true := by
  decide +kernel

theorem certs114_2351 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2351 = true := by
  decide +kernel

end Collatz
