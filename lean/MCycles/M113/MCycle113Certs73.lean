import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 288..291
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_288 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_288 = true := by
  decide +kernel

theorem certs113_289 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_289 = true := by
  decide +kernel

theorem certs113_290 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_290 = true := by
  decide +kernel

theorem certs113_291 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_291 = true := by
  decide +kernel

end Collatz
