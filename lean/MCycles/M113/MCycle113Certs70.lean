import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 276..279
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_276 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_276 = true := by
  decide +kernel

theorem certs113_277 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_277 = true := by
  decide +kernel

theorem certs113_278 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_278 = true := by
  decide +kernel

theorem certs113_279 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_279 = true := by
  decide +kernel

end Collatz
