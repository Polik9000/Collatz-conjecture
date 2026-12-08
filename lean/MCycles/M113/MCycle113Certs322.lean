import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1284..1287
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1284 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1284 = true := by
  decide +kernel

theorem certs113_1285 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1285 = true := by
  decide +kernel

theorem certs113_1286 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1286 = true := by
  decide +kernel

theorem certs113_1287 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1287 = true := by
  decide +kernel

end Collatz
