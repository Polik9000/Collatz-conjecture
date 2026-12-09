import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 364..367
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_364 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_364 = true := by
  decide +kernel

theorem certs113_365 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_365 = true := by
  decide +kernel

theorem certs113_366 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_366 = true := by
  decide +kernel

theorem certs113_367 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_367 = true := by
  decide +kernel

end Collatz
