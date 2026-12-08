import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1696..1699
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1696 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1696 = true := by
  decide +kernel

theorem certs113_1697 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1697 = true := by
  decide +kernel

theorem certs113_1698 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1698 = true := by
  decide +kernel

theorem certs113_1699 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1699 = true := by
  decide +kernel

end Collatz
