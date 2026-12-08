import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 888..891
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_888 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_888 = true := by
  decide +kernel

theorem certs113_889 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_889 = true := by
  decide +kernel

theorem certs113_890 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_890 = true := by
  decide +kernel

theorem certs113_891 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_891 = true := by
  decide +kernel

end Collatz
