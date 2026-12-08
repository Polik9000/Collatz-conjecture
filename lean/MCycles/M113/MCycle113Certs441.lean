import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1760..1763
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1760 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1760 = true := by
  decide +kernel

theorem certs113_1761 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1761 = true := by
  decide +kernel

theorem certs113_1762 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1762 = true := by
  decide +kernel

theorem certs113_1763 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1763 = true := by
  decide +kernel

end Collatz
