import UserModels.Reg.Multipart
import UserModels.Reg.Decoders
import UserModels.Reg.IO
import UserModels.Reg.Header

namespace UserModels

def entries : List Romi.Registry.Entry :=
  multipartEntries ++ decoderEntries ++ ioEntries ++ headerEntries

end UserModels
