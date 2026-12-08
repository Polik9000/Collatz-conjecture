import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1404..1407
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1404 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1404 = true := by
  decide +kernel

theorem certs113_1405 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1405 = true := by
  decide +kernel

theorem certs113_1406 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1406 = true := by
  decide +kernel

theorem certs113_1407 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1407 = true := by
  decide +kernel

end Collatz
