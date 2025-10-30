(** Bucket operations for key-value storage *)

type 'mode t = unit

let get _ _ = Ok None

let put _ _ _ = Ok ()

let delete _ _ = Ok ()

let create_bucket _ _ = Ok ()

let bucket _ _ = Ok None

let cursor (_ : 'mode t) : 'mode Cursor.t = Obj.magic ()
