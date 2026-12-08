import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1612..1615
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1612 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1612 = true := by
  decide +kernel

theorem certs113_1613 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1613 = true := by
  decide +kernel

theorem certs113_1614 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1614 = true := by
  decide +kernel

theorem certs113_1615 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1615 = true := by
  decide +kernel

end Collatz
