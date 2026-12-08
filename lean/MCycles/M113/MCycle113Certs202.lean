import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 804..807
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_804 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_804 = true := by
  decide +kernel

theorem certs113_805 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_805 = true := by
  decide +kernel

theorem certs113_806 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_806 = true := by
  decide +kernel

theorem certs113_807 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_807 = true := by
  decide +kernel

end Collatz
