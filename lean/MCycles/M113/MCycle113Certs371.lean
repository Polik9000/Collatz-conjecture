import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1480..1483
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1480 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1480 = true := by
  decide +kernel

theorem certs113_1481 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1481 = true := by
  decide +kernel

theorem certs113_1482 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1482 = true := by
  decide +kernel

theorem certs113_1483 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1483 = true := by
  decide +kernel

end Collatz
