import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 876..879
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_876 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_876 = true := by
  decide +kernel

theorem certs113_877 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_877 = true := by
  decide +kernel

theorem certs113_878 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_878 = true := by
  decide +kernel

theorem certs113_879 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_879 = true := by
  decide +kernel

end Collatz
