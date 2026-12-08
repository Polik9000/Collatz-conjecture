import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 280..283
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_280 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_280 = true := by
  decide +kernel

theorem certs113_281 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_281 = true := by
  decide +kernel

theorem certs113_282 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_282 = true := by
  decide +kernel

theorem certs113_283 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_283 = true := by
  decide +kernel

end Collatz
