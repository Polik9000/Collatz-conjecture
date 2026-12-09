import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1508..1511
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1508 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1508 = true := by
  decide +kernel

theorem certs113_1509 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1509 = true := by
  decide +kernel

theorem certs113_1510 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1510 = true := by
  decide +kernel

theorem certs113_1511 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1511 = true := by
  decide +kernel

end Collatz
