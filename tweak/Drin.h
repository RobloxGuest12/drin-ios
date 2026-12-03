#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Drin : NSObject

+ (instancetype)sharedInstance;

- (instancetype)init;
- (NSString *)version;
- (void)installPackages:(NSArray<NSString *> *)packages;
- (void)removePackages:(NSArray<NSString *> *)packages;
- (NSArray<NSString *> *)searchPackagesWithTerms:(NSArray<NSString *> *)terms;
- (NSDictionary<NSString *, NSString *> *)informationForPackageNamed:(NSString *)package;

@end

NS_ASSUME_NONNULL_END
