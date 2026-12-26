
#import "Diagnostics.h"
#import <Foundation/Foundation.h>

@implementation RagnarokDiagnostics

+ (void)logMessage:(NSString *)message {
    NSArray *paths = NSSearchPathForDirectoriesInDomains(
        NSDocumentDirectory,
        NSUserDomainMask,
        YES
    );

    NSString *documents = [paths firstObject];
    NSString *filePath = [documents stringByAppendingPathComponent:@"diagnostics.txt"];

    NSString *timestamp = [NSString stringWithFormat:
        @"[%@] %@\n",
        [NSDate date],
        message
    ];

    NSFileManager *manager = [NSFileManager defaultManager];

    if (![manager fileExistsAtPath:documents]) {
        [manager createDirectoryAtPath:documents
           withIntermediateDirectories:YES
                            attributes:nil
                                 error:nil];
    }

    NSFileHandle *file = [NSFileHandle fileHandleForWritingAtPath:filePath];

    if (file) {
        [file seekToEndOfFile];
        [file writeData:[timestamp dataUsingEncoding:NSUTF8StringEncoding]];
        [file closeFile];
    } else {
        [timestamp writeToFile:filePath
                    atomically:YES
                      encoding:NSUTF8StringEncoding
                         error:nil];
    }
}

@end
