import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1440..1443
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1440 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1440 = true := by
  decide +kernel

theorem certs113_1441 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1441 = true := by
  decide +kernel

theorem certs113_1442 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1442 = true := by
  decide +kernel

theorem certs113_1443 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1443 = true := by
  decide +kernel

end Collatz
