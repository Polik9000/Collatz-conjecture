import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 296..299
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_296 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_296 = true := by
  decide +kernel

theorem certs113_297 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_297 = true := by
  decide +kernel

theorem certs113_298 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_298 = true := by
  decide +kernel

theorem certs113_299 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_299 = true := by
  decide +kernel

end Collatz
