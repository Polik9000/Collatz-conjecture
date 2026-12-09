import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 284..287
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_284 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_284 = true := by
  decide +kernel

theorem certs113_285 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_285 = true := by
  decide +kernel

theorem certs113_286 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_286 = true := by
  decide +kernel

theorem certs113_287 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_287 = true := by
  decide +kernel

end Collatz
