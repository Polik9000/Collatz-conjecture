import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1604..1607
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1604 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1604 = true := by
  decide +kernel

theorem certs113_1605 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1605 = true := by
  decide +kernel

theorem certs113_1606 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1606 = true := by
  decide +kernel

theorem certs113_1607 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1607 = true := by
  decide +kernel

end Collatz
