import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 740..743
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_740 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_740 = true := by
  decide +kernel

theorem certs113_741 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_741 = true := by
  decide +kernel

theorem certs113_742 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_742 = true := by
  decide +kernel

theorem certs113_743 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_743 = true := by
  decide +kernel

end Collatz
