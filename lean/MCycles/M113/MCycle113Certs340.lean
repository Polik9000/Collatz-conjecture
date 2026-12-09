import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1356..1359
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1356 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1356 = true := by
  decide +kernel

theorem certs113_1357 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1357 = true := by
  decide +kernel

theorem certs113_1358 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1358 = true := by
  decide +kernel

theorem certs113_1359 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1359 = true := by
  decide +kernel

end Collatz
