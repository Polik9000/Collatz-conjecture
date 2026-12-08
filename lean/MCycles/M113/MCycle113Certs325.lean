import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1296..1299
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1296 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1296 = true := by
  decide +kernel

theorem certs113_1297 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1297 = true := by
  decide +kernel

theorem certs113_1298 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1298 = true := by
  decide +kernel

theorem certs113_1299 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1299 = true := by
  decide +kernel

end Collatz
