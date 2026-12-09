import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1496..1499
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1496 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1496 = true := by
  decide +kernel

theorem certs113_1497 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1497 = true := by
  decide +kernel

theorem certs113_1498 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1498 = true := by
  decide +kernel

theorem certs113_1499 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1499 = true := by
  decide +kernel

end Collatz
