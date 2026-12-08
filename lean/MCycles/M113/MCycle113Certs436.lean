import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1740..1743
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1740 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1740 = true := by
  decide +kernel

theorem certs113_1741 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1741 = true := by
  decide +kernel

theorem certs113_1742 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1742 = true := by
  decide +kernel

theorem certs113_1743 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1743 = true := by
  decide +kernel

end Collatz
