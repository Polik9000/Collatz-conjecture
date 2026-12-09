import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 68..71
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_68 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_68 = true := by
  decide +kernel

theorem certs113_69 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_69 = true := by
  decide +kernel

theorem certs113_70 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_70 = true := by
  decide +kernel

theorem certs113_71 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_71 = true := by
  decide +kernel

end Collatz
