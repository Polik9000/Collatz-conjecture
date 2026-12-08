import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1556..1559
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1556 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1556 = true := by
  decide +kernel

theorem certs113_1557 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1557 = true := by
  decide +kernel

theorem certs113_1558 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1558 = true := by
  decide +kernel

theorem certs113_1559 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1559 = true := by
  decide +kernel

end Collatz
