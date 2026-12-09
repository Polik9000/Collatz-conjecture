import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1444..1447
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1444 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1444 = true := by
  decide +kernel

theorem certs113_1445 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1445 = true := by
  decide +kernel

theorem certs113_1446 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1446 = true := by
  decide +kernel

theorem certs113_1447 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1447 = true := by
  decide +kernel

end Collatz
