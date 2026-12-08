import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 704..707
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_704 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_704 = true := by
  decide +kernel

theorem certs113_705 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_705 = true := by
  decide +kernel

theorem certs113_706 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_706 = true := by
  decide +kernel

theorem certs113_707 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_707 = true := by
  decide +kernel

end Collatz
