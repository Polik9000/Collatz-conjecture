import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 836..839
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_836 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_836 = true := by
  decide +kernel

theorem certs113_837 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_837 = true := by
  decide +kernel

theorem certs113_838 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_838 = true := by
  decide +kernel

theorem certs113_839 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_839 = true := by
  decide +kernel

end Collatz
