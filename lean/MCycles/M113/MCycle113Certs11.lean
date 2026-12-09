import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 40..43
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_40 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_40 = true := by
  decide +kernel

theorem certs113_41 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_41 = true := by
  decide +kernel

theorem certs113_42 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_42 = true := by
  decide +kernel

theorem certs113_43 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_43 = true := by
  decide +kernel

end Collatz
