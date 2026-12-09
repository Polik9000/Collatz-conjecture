import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1176..1179
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1176 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1176 = true := by
  decide +kernel

theorem certs113_1177 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1177 = true := by
  decide +kernel

theorem certs113_1178 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1178 = true := by
  decide +kernel

theorem certs113_1179 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1179 = true := by
  decide +kernel

end Collatz
