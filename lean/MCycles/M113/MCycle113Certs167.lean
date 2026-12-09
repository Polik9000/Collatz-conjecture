import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 664..667
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_664 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_664 = true := by
  decide +kernel

theorem certs113_665 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_665 = true := by
  decide +kernel

theorem certs113_666 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_666 = true := by
  decide +kernel

theorem certs113_667 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_667 = true := by
  decide +kernel

end Collatz
