import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 988..991
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_988 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_988 = true := by
  decide +kernel

theorem certs113_989 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_989 = true := by
  decide +kernel

theorem certs113_990 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_990 = true := by
  decide +kernel

theorem certs113_991 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_991 = true := by
  decide +kernel

end Collatz
