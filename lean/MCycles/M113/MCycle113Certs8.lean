import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 28..31
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_28 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_28 = true := by
  decide +kernel

theorem certs113_29 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_29 = true := by
  decide +kernel

theorem certs113_30 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_30 = true := by
  decide +kernel

theorem certs113_31 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_31 = true := by
  decide +kernel

end Collatz
