import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 592..595
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_592 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_592 = true := by
  decide +kernel

theorem certs113_593 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_593 = true := by
  decide +kernel

theorem certs113_594 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_594 = true := by
  decide +kernel

theorem certs113_595 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_595 = true := by
  decide +kernel

end Collatz
