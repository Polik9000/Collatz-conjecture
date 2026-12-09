import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 84..87
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_84 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_84 = true := by
  decide +kernel

theorem certs113_85 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_85 = true := by
  decide +kernel

theorem certs113_86 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_86 = true := by
  decide +kernel

theorem certs113_87 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_87 = true := by
  decide +kernel

end Collatz
