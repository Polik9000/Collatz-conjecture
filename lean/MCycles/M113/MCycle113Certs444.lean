import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1772..1775
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1772 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1772 = true := by
  decide +kernel

theorem certs113_1773 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1773 = true := by
  decide +kernel

theorem certs113_1774 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1774 = true := by
  decide +kernel

theorem certs113_1775 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1775 = true := by
  decide +kernel

end Collatz
