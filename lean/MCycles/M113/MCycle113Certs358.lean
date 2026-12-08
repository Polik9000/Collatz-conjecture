import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1428..1431
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1428 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1428 = true := by
  decide +kernel

theorem certs113_1429 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1429 = true := by
  decide +kernel

theorem certs113_1430 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1430 = true := by
  decide +kernel

theorem certs113_1431 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1431 = true := by
  decide +kernel

end Collatz
