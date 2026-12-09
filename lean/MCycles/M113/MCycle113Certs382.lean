import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1524..1527
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1524 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1524 = true := by
  decide +kernel

theorem certs113_1525 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1525 = true := by
  decide +kernel

theorem certs113_1526 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1526 = true := by
  decide +kernel

theorem certs113_1527 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1527 = true := by
  decide +kernel

end Collatz
