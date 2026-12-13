import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 352..355
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_352 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_352 = true := by
  decide +kernel

theorem certs114_353 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_353 = true := by
  decide +kernel

theorem certs114_354 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_354 = true := by
  decide +kernel

theorem certs114_355 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_355 = true := by
  decide +kernel

end Collatz
