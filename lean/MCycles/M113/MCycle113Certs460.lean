import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1836..1839
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1836 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1836 = true := by
  decide +kernel

theorem certs113_1837 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1837 = true := by
  decide +kernel

theorem certs113_1838 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1838 = true := by
  decide +kernel

theorem certs113_1839 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1839 = true := by
  decide +kernel

end Collatz
