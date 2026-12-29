// Linux: let the binary find libcef.so next to itself. Windows: embed the app icon.
fn main() {
    println!("cargo:rerun-if-changed=build.rs");
    match std::env::var("CARGO_CFG_TARGET_OS").as_deref() {
        Ok("linux") => println!("cargo:rustc-link-arg-bins=-Wl,-rpath,$ORIGIN"),
        #[cfg(windows)]
        Ok("windows") => {
            println!("cargo:rerun-if-changed=packaging/icons/ice.ico");
            println!("cargo:rerun-if-changed=packaging/windows/ice.manifest");
            let mut res = winresource::WindowsResource::new();
            res.set_icon("packaging/icons/ice.ico")
                .set_manifest_file("packaging/windows/ice.manifest");
            res.compile().expect("failed to embed Windows resources");
        }
        _ => {}
    }
}
