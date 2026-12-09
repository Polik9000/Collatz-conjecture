import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 380..383
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_380 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_380 = true := by
  decide +kernel

theorem certs113_381 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_381 = true := by
  decide +kernel

theorem certs113_382 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_382 = true := by
  decide +kernel

theorem certs113_383 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_383 = true := by
  decide +kernel

end Collatz
