import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 100..103
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_100 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_100 = true := by
  decide +kernel

theorem certs113_101 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_101 = true := by
  decide +kernel

theorem certs113_102 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_102 = true := by
  decide +kernel

theorem certs113_103 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_103 = true := by
  decide +kernel

end Collatz
