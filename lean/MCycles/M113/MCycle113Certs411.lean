import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1640..1643
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1640 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1640 = true := by
  decide +kernel

theorem certs113_1641 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1641 = true := by
  decide +kernel

theorem certs113_1642 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1642 = true := by
  decide +kernel

theorem certs113_1643 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1643 = true := by
  decide +kernel

end Collatz
