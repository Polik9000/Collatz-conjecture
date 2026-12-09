import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 344..347
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_344 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_344 = true := by
  decide +kernel

theorem certs113_345 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_345 = true := by
  decide +kernel

theorem certs113_346 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_346 = true := by
  decide +kernel

theorem certs113_347 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_347 = true := by
  decide +kernel

end Collatz
