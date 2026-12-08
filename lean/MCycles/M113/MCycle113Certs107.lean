import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 424..427
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_424 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_424 = true := by
  decide +kernel

theorem certs113_425 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_425 = true := by
  decide +kernel

theorem certs113_426 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_426 = true := by
  decide +kernel

theorem certs113_427 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_427 = true := by
  decide +kernel

end Collatz
