import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1216..1219
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1216 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1216 = true := by
  decide +kernel

theorem certs113_1217 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1217 = true := by
  decide +kernel

theorem certs113_1218 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1218 = true := by
  decide +kernel

theorem certs113_1219 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1219 = true := by
  decide +kernel

end Collatz
