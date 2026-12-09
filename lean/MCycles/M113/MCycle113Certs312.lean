import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1244..1247
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1244 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1244 = true := by
  decide +kernel

theorem certs113_1245 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1245 = true := by
  decide +kernel

theorem certs113_1246 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1246 = true := by
  decide +kernel

theorem certs113_1247 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1247 = true := by
  decide +kernel

end Collatz
