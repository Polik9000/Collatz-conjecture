import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1460..1463
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1460 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1460 = true := by
  decide +kernel

theorem certs113_1461 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1461 = true := by
  decide +kernel

theorem certs113_1462 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1462 = true := by
  decide +kernel

theorem certs113_1463 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1463 = true := by
  decide +kernel

end Collatz
