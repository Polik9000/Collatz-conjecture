import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1396..1399
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1396 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1396 = true := by
  decide +kernel

theorem certs113_1397 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1397 = true := by
  decide +kernel

theorem certs113_1398 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1398 = true := by
  decide +kernel

theorem certs113_1399 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1399 = true := by
  decide +kernel

end Collatz
