(** Cursor for iterating over key-value pairs *)

type 'mode t = unit

let to_seq _ = Seq.empty

let seek _ _ = ()

let first _ = None

let last _ = None

let next _ = None

let prev _ = None
