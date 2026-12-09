import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1220..1223
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1220 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1220 = true := by
  decide +kernel

theorem certs113_1221 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1221 = true := by
  decide +kernel

theorem certs113_1222 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1222 = true := by
  decide +kernel

theorem certs113_1223 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1223 = true := by
  decide +kernel

end Collatz
