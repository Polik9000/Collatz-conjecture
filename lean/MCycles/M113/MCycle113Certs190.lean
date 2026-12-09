import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 756..759
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_756 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_756 = true := by
  decide +kernel

theorem certs113_757 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_757 = true := by
  decide +kernel

theorem certs113_758 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_758 = true := by
  decide +kernel

theorem certs113_759 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_759 = true := by
  decide +kernel

end Collatz
