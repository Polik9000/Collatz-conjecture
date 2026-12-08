import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1376..1379
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1376 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1376 = true := by
  decide +kernel

theorem certs113_1377 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1377 = true := by
  decide +kernel

theorem certs113_1378 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1378 = true := by
  decide +kernel

theorem certs113_1379 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1379 = true := by
  decide +kernel

end Collatz
