
#import "Diagnostics.h"
#import <Foundation/Foundation.h>

@implementation RagnarokDiagnostics (Network)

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
            [self logMessage:
                [NSString stringWithFormat:@"Network error: %@", error.localizedDescription]
            ];
            return;
        }

        NSHTTPURLResponse *http =
            (NSHTTPURLResponse *)response;

        [self logMessage:
            [NSString stringWithFormat:@"HTTP status: %ld", (long)http.statusCode]
        ];
    }];

    [task resume];
}

@end
