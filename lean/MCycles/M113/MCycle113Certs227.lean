import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 904..907
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_904 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_904 = true := by
  decide +kernel

theorem certs113_905 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_905 = true := by
  decide +kernel

theorem certs113_906 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_906 = true := by
  decide +kernel

theorem certs113_907 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_907 = true := by
  decide +kernel

end Collatz
