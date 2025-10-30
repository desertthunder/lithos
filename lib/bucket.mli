(** Bucket operations for key-value storage *)

(** Bucket handle parameterized by transaction mode *)
type 'mode t

(** Get a value by key *)
val get : 'mode t -> string -> (string option, Error.t) result

(** Put a key-value pair (only in read-write mode) *)
val put : Types.rw t -> string -> string -> (unit, Error.t) result

(** Delete a key (only in read-write mode) *)
val delete : Types.rw t -> string -> (unit, Error.t) result

(** Create or open a nested bucket (only in read-write mode) *)
val create_bucket : Types.rw t -> string -> (Types.rw t, Error.t) result

(** Open a nested bucket *)
val bucket : 'mode t -> string -> ('mode t option, Error.t) result

(** Create a cursor for iteration *)
val cursor : 'mode t -> 'mode Cursor.t
