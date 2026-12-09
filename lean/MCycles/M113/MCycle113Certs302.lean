import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1204..1207
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1204 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1204 = true := by
  decide +kernel

theorem certs113_1205 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1205 = true := by
  decide +kernel

theorem certs113_1206 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1206 = true := by
  decide +kernel

theorem certs113_1207 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1207 = true := by
  decide +kernel

end Collatz
