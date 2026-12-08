import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1796..1799
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1796 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1796 = true := by
  decide +kernel

theorem certs113_1797 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1797 = true := by
  decide +kernel

theorem certs113_1798 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1798 = true := by
  decide +kernel

theorem certs113_1799 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1799 = true := by
  decide +kernel

end Collatz
