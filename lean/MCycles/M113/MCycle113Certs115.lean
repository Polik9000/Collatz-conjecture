import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 456..459
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_456 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_456 = true := by
  decide +kernel

theorem certs113_457 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_457 = true := by
  decide +kernel

theorem certs113_458 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_458 = true := by
  decide +kernel

theorem certs113_459 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_459 = true := by
  decide +kernel

end Collatz
