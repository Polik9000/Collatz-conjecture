import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1268..1271
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1268 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1268 = true := by
  decide +kernel

theorem certs113_1269 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1269 = true := by
  decide +kernel

theorem certs113_1270 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1270 = true := by
  decide +kernel

theorem certs113_1271 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1271 = true := by
  decide +kernel

end Collatz
