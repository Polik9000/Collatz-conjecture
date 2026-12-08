import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1520..1523
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1520 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1520 = true := by
  decide +kernel

theorem certs113_1521 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1521 = true := by
  decide +kernel

theorem certs113_1522 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1522 = true := by
  decide +kernel

theorem certs113_1523 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1523 = true := by
  decide +kernel

end Collatz
