import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1516..1519
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1516 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1516 = true := by
  decide +kernel

theorem certs113_1517 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1517 = true := by
  decide +kernel

theorem certs113_1518 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1518 = true := by
  decide +kernel

theorem certs113_1519 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1519 = true := by
  decide +kernel

end Collatz
