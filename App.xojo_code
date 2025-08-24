#tag Class
Protected Class App
Inherits ConsoleApplication
	#tag Event
		Function Run(args() as String) As Integer
		  // Initialize command line processor
		  Dim processor As New CommandLineProcessor(args)
		  
		  // Check for parsing errors
		  If Not processor.IsValid() Then
		    Print("Error: " + processor.GetErrorMessage())
		    Print("")
		    Print(processor.GenerateHelpText())
		    Return 1
		  End If
		  
		  // Handle different application modes
		  Select Case processor.GetApplicationMode()
		  Case GlobalConstants.eApplicationMode.Help
		    Print(processor.GenerateHelpText())
		    
		  Case GlobalConstants.eApplicationMode.Analyze
		    PerformPasswordAnalysis(processor.GetPasswordSecure())
		    
		  Case GlobalConstants.eApplicationMode.Generate
		    PerformPasswordGeneration(processor)
		    
		  End Select
		  
		  Return 0
		End Function
	#tag EndEvent

	#tag Method, Flags = &h21
		Private Sub PerformPasswordAnalysis(password As String)
		  // Store password length before clearing for display
		  Dim passwordLength As Integer = password.Length
		  
		  // Create analyzer and perform analysis
		  Dim analyzer As New PasswordAnalyzer
		  Dim result As PasswordStrengthResult = analyzer.AnalyzePassword(password)
		  
		  // Clear password from memory immediately after analysis
		  SecureString.ClearString(password)
		  
		  Print("Password Analysis Results:")
		  Print("========================")
		  Print("")
		  Print("Password: '[ANALYZED - CLEARED FROM MEMORY]'")
		  Print("Length: " + Str(passwordLength) + " characters")
		  Print("")
		  Print("Strength: " + result.GetStrengthLabel() + " (" + Str(Round(result.GetScore())) + "/100)")
		  Print("Entropy: " + Str(Round(result.GetEntropy())) + " bits")
		  
		  // Display detected patterns
		  Dim patterns() As PatternMatch = result.GetPatterns()
		  If patterns.Count > 0 Then
		    Print("")
		    Print("Detected Patterns: " + GetPatternTypesList(patterns))
		    For Each pattern As PatternMatch In patterns
		      Print("  - " + pattern.GetTypeName() + ": " + pattern.GetDescription())
		    Next
		  End If
		  
		  // Display recommendations
		  Dim recommendations() As String = result.GetRecommendations()
		  If recommendations.Count > 0 Then
		    Print("")
		    Print("Recommendations:")
		    For Each recommendation As String In recommendations
		      Print("  • " + recommendation)
		    Next
		  End If
		  
		  Print("")
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function GetPatternTypesList(patterns() As PatternMatch) As String
		  Dim patternTypes() As String
		  For Each pattern As PatternMatch In patterns
		    Dim typeName As String = pattern.GetTypeName()
		    If patternTypes.IndexOf(typeName) = -1 Then
		      patternTypes.Add(typeName)
		    End If
		  Next
		  
		  Dim result As String = ""
		  For i As Integer = 0 To patternTypes.Count - 1
		    If i > 0 Then
		      If i = patternTypes.Count - 1 Then
		        result = result + " and "
		      Else
		        result = result + ", "
		      End If
		    End If
		    result = result + patternTypes(i)
		  Next
		  
		  Return result
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21, Description = 50657266496F726D732073656375726520704173656D457264206765666572617469166E206261736564206F6E20436F6D6D616E644C696E6550726F636573736F7220666C6167732E0A
		Private Sub PerformPasswordGeneration(processor As CommandLineProcessor)
		  // Create generation options based on command line flags
		  Dim options As New GenerationOptions(processor.GetGenerationLength(), processor.GetNoSymbols(), processor.GetAlphanumericOnly())
		  
		  // Create password generator and generate password
		  Dim generator As New PasswordGenerator
		  Dim password As String = generator.GeneratePassword(options)
		  
		  If password = "" Then
		    Print("Error: Could not generate password")
		    Return
		  End If
		  
		  // Display generation details
		  Print("Password Generation Results:")
		  Print("===========================")
		  Print("")
		  Print("Generated Password: " + password)
		  Print("Length: " + Str(password.Length) + " characters")
		  Print("")
		  
		  // Show active character sets
		  Print("Character Sets Used:")
		  If options.GetIncludeUppercase() Then
		    Print("  ✓ Uppercase letters (A-Z)")
		  End If
		  If options.GetIncludeLowercase() Then
		    Print("  ✓ Lowercase letters (a-z)")  
		  End If
		  If options.GetIncludeNumbers() Then
		    Print("  ✓ Numbers (0-9)")
		  End If
		  If options.GetIncludeSymbols() Then
		    Print("  ✓ Symbols (!@#$%^&*()...)")
		  End If
		  Print("")
		  
		  // Calculate character pool size
		  Dim poolSize As Integer = 0
		  If options.GetIncludeUppercase() Then poolSize = poolSize + 26
		  If options.GetIncludeLowercase() Then poolSize = poolSize + 26
		  If options.GetIncludeNumbers() Then poolSize = poolSize + 10
		  If options.GetIncludeSymbols() Then poolSize = poolSize + 20
		  
		  // Calculate entropy
		  Dim entropy As Double = password.Length * (Log(poolSize) / Log(2))
		  
		  Print("Security Information:")
		  Print("  Character pool size: " + Str(poolSize))
		  Print("  Estimated entropy: " + Str(Round(entropy)) + " bits")
		  Print("")
		  
		  // Handle clipboard functionality if requested
		  If processor.GetCopyToClipboard() Then
		    Dim clipboardManager As New ClipboardManager
		    
		    // Check if clipboard is available on this platform
		    If Not clipboardManager.IsClipboardAvailable() Then
		      Print("Warning: " + GlobalConstants.kMessageClipboardNotAvailable)
		    Else
		      // Attempt to copy to clipboard
		      If clipboardManager.CopyToClipboard(password) Then
		        Print(GlobalConstants.kMessageClipboardSuccess)
		      Else
		        Print("Warning: Failed to copy to clipboard - " + clipboardManager.GetLastError())
		      End If
		    End If
		    Print("")
		  End If
		  
		  // Clear password from memory immediately after use
		  SecureString.ClearString(password)
		    
		End Sub
	#tag EndMethod



End Class
#tag EndClass
