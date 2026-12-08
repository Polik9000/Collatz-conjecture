import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 968..971
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_968 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_968 = true := by
  decide +kernel

theorem certs113_969 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_969 = true := by
  decide +kernel

theorem certs113_970 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_970 = true := by
  decide +kernel

theorem certs113_971 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_971 = true := by
  decide +kernel

end Collatz
