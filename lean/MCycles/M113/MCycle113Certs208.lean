import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 828..831
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_828 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_828 = true := by
  decide +kernel

theorem certs113_829 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_829 = true := by
  decide +kernel

theorem certs113_830 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_830 = true := by
  decide +kernel

theorem certs113_831 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_831 = true := by
  decide +kernel

end Collatz
