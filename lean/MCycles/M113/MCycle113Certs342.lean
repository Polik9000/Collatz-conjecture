import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1364..1367
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1364 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1364 = true := by
  decide +kernel

theorem certs113_1365 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1365 = true := by
  decide +kernel

theorem certs113_1366 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1366 = true := by
  decide +kernel

theorem certs113_1367 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1367 = true := by
  decide +kernel

end Collatz
