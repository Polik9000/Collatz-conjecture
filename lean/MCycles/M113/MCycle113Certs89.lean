import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 352..355
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_352 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_352 = true := by
  decide +kernel

theorem certs113_353 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_353 = true := by
  decide +kernel

theorem certs113_354 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_354 = true := by
  decide +kernel

theorem certs113_355 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_355 = true := by
  decide +kernel

end Collatz
