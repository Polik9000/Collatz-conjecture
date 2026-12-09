import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 616..619
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_616 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_616 = true := by
  decide +kernel

theorem certs113_617 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_617 = true := by
  decide +kernel

theorem certs113_618 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_618 = true := by
  decide +kernel

theorem certs113_619 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_619 = true := by
  decide +kernel

end Collatz
