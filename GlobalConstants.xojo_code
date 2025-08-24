#tag Module
Protected Module GlobalConstants
	#tag Constant, Name = gApplicationName, Type = String, Dynamic = False, Default = \"SafePassCLI", Scope = Public
	#tag EndConstant

	#tag Constant, Name = gApplicationVersion, Type = String, Dynamic = False, Default = \"1.0.0", Scope = Public
	#tag EndConstant

	#tag Constant, Name = gApplicationDescription, Type = String, Dynamic = False, Default = \"Password strength checker and secure generator", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kDefaultPasswordLength, Type = Double, Dynamic = False, Default = \"16", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kMinPasswordLength, Type = Double, Dynamic = False, Default = \"1", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kMaxPasswordLength, Type = Double, Dynamic = False, Default = \"256", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kMinGenerationLength, Type = Double, Dynamic = False, Default = \"4", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kMaxGenerationLength, Type = Double, Dynamic = False, Default = \"128", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kCharsetUppercase, Type = String, Dynamic = False, Default = \"ABCDEFGHIJKLMNOPQRSTUVWXYZ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kCharsetLowercase, Type = String, Dynamic = False, Default = \"abcdefghijklmnopqrstuvwxyz", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kCharsetNumbers, Type = String, Dynamic = False, Default = \"0123456789", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kCharsetSymbols, Type = String, Dynamic = False, Default = \"!@#$%^&*()-_=+[]{}|;:,.<>?", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kCharsetAmbiguous, Type = String, Dynamic = False, Default = \"0O1lI", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kStrengthThresholdVeryWeak, Type = Double, Dynamic = False, Default = \"0", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kStrengthThresholdWeak, Type = Double, Dynamic = False, Default = \"20", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kStrengthThresholdFair, Type = Double, Dynamic = False, Default = \"40", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kStrengthThresholdGood, Type = Double, Dynamic = False, Default = \"60", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kStrengthThresholdStrong, Type = Double, Dynamic = False, Default = \"80", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kStrengthThresholdVeryStrong, Type = Double, Dynamic = False, Default = \"90", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kLabelStrengthVeryWeak, Type = String, Dynamic = False, Default = \"Very Weak", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kLabelStrengthWeak, Type = String, Dynamic = False, Default = \"Weak", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kLabelStrengthFair, Type = String, Dynamic = False, Default = \"Fair", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kLabelStrengthGood, Type = String, Dynamic = False, Default = \"Good", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kLabelStrengthStrong, Type = String, Dynamic = False, Default = \"Strong", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kLabelStrengthVeryStrong, Type = String, Dynamic = False, Default = \"Very Strong", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kScoreMultiplierLength, Type = Double, Dynamic = False, Default = \"4", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kScoreMultiplierUppercase, Type = Double, Dynamic = False, Default = \"5", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kScoreMultiplierLowercase, Type = Double, Dynamic = False, Default = \"5", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kScoreMultiplierNumbers, Type = Double, Dynamic = False, Default = \"5", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kScoreMultiplierSymbols, Type = Double, Dynamic = False, Default = \"10", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kPenaltyRepetitive, Type = Double, Dynamic = False, Default = \"10", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kPenaltySequential, Type = Double, Dynamic = False, Default = \"15", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kPenaltyKeyboard, Type = Double, Dynamic = False, Default = \"10", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kPenaltyDictionary, Type = Double, Dynamic = False, Default = \"20", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kPenaltyCommonPattern, Type = Double, Dynamic = False, Default = \"25", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorGenerateNoLength, Type = String, Dynamic = False, Default = \"--generate requires a length parameter", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorPasswordLength, Type = String, Dynamic = False, Default = \"Password must be between 1-256 characters", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorGenerationLength, Type = String, Dynamic = False, Default = \"Generation length must be between 4-128 characters", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorUnknownArgument, Type = String, Dynamic = False, Default = \"Unknown argument: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorConflictingOptions, Type = String, Dynamic = False, Default = \"Cannot use both --no-symbols and --alphanumeric-only", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorInvalidPassword, Type = String, Dynamic = False, Default = \"Invalid password provided", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorAnalysisFailed, Type = String, Dynamic = False, Default = \"Password analysis failed", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorGenerationFailed, Type = String, Dynamic = False, Default = \"Password generation failed", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorInvalidLengthFormat, Type = String, Dynamic = False, Default = \"Invalid length format - must be a number", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorEmptyPassword, Type = String, Dynamic = False, Default = \"Password cannot be empty", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kPatternNameDictionary, Type = String, Dynamic = False, Default = \"Dictionary", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kPatternNameKeyboard, Type = String, Dynamic = False, Default = \"Keyboard", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kPatternNameSequential, Type = String, Dynamic = False, Default = \"Sequential", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kPatternNameRepetitive, Type = String, Dynamic = False, Default = \"Repetitive", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kPatternNameDate, Type = String, Dynamic = False, Default = \"Date", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kPatternNameNone, Type = String, Dynamic = False, Default = \"None", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kPatternNameUnknown, Type = String, Dynamic = False, Default = \"Unknown", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kPatternsNoneFound, Type = String, Dynamic = False, Default = \"No patterns detected", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kPatternsListSeparator, Type = String, Dynamic = False, Default = \", ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationsNone, Type = String, Dynamic = False, Default = \"No recommendations", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationsListSeparator, Type = String, Dynamic = False, Default = \"; ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationUsePassword, Type = String, Dynamic = False, Default = \"Please provide a password to analyze", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationLength8, Type = String, Dynamic = False, Default = \"Use at least 8 characters", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationLength12, Type = String, Dynamic = False, Default = \"Consider using 12+ characters for better security", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationUppercase, Type = String, Dynamic = False, Default = \"Add uppercase letters (A-Z)", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationLowercase, Type = String, Dynamic = False, Default = \"Add lowercase letters (a-z)", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationNumbers, Type = String, Dynamic = False, Default = \"Add numbers (0-9)", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationSymbols, Type = String, Dynamic = False, Default = \"Add special characters (!@#$%^&*)", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationAvoidRepetition, Type = String, Dynamic = False, Default = \"Avoid repetitive characters or patterns", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationAvoidSequences, Type = String, Dynamic = False, Default = \"Avoid sequential characters (abc, 123)", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationAvoidKeyboard, Type = String, Dynamic = False, Default = \"Avoid keyboard patterns (qwerty, asdf)", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationAvoidCommon, Type = String, Dynamic = False, Default = \"Avoid common passwords", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationAvoidDates, Type = String, Dynamic = False, Default = \"Avoid using dates in passwords", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kRecommendationUseGenerator, Type = String, Dynamic = False, Default = \"Consider using the password generator", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kDescriptionRepetitive, Type = String, Dynamic = False, Default = \"Repetitive character: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kDescriptionRepeated, Type = String, Dynamic = False, Default = \" repeated ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kDescriptionTimes, Type = String, Dynamic = False, Default = \" times", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kDescriptionRepeatedSubstring, Type = String, Dynamic = False, Default = \"Repeated substring: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kDescriptionSequential, Type = String, Dynamic = False, Default = \"Sequential pattern: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kDescriptionSequentialReverse, Type = String, Dynamic = False, Default = \"Reverse sequential pattern: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kDescriptionDynamicSequence, Type = String, Dynamic = False, Default = \"Dynamic sequence: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kDescriptionKeyboard, Type = String, Dynamic = False, Default = \"Keyboard pattern: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kDescriptionDictionary, Type = String, Dynamic = False, Default = \"Common password: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kDescriptionDate, Type = String, Dynamic = False, Default = \"Date pattern: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kDescriptionDatePattern, Type = String, Dynamic = False, Default = \"Date-like pattern: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardEmptyText, Type = String, Dynamic = False, Default = \"Cannot copy empty text to clipboard", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardGeneral, Type = String, Dynamic = False, Default = \"Clipboard operation failed: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardUnsupportedPlatform, Type = String, Dynamic = False, Default = \"Clipboard not supported on this platform", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardMacPasteboard, Type = String, Dynamic = False, Default = \"Failed to access macOS pasteboard", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardMacSetString, Type = String, Dynamic = False, Default = \"Failed to set string on macOS pasteboard", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardMacException, Type = String, Dynamic = False, Default = \"macOS clipboard exception: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardWinOpen, Type = String, Dynamic = False, Default = \"Failed to open Windows clipboard", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardWinEmpty, Type = String, Dynamic = False, Default = \"Failed to empty Windows clipboard", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardWinAlloc, Type = String, Dynamic = False, Default = \"Failed to allocate Windows clipboard memory", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardWinLock, Type = String, Dynamic = False, Default = \"Failed to lock Windows clipboard memory", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardWinSetData, Type = String, Dynamic = False, Default = \"Failed to set Windows clipboard data", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardWinClose, Type = String, Dynamic = False, Default = \"Failed to close Windows clipboard", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardWinException, Type = String, Dynamic = False, Default = \"Windows clipboard exception: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardLinuxNoUtility, Type = String, Dynamic = False, Default = \"No clipboard utility found (install xclip or xsel)", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardLinuxXClip, Type = String, Dynamic = False, Default = \"xclip command failed: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardLinuxXClipException, Type = String, Dynamic = False, Default = \"xclip exception: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardLinuxXSel, Type = String, Dynamic = False, Default = \"xsel command failed: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardLinuxXSelException, Type = String, Dynamic = False, Default = \"xsel exception: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kErrorClipboardLinuxException, Type = String, Dynamic = False, Default = \"Linux clipboard exception: ", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kMessageClipboardSuccess, Type = String, Dynamic = False, Default = \"Password copied to clipboard", Scope = Public
	#tag EndConstant

	#tag Constant, Name = kMessageClipboardNotAvailable, Type = String, Dynamic = False, Default = \"Clipboard not available on this system", Scope = Public
	#tag EndConstant


	#tag Enum, Name = ePasswordStrength, Type = Integer, Flags = &h0
		VeryWeak = 0
		  Weak = 1
		  Fair = 2
		  Good = 3
		  Strong = 4
		VeryStrong = 5
	#tag EndEnum

	#tag Enum, Name = ePatternType, Type = Integer, Flags = &h0
		Dictionary = 0
		  Keyboard = 1
		  Sequential = 2
		  Repetitive = 3
		  Date = 4
		None = 5
	#tag EndEnum

	#tag Enum, Name = eApplicationMode, Type = Integer, Flags = &h0
		Invalid = 0
		  Analyze = 1
		  Generate = 2
		Help = 3
	#tag EndEnum


End Module
#tag EndModule