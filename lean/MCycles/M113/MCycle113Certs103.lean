import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 408..411
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_408 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_408 = true := by
  decide +kernel

theorem certs113_409 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_409 = true := by
  decide +kernel

theorem certs113_410 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_410 = true := by
  decide +kernel

theorem certs113_411 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_411 = true := by
  decide +kernel

end Collatz
