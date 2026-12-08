import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1372..1375
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1372 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1372 = true := by
  decide +kernel

theorem certs113_1373 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1373 = true := by
  decide +kernel

theorem certs113_1374 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1374 = true := by
  decide +kernel

theorem certs113_1375 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1375 = true := by
  decide +kernel

end Collatz
