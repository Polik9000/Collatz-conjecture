import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1544..1547
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1544 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1544 = true := by
  decide +kernel

theorem certs113_1545 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1545 = true := by
  decide +kernel

theorem certs113_1546 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1546 = true := by
  decide +kernel

theorem certs113_1547 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1547 = true := by
  decide +kernel

end Collatz
