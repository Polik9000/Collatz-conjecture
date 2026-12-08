import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1776..1779
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1776 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1776 = true := by
  decide +kernel

theorem certs113_1777 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1777 = true := by
  decide +kernel

theorem certs113_1778 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1778 = true := by
  decide +kernel

theorem certs113_1779 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1779 = true := by
  decide +kernel

end Collatz
