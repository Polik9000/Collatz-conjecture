import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 916..919
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_916 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_916 = true := by
  decide +kernel

theorem certs113_917 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_917 = true := by
  decide +kernel

theorem certs113_918 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_918 = true := by
  decide +kernel

theorem certs113_919 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_919 = true := by
  decide +kernel

end Collatz
