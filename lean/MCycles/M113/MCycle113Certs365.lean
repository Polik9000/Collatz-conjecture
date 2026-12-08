import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1456..1459
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1456 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1456 = true := by
  decide +kernel

theorem certs113_1457 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1457 = true := by
  decide +kernel

theorem certs113_1458 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1458 = true := by
  decide +kernel

theorem certs113_1459 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1459 = true := by
  decide +kernel

end Collatz
