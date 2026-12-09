import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1688..1691
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1688 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1688 = true := by
  decide +kernel

theorem certs113_1689 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1689 = true := by
  decide +kernel

theorem certs113_1690 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1690 = true := by
  decide +kernel

theorem certs113_1691 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1691 = true := by
  decide +kernel

end Collatz
