import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 112..115
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_112 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_112 = true := by
  decide +kernel

theorem certs113_113 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_113 = true := by
  decide +kernel

theorem certs113_114 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_114 = true := by
  decide +kernel

theorem certs113_115 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_115 = true := by
  decide +kernel

end Collatz
