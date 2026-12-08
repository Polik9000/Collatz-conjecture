import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 464..467
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_464 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_464 = true := by
  decide +kernel

theorem certs113_465 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_465 = true := by
  decide +kernel

theorem certs113_466 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_466 = true := by
  decide +kernel

theorem certs113_467 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_467 = true := by
  decide +kernel

end Collatz
