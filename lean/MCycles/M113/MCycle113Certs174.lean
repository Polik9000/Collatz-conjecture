import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 692..695
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_692 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_692 = true := by
  decide +kernel

theorem certs113_693 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_693 = true := by
  decide +kernel

theorem certs113_694 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_694 = true := by
  decide +kernel

theorem certs113_695 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_695 = true := by
  decide +kernel

end Collatz
