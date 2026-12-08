import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 880..883
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_880 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_880 = true := by
  decide +kernel

theorem certs113_881 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_881 = true := by
  decide +kernel

theorem certs113_882 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_882 = true := by
  decide +kernel

theorem certs113_883 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_883 = true := by
  decide +kernel

end Collatz
