import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1408..1411
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1408 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1408 = true := by
  decide +kernel

theorem certs113_1409 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1409 = true := by
  decide +kernel

theorem certs113_1410 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1410 = true := by
  decide +kernel

theorem certs113_1411 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1411 = true := by
  decide +kernel

end Collatz
