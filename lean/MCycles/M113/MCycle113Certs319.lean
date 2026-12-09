import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1272..1275
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1272 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1272 = true := by
  decide +kernel

theorem certs113_1273 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1273 = true := by
  decide +kernel

theorem certs113_1274 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1274 = true := by
  decide +kernel

theorem certs113_1275 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1275 = true := by
  decide +kernel

end Collatz
