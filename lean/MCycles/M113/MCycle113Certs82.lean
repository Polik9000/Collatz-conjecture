import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 324..327
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_324 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_324 = true := by
  decide +kernel

theorem certs113_325 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_325 = true := by
  decide +kernel

theorem certs113_326 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_326 = true := by
  decide +kernel

theorem certs113_327 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_327 = true := by
  decide +kernel

end Collatz
