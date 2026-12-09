import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1724..1727
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1724 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1724 = true := by
  decide +kernel

theorem certs113_1725 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1725 = true := by
  decide +kernel

theorem certs113_1726 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1726 = true := by
  decide +kernel

theorem certs113_1727 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1727 = true := by
  decide +kernel

end Collatz
