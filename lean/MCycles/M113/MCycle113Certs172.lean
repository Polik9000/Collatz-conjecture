import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 684..687
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_684 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_684 = true := by
  decide +kernel

theorem certs113_685 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_685 = true := by
  decide +kernel

theorem certs113_686 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_686 = true := by
  decide +kernel

theorem certs113_687 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_687 = true := by
  decide +kernel

end Collatz
