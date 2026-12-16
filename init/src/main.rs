#![no_std]
#![no_main]

const SYS_WRITE: usize = 64;

fn syscall(n: usize, a: usize, b: usize, c: usize) -> isize {
    let ret: isize;
    unsafe {
        core::arch::asm!("ecall", in("a7") n, inlateout("a0") a => ret, in("a1") b, in("a2") c)
    };
    ret
}

fn write(buf: &[u8]) {
    syscall(SYS_WRITE, 1, buf.as_ptr() as usize, buf.len());
}

#[unsafe(no_mangle)]
extern "C" fn _start() -> ! {
    write(b"Hello, world!\n");
    loop {}
}

#[panic_handler]
fn panic(_: &core::panic::PanicInfo) -> ! {
    loop {}
}
