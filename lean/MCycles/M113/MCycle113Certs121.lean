import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 480..483
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_480 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_480 = true := by
  decide +kernel

theorem certs113_481 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_481 = true := by
  decide +kernel

theorem certs113_482 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_482 = true := by
  decide +kernel

theorem certs113_483 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_483 = true := by
  decide +kernel

end Collatz
