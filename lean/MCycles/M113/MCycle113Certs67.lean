import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 264..267
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_264 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_264 = true := by
  decide +kernel

theorem certs113_265 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_265 = true := by
  decide +kernel

theorem certs113_266 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_266 = true := by
  decide +kernel

theorem certs113_267 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_267 = true := by
  decide +kernel

end Collatz
