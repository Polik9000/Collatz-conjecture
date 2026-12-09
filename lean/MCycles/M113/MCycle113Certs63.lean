import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 248..251
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_248 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_248 = true := by
  decide +kernel

theorem certs113_249 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_249 = true := by
  decide +kernel

theorem certs113_250 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_250 = true := by
  decide +kernel

theorem certs113_251 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_251 = true := by
  decide +kernel

end Collatz
