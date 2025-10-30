(** Cursor for iterating over key-value pairs *)

(** Cursor handle parameterized by transaction mode *)
type 'mode t

(** Convert cursor to a sequence of key-value pairs *)
val to_seq : 'mode t -> (string * string) Seq.t

(** Seek to a specific key *)
val seek : 'mode t -> string -> unit

(** Move to first key *)
val first : 'mode t -> (string * string) option

(** Move to last key *)
val last : 'mode t -> (string * string) option

(** Move to next key *)
val next : 'mode t -> (string * string) option

(** Move to previous key *)
val prev : 'mode t -> (string * string) option
