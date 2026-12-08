import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 624..627
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_624 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_624 = true := by
  decide +kernel

theorem certs113_625 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_625 = true := by
  decide +kernel

theorem certs113_626 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_626 = true := by
  decide +kernel

theorem certs113_627 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_627 = true := by
  decide +kernel

end Collatz
