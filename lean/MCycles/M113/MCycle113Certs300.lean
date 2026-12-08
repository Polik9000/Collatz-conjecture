import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1196..1199
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1196 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1196 = true := by
  decide +kernel

theorem certs113_1197 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1197 = true := by
  decide +kernel

theorem certs113_1198 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1198 = true := by
  decide +kernel

theorem certs113_1199 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1199 = true := by
  decide +kernel

end Collatz
