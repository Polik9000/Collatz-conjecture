import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 568..571
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_568 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_568 = true := by
  decide +kernel

theorem certs113_569 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_569 = true := by
  decide +kernel

theorem certs113_570 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_570 = true := by
  decide +kernel

theorem certs113_571 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_571 = true := by
  decide +kernel

end Collatz
