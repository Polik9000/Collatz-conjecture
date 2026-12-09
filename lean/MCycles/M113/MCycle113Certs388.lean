import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1548..1551
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1548 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1548 = true := by
  decide +kernel

theorem certs113_1549 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1549 = true := by
  decide +kernel

theorem certs113_1550 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1550 = true := by
  decide +kernel

theorem certs113_1551 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1551 = true := by
  decide +kernel

end Collatz
