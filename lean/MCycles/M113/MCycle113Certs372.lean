import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1484..1487
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1484 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1484 = true := by
  decide +kernel

theorem certs113_1485 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1485 = true := by
  decide +kernel

theorem certs113_1486 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1486 = true := by
  decide +kernel

theorem certs113_1487 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1487 = true := by
  decide +kernel

end Collatz
