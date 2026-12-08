import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1476..1479
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1476 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1476 = true := by
  decide +kernel

theorem certs113_1477 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1477 = true := by
  decide +kernel

theorem certs113_1478 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1478 = true := by
  decide +kernel

theorem certs113_1479 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1479 = true := by
  decide +kernel

end Collatz
