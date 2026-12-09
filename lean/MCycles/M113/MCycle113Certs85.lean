import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 336..339
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_336 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_336 = true := by
  decide +kernel

theorem certs113_337 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_337 = true := by
  decide +kernel

theorem certs113_338 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_338 = true := by
  decide +kernel

theorem certs113_339 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_339 = true := by
  decide +kernel

end Collatz
