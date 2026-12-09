import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1448..1451
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1448 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1448 = true := by
  decide +kernel

theorem certs113_1449 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1449 = true := by
  decide +kernel

theorem certs113_1450 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1450 = true := by
  decide +kernel

theorem certs113_1451 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1451 = true := by
  decide +kernel

end Collatz
