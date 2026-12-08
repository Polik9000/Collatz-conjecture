import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1336..1339
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1336 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1336 = true := by
  decide +kernel

theorem certs113_1337 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1337 = true := by
  decide +kernel

theorem certs113_1338 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1338 = true := by
  decide +kernel

theorem certs113_1339 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1339 = true := by
  decide +kernel

end Collatz
