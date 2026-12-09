import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1560..1563
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1560 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1560 = true := by
  decide +kernel

theorem certs113_1561 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1561 = true := by
  decide +kernel

theorem certs113_1562 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1562 = true := by
  decide +kernel

theorem certs113_1563 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1563 = true := by
  decide +kernel

end Collatz
