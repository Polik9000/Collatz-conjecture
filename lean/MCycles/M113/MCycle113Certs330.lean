import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1316..1319
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1316 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1316 = true := by
  decide +kernel

theorem certs113_1317 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1317 = true := by
  decide +kernel

theorem certs113_1318 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1318 = true := by
  decide +kernel

theorem certs113_1319 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1319 = true := by
  decide +kernel

end Collatz
