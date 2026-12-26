
#import "Diagnostics.h"
#import <Foundation/Foundation.h>

@implementation RagnarokDiagnostics

+ (void)logMessage:(NSString *)message {
    NSString *documents = NSSearchPathForDirectoriesInDomains(
        NSDocumentDirectory,
        NSUserDomainMask,
        YES
    ).firstObject;

    NSString *path = [documents stringByAppendingPathComponent:@"diagnostics.txt"];

    NSString *entry = [NSString stringWithFormat:
        @"[%@] %@\n", [NSDate date], message];

    NSFileManager *manager = [NSFileManager defaultManager];

    if (![manager fileExistsAtPath:documents]) {
        [manager createDirectoryAtPath:documents
           withIntermediateDirectories:YES
                            attributes:nil
                                 error:nil];
    }

    NSFileHandle *file = [NSFileHandle fileHandleForWritingAtPath:path];

    if (file) {
        [file seekToEndOfFile];
        [file writeData:[entry dataUsingEncoding:NSUTF8StringEncoding]];
        [file closeFile];
    } else {
        [entry writeToFile:path
                atomically:YES
                  encoding:NSUTF8StringEncoding
                     error:nil];
    }
}

+ (void)checkBackend {
    [self logMessage:@"Starting backend diagnostic"];

    NSURL *url = [NSURL URLWithString:
        @"https://ragnarok-plum.vercel.app/api/health"];

    NSURLSessionDataTask *task =
    [[NSURLSession sharedSession]
        dataTaskWithURL:url
        completionHandler:^(NSData *data,
                            NSURLResponse *response,
                            NSError *error) {

        if (error) {
            [self logMessage:error.localizedDescription];
            return;
        }

        NSHTTPURLResponse *http = (NSHTTPURLResponse *)response;

        [self logMessage:
            [NSString stringWithFormat:@"HTTP status: %ld",
             (long)http.statusCode]];
    }];

    [task resume];
}

@end
