import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1572..1575
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1572 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1572 = true := by
  decide +kernel

theorem certs113_1573 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1573 = true := by
  decide +kernel

theorem certs113_1574 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1574 = true := by
  decide +kernel

theorem certs113_1575 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1575 = true := by
  decide +kernel

end Collatz
