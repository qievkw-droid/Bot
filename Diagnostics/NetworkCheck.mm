#import "Diagnostics.h"

@implementation RagnarokDiagnostics (Network)

+ (void)checkBackend {

    NSURL *url =
        [NSURL URLWithString:
         @"https://ragnarok-plum.vercel.app/api/health"];

    if (!url) {
        [self log:@"ERROR: Invalid backend URL"];
        return;
    }

    [self log:@"Backend check started"];

    NSURLSessionConfiguration *configuration =
        [NSURLSessionConfiguration ephemeralSessionConfiguration];

    configuration.timeoutIntervalForRequest = 10;

    NSURLSession *session =
        [NSURLSession sessionWithConfiguration:configuration];

    NSURLSessionDataTask *task =
        [session dataTaskWithURL:url
              completionHandler:^(NSData *data,
                                  NSURLResponse *response,
                                  NSError *error) {

        if (error) {
            [self log:[NSString stringWithFormat:
                @"Backend error: %@ (%ld)",
                error.localizedDescription,
                (long)error.code]];
            return;
        }

        if ([response isKindOfClass:[NSHTTPURLResponse class]]) {

            NSHTTPURLResponse *http =
                (NSHTTPURLResponse *)response;

            [self log:[NSString stringWithFormat:
                @"Backend HTTP Status: %ld",
                (long)http.statusCode]];

            if (data.length > 0) {
                NSString *body =
                    [[NSString alloc]
                     initWithData:data
                     encoding:NSUTF8StringEncoding];

                [self log:[NSString stringWithFormat:
                    @"Backend response: %@",
                    body ?: @"(non-text response)"]];
            }
        }

        [self log:@"Backend check completed"];
    }];

    [task resume];
}

@end
