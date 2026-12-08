import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1328..1331
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1328 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1328 = true := by
  decide +kernel

theorem certs113_1329 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1329 = true := by
  decide +kernel

theorem certs113_1330 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1330 = true := by
  decide +kernel

theorem certs113_1331 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1331 = true := by
  decide +kernel

end Collatz
