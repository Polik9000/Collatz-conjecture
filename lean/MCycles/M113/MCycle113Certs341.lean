import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1360..1363
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1360 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1360 = true := by
  decide +kernel

theorem certs113_1361 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1361 = true := by
  decide +kernel

theorem certs113_1362 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1362 = true := by
  decide +kernel

theorem certs113_1363 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1363 = true := by
  decide +kernel

end Collatz
