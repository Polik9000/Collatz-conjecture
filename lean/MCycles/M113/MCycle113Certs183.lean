import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 728..731
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_728 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_728 = true := by
  decide +kernel

theorem certs113_729 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_729 = true := by
  decide +kernel

theorem certs113_730 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_730 = true := by
  decide +kernel

theorem certs113_731 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_731 = true := by
  decide +kernel

end Collatz
