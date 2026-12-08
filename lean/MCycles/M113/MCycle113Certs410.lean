import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1636..1639
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1636 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1636 = true := by
  decide +kernel

theorem certs113_1637 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1637 = true := by
  decide +kernel

theorem certs113_1638 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1638 = true := by
  decide +kernel

theorem certs113_1639 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1639 = true := by
  decide +kernel

end Collatz
