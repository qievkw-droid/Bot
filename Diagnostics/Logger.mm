#import "Diagnostics.h"

@implementation RagnarokDiagnostics

+ (NSString *)logPath {
    NSString *directory =
        NSSearchPathForDirectoriesInDomains(
            NSDocumentDirectory,
            NSUserDomainMask,
            YES
        ).firstObject;

    return [directory stringByAppendingPathComponent:
            @"diagnostics.txt"];
}

+ (void)log:(NSString *)message {

    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"yyyy-MM-dd HH:mm:ss";

    NSString *timestamp =
        [formatter stringFromDate:[NSDate date]];

    NSString *entry = [NSString stringWithFormat:
        @"[%@] %@\n", timestamp, message];

    NSString *path = [self logPath];

    if (![[NSFileManager defaultManager] fileExistsAtPath:path]) {
        NSString *header =
            @"RAGNAROK DIAGNOSTICS\n----------------------------\n";

        [header writeToFile:path
                 atomically:YES
                   encoding:NSUTF8StringEncoding
                      error:nil];
    }

    NSFileHandle *handle =
        [NSFileHandle fileHandleForWritingAtPath:path];

    if (handle) {
        [handle seekToEndOfFile];

        [handle writeData:
            [entry dataUsingEncoding:NSUTF8StringEncoding]];

        [handle closeFile];
    }
}

+ (void)start {
    [self log:@"Diagnostic started"];
    [self log:@"Logger initialized"];
}

@end
