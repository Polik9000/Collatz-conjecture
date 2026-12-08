import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1848..1851
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1848 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1848 = true := by
  decide +kernel

theorem certs113_1849 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1849 = true := by
  decide +kernel

theorem certs113_1850 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1850 = true := by
  decide +kernel

theorem certs113_1851 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1851 = true := by
  decide +kernel

end Collatz
