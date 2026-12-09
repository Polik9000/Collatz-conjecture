import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1292..1295
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1292 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1292 = true := by
  decide +kernel

theorem certs113_1293 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1293 = true := by
  decide +kernel

theorem certs113_1294 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1294 = true := by
  decide +kernel

theorem certs113_1295 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1295 = true := by
  decide +kernel

end Collatz
