import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1540..1543
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1540 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1540 = true := by
  decide +kernel

theorem certs113_1541 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1541 = true := by
  decide +kernel

theorem certs113_1542 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1542 = true := by
  decide +kernel

theorem certs113_1543 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1543 = true := by
  decide +kernel

end Collatz
