import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 236..239
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_236 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_236 = true := by
  decide +kernel

theorem certs113_237 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_237 = true := by
  decide +kernel

theorem certs113_238 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_238 = true := by
  decide +kernel

theorem certs113_239 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_239 = true := by
  decide +kernel

end Collatz
