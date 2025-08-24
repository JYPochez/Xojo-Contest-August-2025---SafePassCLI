#tag Class
Protected Class PasswordAnalyzer
	#tag Method, Flags = &h0
		Function AnalyzePassword(password As String) As PasswordStrengthResult
		  Dim result As New PasswordStrengthResult
		  
		  // Calculate base score from length and character variety
		  Dim score As Double = CalculateBaseScore(password)
		  
		  // Detect patterns and apply penalties
		  Dim patterns() As PatternMatch = DetectPatterns(password)
		  For Each pattern As PatternMatch In patterns
		    result.AddPattern(pattern)
		    score = score - GetPatternPenalty(pattern.GetPatternType())
		  Next
		  
		  // Ensure score doesn't go below 0
		  If score < 0 Then score = 0
		  
		  // Calculate entropy
		  Dim entropy As Double = CalculateEntropy(password)
		  
		  // Generate recommendations
		  GenerateRecommendations(password, patterns, result)
		  
		  // Set final results
		  result.SetScore(score)
		  result.SetEntropy(entropy)
		  
		  Return result
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function CalculateBaseScore(password As String) As Double
		  Dim score As Double = 0
		  Dim varietyBonus As Double = 0
		  
		  // Length score: give points based on length
		  score = password.Length * 2  // 2 points per character
		  
		  // Character variety bonuses (fixed points, not per character)
		  If ContainsCharset(password, GlobalConstants.kCharsetUppercase) Then
		    varietyBonus = varietyBonus + 10
		  End If
		  
		  If ContainsCharset(password, GlobalConstants.kCharsetLowercase) Then
		    varietyBonus = varietyBonus + 5
		  End If
		  
		  If ContainsCharset(password, GlobalConstants.kCharsetNumbers) Then
		    varietyBonus = varietyBonus + 10
		  End If
		  
		  If ContainsCharset(password, GlobalConstants.kCharsetSymbols) Then
		    varietyBonus = varietyBonus + 15
		  End If
		  
		  // Variety multiplier based on character types used
		  Dim charTypes As Integer = 0
		  If ContainsCharset(password, GlobalConstants.kCharsetUppercase) Then charTypes = charTypes + 1
		  If ContainsCharset(password, GlobalConstants.kCharsetLowercase) Then charTypes = charTypes + 1
		  If ContainsCharset(password, GlobalConstants.kCharsetNumbers) Then charTypes = charTypes + 1
		  If ContainsCharset(password, GlobalConstants.kCharsetSymbols) Then charTypes = charTypes + 1
		  
		  // Apply variety bonus with multiplier
		  score = score + (varietyBonus * charTypes)
		  
		  // Length bonuses for longer passwords
		  If password.Length >= 8 Then score = score + 5
		  If password.Length >= 12 Then score = score + 10
		  If password.Length >= 16 Then score = score + 15
		  
		  Return score
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function ContainsCharset(password As String, charset As String) As Boolean
		  For i As Integer = 0 To password.Length - 1
		    If charset.IndexOf(password.Mid(i + 1, 1)) >= 0 Then
		      Return True
		    End If
		  Next
		  Return False
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function DetectPatterns(password As String) As PatternMatch()
		  Dim patterns() As PatternMatch
		  
		  // Detect repetitive patterns
		  Dim repetitivePatterns() As PatternMatch = DetectRepetitivePatterns(password)
		  For Each pattern As PatternMatch In repetitivePatterns
		    patterns.Add(pattern)
		  Next
		  
		  // Detect sequential patterns
		  Dim sequentialPatterns() As PatternMatch = DetectSequentialPatterns(password)
		  For Each pattern As PatternMatch In sequentialPatterns
		    patterns.Add(pattern)
		  Next
		  
		  // Detect keyboard patterns
		  Dim keyboardPatterns() As PatternMatch = DetectKeyboardPatterns(password)
		  For Each pattern As PatternMatch In keyboardPatterns
		    patterns.Add(pattern)
		  Next
		  
		  // Detect dictionary words
		  Dim dictionaryPatterns() As PatternMatch = DetectDictionaryPatterns(password)
		  For Each pattern As PatternMatch In dictionaryPatterns
		    patterns.Add(pattern)
		  Next
		  
		  // Detect date patterns
		  Dim datePatterns() As PatternMatch = DetectDatePatterns(password)
		  For Each pattern As PatternMatch In datePatterns
		    patterns.Add(pattern)
		  Next
		  
		  Return patterns
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function DetectRepetitivePatterns(password As String) As PatternMatch()
		  Dim patterns() As PatternMatch
		  Dim i As Integer = 0
		  
		  While i < password.Length - 2
		    Dim currentChar As String = password.Mid(i + 1, 1)
		    Dim count As Integer = 1
		    
		    // Count consecutive identical characters
		    While i + count < password.Length And password.Mid(i + count + 1, 1) = currentChar
		      count = count + 1
		    Wend
		    
		    // Report patterns of 3+ consecutive identical characters
		    If count >= 3 Then
		      Dim description As String = "Repeated character: """ + currentChar + """ (Position: " + Str(i) + ", Length: " + Str(count) + ")"
		      patterns.Add(New PatternMatch(GlobalConstants.ePatternType.Repetitive, i, count, description))
		    End If
		    
		    i = i + count
		  Wend
		  
		  Return patterns
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function DetectSequentialPatterns(password As String) As PatternMatch()
		  Dim patterns() As PatternMatch
		  
		  // Check for common sequences
		  Dim sequences() As String = Array("abc", "bcd", "cde", "def", "efg", "fgh", "ghi", "hij", "ijk", "jkl", "klm", "lmn", "mno", "nop", "opq", "pqr", "qrs", "rst", "stu", "tuv", "uvw", "vwx", "wxy", "xyz", "123", "234", "345", "456", "567", "678", "789")
		  
		  For Each sequence As String In sequences
		    Dim pos As Integer = password.Lowercase.IndexOf(sequence.Lowercase)
		    If pos >= 0 Then
		      // Get the actual substring from the original password
		      Dim actualSubstring As String = password.Mid(pos + 1, sequence.Length)
		      Dim description As String = "Sequential pattern: """ + actualSubstring + """ (Position: " + Str(pos) + ", Length: " + Str(sequence.Length) + ")"
		      patterns.Add(New PatternMatch(GlobalConstants.ePatternType.Sequential, pos, sequence.Length, description))
		    End If
		  Next
		  
		  Return patterns
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function DetectKeyboardPatterns(password As String) As PatternMatch()
		  Dim patterns() As PatternMatch
		  
		  // Check for common keyboard patterns
		  Dim keyboardPatterns() As String = Array("qwerty", "asdf", "zxcv", "qwer", "asdfg", "zxcvb", "1234", "!@#$")
		  
		  For Each pattern As String In keyboardPatterns
		    Dim pos As Integer = password.Lowercase.IndexOf(pattern)
		    If pos >= 0 Then
		      Dim description As String = "Keyboard pattern: """ + pattern + """ (Position: " + Str(pos) + ", Length: " + Str(pattern.Length) + ")"
		      patterns.Add(New PatternMatch(GlobalConstants.ePatternType.Keyboard, pos, pattern.Length, description))
		    End If
		  Next
		  
		  Return patterns
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function DetectDictionaryPatterns(password As String) As PatternMatch()
		  Dim patterns() As PatternMatch
		  
		  // Check against common passwords
		  Dim commonPasswords() As String = Array("password", "123456", "123456789", "admin", "qwerty", "letmein", "welcome", "monkey", "dragon", "master", "shadow", "login", "123123", "football", "baseball", "superman", "princess", "sunshine", "iloveyou", "trustno1", "starwars", "freedom", "whatever", "charlie", "michael")
		  
		  For Each commonPass As String In commonPasswords
		    Dim pos As Integer = password.Lowercase.IndexOf(commonPass)
		    If pos >= 0 Then
		      Dim description As String = "Common password: """ + commonPass + """ (Position: " + Str(pos) + ", Length: " + Str(commonPass.Length) + ")"
		      patterns.Add(New PatternMatch(GlobalConstants.ePatternType.Dictionary, pos, commonPass.Length, description))
		    End If
		  Next
		  
		  Return patterns
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function DetectDatePatterns(password As String) As PatternMatch()
		  Dim patterns() As PatternMatch
		  
		  // Check for years (1900-2099)
		  For year As Integer = 1900 To 2099
		    Dim yearStr As String = Str(year)
		    Dim pos As Integer = password.IndexOf(yearStr)
		    If pos >= 0 Then
		      Dim description As String = "Year pattern: """ + yearStr + """ (Position: " + Str(pos) + ", Length: 4)"
		      patterns.Add(New PatternMatch(GlobalConstants.ePatternType.Date, pos, 4, description))
		    End If
		  Next
		  
		  Return patterns
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function GetPatternPenalty(patternType As GlobalConstants.ePatternType) As Double
		  Select Case patternType
		  Case GlobalConstants.ePatternType.Repetitive
		    Return GlobalConstants.kPenaltyRepetitive
		  Case GlobalConstants.ePatternType.Sequential
		    Return GlobalConstants.kPenaltySequential
		  Case GlobalConstants.ePatternType.Keyboard
		    Return GlobalConstants.kPenaltyKeyboard
		  Case GlobalConstants.ePatternType.Dictionary
		    Return GlobalConstants.kPenaltyDictionary
		  Case GlobalConstants.ePatternType.Date
		    Return GlobalConstants.kPenaltyCommonPattern
		  Else
		    Return 0
		  End Select
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function CalculateEntropy(password As String) As Double
		  Dim charsetSize As Integer = 0
		  
		  If ContainsCharset(password, GlobalConstants.kCharsetLowercase) Then
		    charsetSize = charsetSize + GlobalConstants.kCharsetLowercase.Length
		  End If
		  
		  If ContainsCharset(password, GlobalConstants.kCharsetUppercase) Then
		    charsetSize = charsetSize + GlobalConstants.kCharsetUppercase.Length
		  End If
		  
		  If ContainsCharset(password, GlobalConstants.kCharsetNumbers) Then
		    charsetSize = charsetSize + GlobalConstants.kCharsetNumbers.Length
		  End If
		  
		  If ContainsCharset(password, GlobalConstants.kCharsetSymbols) Then
		    charsetSize = charsetSize + GlobalConstants.kCharsetSymbols.Length
		  End If
		  
		  If charsetSize = 0 Then charsetSize = 1
		  
		  Return password.Length * (Log(charsetSize) / Log(2))
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Sub GenerateRecommendations(password As String, patterns() As PatternMatch, result As PasswordStrengthResult)
		  // Length recommendations
		  If password.Length < 8 Then
		    result.AddRecommendation("Use at least 8 characters (12+ recommended)")
		  ElseIf password.Length < 12 Then
		    result.AddRecommendation("Consider using 12+ characters for better security")
		  End If
		  
		  // Character variety recommendations
		  If Not ContainsCharset(password, GlobalConstants.kCharsetUppercase) Then
		    result.AddRecommendation("Add uppercase letters (A-Z)")
		  End If
		  
		  If Not ContainsCharset(password, GlobalConstants.kCharsetLowercase) Then
		    result.AddRecommendation("Add lowercase letters (a-z)")
		  End If
		  
		  If Not ContainsCharset(password, GlobalConstants.kCharsetNumbers) Then
		    result.AddRecommendation("Add numbers (0-9)")
		  End If
		  
		  If Not ContainsCharset(password, GlobalConstants.kCharsetSymbols) Then
		    result.AddRecommendation("Add special characters (!@#$%^&*)")
		  End If
		  
		  // Pattern-specific recommendations (avoid duplicates)
		  Dim hasDict As Boolean = False
		  Dim hasSeq As Boolean = False
		  Dim hasRep As Boolean = False
		  Dim hasKey As Boolean = False
		  Dim hasDate As Boolean = False
		  
		  For Each pattern As PatternMatch In patterns
		    Select Case pattern.GetPatternType()
		    Case GlobalConstants.ePatternType.Dictionary
		      hasDict = True
		    Case GlobalConstants.ePatternType.Sequential
		      hasSeq = True
		    Case GlobalConstants.ePatternType.Repetitive
		      hasRep = True
		    Case GlobalConstants.ePatternType.Keyboard
		      hasKey = True
		    Case GlobalConstants.ePatternType.Date
		      hasDate = True
		    End Select
		  Next
		  
		  // Add unique recommendations
		  If hasDict Then result.AddRecommendation("Avoid common passwords")
		  If hasSeq Then result.AddRecommendation("Avoid sequential characters (abc, 123)")
		  If hasRep Then result.AddRecommendation("Avoid repetitive characters (aaa, 111)")
		  If hasKey Then result.AddRecommendation("Avoid keyboard patterns (qwerty, asdf)")
		  If hasDate Then result.AddRecommendation("Avoid dates and years")
		End Sub
	#tag EndMethod


End Class
#tag EndClass