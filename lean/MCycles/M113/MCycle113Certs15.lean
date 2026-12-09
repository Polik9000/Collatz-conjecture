import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 56..59
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_56 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_56 = true := by
  decide +kernel

theorem certs113_57 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_57 = true := by
  decide +kernel

theorem certs113_58 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_58 = true := by
  decide +kernel

theorem certs113_59 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_59 = true := by
  decide +kernel

end Collatz
