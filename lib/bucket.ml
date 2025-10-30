(** Bucket operations for key-value storage *)

type 'mode t = unit

let get _ _ = Ok None

let put _ _ _ = Ok ()

let put_bytes _t _k b = put _t _k (Types.value_of_bytes b)

let delete _ _ = Ok ()

let create_bucket _ _ = Ok ()

let bucket _ _ = Ok None

let cursor (_ : 'mode t) : 'mode Cursor.t = Obj.magic ()
