import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1464..1467
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1464 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1464 = true := by
  decide +kernel

theorem certs113_1465 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1465 = true := by
  decide +kernel

theorem certs113_1466 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1466 = true := by
  decide +kernel

theorem certs113_1467 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1467 = true := by
  decide +kernel

end Collatz
