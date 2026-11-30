ExoFyle == "operating from outside the file"


ExoFyle predominately uses Cosmopolitan to compile, but it tested against and benchmarked with numerous compiler infrastructures.

ExoFyle is officially supported for x86_64 architecture, and uses the Cosmopolitan compiler to create an executable that can be run anywhere.

Embedded within that executable is a compiler for Pineapple, named Rosa.

ExoFyle acts as a complete operating environment for developing on and using x86_64 architecture.

Cross-architecture compilation is quite standardized, and anyone with enough intention can pretty easily create support for x86_64 architecture.

ExoFyle, and Rosa are written in very plain C89, and the source files themselves can be compiled on most any architecture.
</br>**x86_64 is considered "officially supported" because the compiler output is deterministic, and far more equivalent in intended behavior than other architectures.**
</br>The only real implication that has is on writing bleeding-edge software.

Below is a table of recorded benchmarks:
*Zed keybind for task launch*
```
"context": "Editor",
    "bindings": {
      "alt-r": ["task::Spawn", { "task_name": "Launch ExoFyle" }]
    }
```
