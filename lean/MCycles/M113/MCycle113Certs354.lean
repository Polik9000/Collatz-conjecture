import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1412..1415
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1412 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1412 = true := by
  decide +kernel

theorem certs113_1413 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1413 = true := by
  decide +kernel

theorem certs113_1414 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1414 = true := by
  decide +kernel

theorem certs113_1415 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1415 = true := by
  decide +kernel

end Collatz
