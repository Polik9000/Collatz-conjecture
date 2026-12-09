import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 316..319
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_316 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_316 = true := by
  decide +kernel

theorem certs113_317 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_317 = true := by
  decide +kernel

theorem certs113_318 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_318 = true := by
  decide +kernel

theorem certs113_319 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_319 = true := by
  decide +kernel

end Collatz
