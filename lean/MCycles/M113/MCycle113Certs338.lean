import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1348..1351
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1348 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1348 = true := by
  decide +kernel

theorem certs113_1349 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1349 = true := by
  decide +kernel

theorem certs113_1350 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1350 = true := by
  decide +kernel

theorem certs113_1351 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1351 = true := by
  decide +kernel

end Collatz
