import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1708..1711
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1708 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1708 = true := by
  decide +kernel

theorem certs113_1709 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1709 = true := by
  decide +kernel

theorem certs113_1710 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1710 = true := by
  decide +kernel

theorem certs113_1711 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1711 = true := by
  decide +kernel

end Collatz
