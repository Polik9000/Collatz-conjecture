import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 708..711
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_708 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_708 = true := by
  decide +kernel

theorem certs113_709 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_709 = true := by
  decide +kernel

theorem certs113_710 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_710 = true := by
  decide +kernel

theorem certs113_711 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_711 = true := by
  decide +kernel

end Collatz
