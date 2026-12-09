import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1380..1383
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1380 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1380 = true := by
  decide +kernel

theorem certs113_1381 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1381 = true := by
  decide +kernel

theorem certs113_1382 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1382 = true := by
  decide +kernel

theorem certs113_1383 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1383 = true := by
  decide +kernel

end Collatz
