#import <Foundation/Foundation.h>
#import <mach-o/dyld.h>
#import <mach-o/getsect.h>

// Liest nur feste Texte aus der Hauptdatei der App und speichert Grafik-Treffer.
__attribute__((constructor)) static void ScanInit(void) {
    @autoreleasepool {
        unsigned long size = 0;
        const char *p = (const char *)getsectiondata(
            (const struct mach_header_64 *)_dyld_get_image_header(0), "__TEXT", "__cstring", &size);
        if (!p) return;
        NSArray *keys = @[@"MVK_", @"MoltenVK", @"frametiming", @"game view link", @"drawcall",
                          @"RHIThread", @"r.Vulkan", @"r.RHI", @"resolution", @"ScaleFactor",
                          @"Engine.ini", @"commandline", @"-ExecCmds", @"cvar", @"FPSBOOST"];
        NSMutableString *out = [NSMutableString string];
        const char *end = p + size;
        while (p < end && out.length < 300000) {
            size_t n = strnlen(p, end - p);
            if (n > 2 && n < 300) {
                NSString *s = [[NSString alloc] initWithBytes:p length:n encoding:NSUTF8StringEncoding];
                for (NSString *k in keys) {
                    if (s && [s rangeOfString:k options:NSCaseInsensitiveSearch].location != NSNotFound) {
                        [out appendFormat:@"%@\n", s];
                        break;
                    }
                }
            }
            p += n + 1;
        }
        NSString *docs = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject;
        [out writeToFile:[docs stringByAppendingPathComponent:@"PortInfo.txt"]
              atomically:YES encoding:NSUTF8StringEncoding error:nil];
    }
}
