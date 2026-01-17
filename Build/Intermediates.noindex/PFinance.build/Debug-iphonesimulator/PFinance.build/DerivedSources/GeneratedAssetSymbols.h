#import <Foundation/Foundation.h>

#if __has_attribute(swift_private)
#define AC_SWIFT_PRIVATE __attribute__((swift_private))
#else
#define AC_SWIFT_PRIVATE
#endif

/// The resource bundle ID.
static NSString * const ACBundleID AC_SWIFT_PRIVATE = @"com.appcoda.PFinance";

/// The "AccentColor" asset catalog color resource.
static NSString * const ACColorNameAccentColor AC_SWIFT_PRIVATE = @"AccentColor";

/// The "Border" asset catalog color resource.
static NSString * const ACColorNameBorder AC_SWIFT_PRIVATE = @"Border";

/// The "ExpenseCard" asset catalog color resource.
static NSString * const ACColorNameExpenseCard AC_SWIFT_PRIVATE = @"ExpenseCard";

/// The "Heading" asset catalog color resource.
static NSString * const ACColorNameHeading AC_SWIFT_PRIVATE = @"Heading";

/// The "IncomeCard" asset catalog color resource.
static NSString * const ACColorNameIncomeCard AC_SWIFT_PRIVATE = @"IncomeCard";

/// The "PrimaryButton" asset catalog color resource.
static NSString * const ACColorNamePrimaryButton AC_SWIFT_PRIVATE = @"PrimaryButton";

/// The "SecondaryButton" asset catalog color resource.
static NSString * const ACColorNameSecondaryButton AC_SWIFT_PRIVATE = @"SecondaryButton";

/// The "Subheadline" asset catalog color resource.
static NSString * const ACColorNameSubheadline AC_SWIFT_PRIVATE = @"Subheadline";

/// The "TotalBalanceCard" asset catalog color resource.
static NSString * const ACColorNameTotalBalanceCard AC_SWIFT_PRIVATE = @"TotalBalanceCard";

/// The "payment-detail" asset catalog image resource.
static NSString * const ACImageNamePaymentDetail AC_SWIFT_PRIVATE = @"payment-detail";

#undef AC_SWIFT_PRIVATE
