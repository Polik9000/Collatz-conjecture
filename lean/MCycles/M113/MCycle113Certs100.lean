import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 396..399
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_396 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_396 = true := by
  decide +kernel

theorem certs113_397 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_397 = true := by
  decide +kernel

theorem certs113_398 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_398 = true := by
  decide +kernel

theorem certs113_399 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_399 = true := by
  decide +kernel

end Collatz
