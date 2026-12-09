import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1824..1827
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1824 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1824 = true := by
  decide +kernel

theorem certs113_1825 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1825 = true := by
  decide +kernel

theorem certs113_1826 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1826 = true := by
  decide +kernel

theorem certs113_1827 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1827 = true := by
  decide +kernel

end Collatz
