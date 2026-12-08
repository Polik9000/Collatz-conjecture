import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1488..1491
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1488 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1488 = true := by
  decide +kernel

theorem certs113_1489 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1489 = true := by
  decide +kernel

theorem certs113_1490 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1490 = true := by
  decide +kernel

theorem certs113_1491 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1491 = true := by
  decide +kernel

end Collatz
