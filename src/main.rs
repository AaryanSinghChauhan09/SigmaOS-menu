//! sigmaos-omarchy-menu — CLI entry point.
//!
//! The interactive launcher is the `sigmaos-omarchy-menu` shell script in
//! this repository (installed to PATH on SigmaOS systems). This binary
//! dispatches to it: it is found on PATH first, then next to the crate
//! manifest for development checkouts.

use std::env;
use std::path::PathBuf;
use std::process::{exit, Command};

fn find_script() -> Option<PathBuf> {
    // Prefer an installed copy on PATH.
    if let Some(paths) = env::var_os("PATH") {
        for dir in env::split_paths(&paths) {
            let cand = dir.join("sigmaos-omarchy-menu");
            if cand.is_file() {
                return Some(cand);
            }
        }
    }
    // Development checkout: script sits at the repository root.
    let local = PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("sigmaos-omarchy-menu");
    local.is_file().then_some(local)
}

fn main() {
    let args: Vec<String> = env::args().skip(1).collect();
    let Some(script) = find_script() else {
        eprintln!("[omarchy-menu] sigmaos-omarchy-menu script not found on PATH or in repo");
        exit(1);
    };
    match Command::new(script).args(&args).status() {
        Ok(s) => exit(s.code().unwrap_or(1)),
        Err(e) => {
            eprintln!("[omarchy-menu] failed to run launcher: {e}");
            exit(1);
        }
    }
}
