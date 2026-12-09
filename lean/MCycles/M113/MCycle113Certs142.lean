import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 564..567
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_564 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_564 = true := by
  decide +kernel

theorem certs113_565 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_565 = true := by
  decide +kernel

theorem certs113_566 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_566 = true := by
  decide +kernel

theorem certs113_567 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_567 = true := by
  decide +kernel

end Collatz
