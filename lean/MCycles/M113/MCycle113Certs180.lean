import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 716..719
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_716 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_716 = true := by
  decide +kernel

theorem certs113_717 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_717 = true := by
  decide +kernel

theorem certs113_718 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_718 = true := by
  decide +kernel

theorem certs113_719 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_719 = true := by
  decide +kernel

end Collatz
