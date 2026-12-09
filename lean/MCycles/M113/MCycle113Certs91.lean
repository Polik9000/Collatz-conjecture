import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 360..363
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_360 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_360 = true := by
  decide +kernel

theorem certs113_361 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_361 = true := by
  decide +kernel

theorem certs113_362 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_362 = true := by
  decide +kernel

theorem certs113_363 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_363 = true := by
  decide +kernel

end Collatz
