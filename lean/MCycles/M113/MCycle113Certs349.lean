import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1392..1395
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1392 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1392 = true := by
  decide +kernel

theorem certs113_1393 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1393 = true := by
  decide +kernel

theorem certs113_1394 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1394 = true := by
  decide +kernel

theorem certs113_1395 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1395 = true := by
  decide +kernel

end Collatz
