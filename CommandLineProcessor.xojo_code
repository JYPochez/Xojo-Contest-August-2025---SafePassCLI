#tag Class
Protected Class CommandLineProcessor
	#tag Method, Flags = &h0
		Sub Constructor(args() as String)
		  // Skip the first argument which is the executable path
		  If args.Count > 0 Then
		    For i As Integer = 1 To args.Count - 1
		      mArguments.Add(args(i))
		    Next
		  End If
		  
		  mMode = GlobalConstants.eApplicationMode.Invalid
		  mGenerationLength = GlobalConstants.kDefaultPasswordLength
		  mNoSymbols = False
		  mAlphanumericOnly = False
		  mCopyToClipboard = False
		  mErrorMessage = ""
		  
		  ParseArguments()
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Sub ParseArguments()
		  If mArguments.Count = 0 Then
		    mMode = GlobalConstants.eApplicationMode.Help
		    Return
		  End If
		  
		  If mArguments.Count = 1 Then
		    Dim arg As String = mArguments(0)
		    
		    // Check for help flags
		    If arg = "--help" Or arg = "-h" Then
		      mMode = GlobalConstants.eApplicationMode.Help
		      Return
		    End If
		    
		    // Check for generate flag without length
		    If arg = "--generate" Then
		      mErrorMessage = GlobalConstants.kErrorGenerateNoLength
		      Return
		    End If
		    
		    // Single argument is password to analyze
		    If arg.Length = 0 Then
		      mErrorMessage = GlobalConstants.kErrorEmptyPassword
		      Return
		    ElseIf arg.Length >= GlobalConstants.kMinPasswordLength And arg.Length <= GlobalConstants.kMaxPasswordLength Then
		      mMode = GlobalConstants.eApplicationMode.Analyze
		      mPassword = arg
		      Return
		    Else
		      mErrorMessage = GlobalConstants.kErrorPasswordLength
		      Return
		    End If
		  End If
		  
		  // Multiple arguments - parse flags
		  Dim i As Integer = 0
		  While i < mArguments.Count
		    Dim arg As String = mArguments(i)
		    
		    If arg = "--generate" Then
		      mMode = GlobalConstants.eApplicationMode.Generate
		      
		      // Next argument should be length
		      If i + 1 >= mArguments.Count Then
		        mErrorMessage = GlobalConstants.kErrorGenerateNoLength
		        Return
		      End If
		      
		      i = i + 1
		      Dim lengthStr As String = mArguments(i)
		      
		      // Validate that the length is numeric
		      Dim length As Integer = Val(lengthStr)
		      If length = 0 And lengthStr <> "0" Then
		        mErrorMessage = GlobalConstants.kErrorInvalidLengthFormat
		        Return
		      End If
		      
		      If length < GlobalConstants.kMinGenerationLength Or length > GlobalConstants.kMaxGenerationLength Then
		        mErrorMessage = GlobalConstants.kErrorGenerationLength
		        Return
		      End If
		      
		      mGenerationLength = length
		      
		    ElseIf arg = "--no-symbols" Then
		      mNoSymbols = True
		      
		    ElseIf arg = "--alphanumeric-only" Then
		      mAlphanumericOnly = True
		      
		    ElseIf arg = "--clipboard" Then
		      mCopyToClipboard = True
		      
		    ElseIf arg = "--help" Or arg = "-h" Then
		      mMode = GlobalConstants.eApplicationMode.Help
		      Return
		      
		    Else
		      mErrorMessage = GlobalConstants.kErrorUnknownArgument + arg
		      Return
		    End If
		    
		    i = i + 1
		  Wend
		  
		  // Validate conflicting options
		  If mNoSymbols And mAlphanumericOnly Then
		    mErrorMessage = GlobalConstants.kErrorConflictingOptions
		    Return
		  End If
		  
		  // Default to analyze mode if no mode set
		  If mMode = GlobalConstants.eApplicationMode.Invalid Then
		    mMode = GlobalConstants.eApplicationMode.Analyze
		  End If
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GenerateHelpText() As String
		  Dim help As String
		  
		  help = help + GlobalConstants.gApplicationName + " v" + GlobalConstants.gApplicationVersion + EndOfLine
		  help = help + GlobalConstants.gApplicationDescription + EndOfLine + EndOfLine
		  
		  help = help + "USAGE:" + EndOfLine
		  help = help + "  " + GlobalConstants.gApplicationName + " ""password""              # Analyze password strength" + EndOfLine
		  help = help + "  " + GlobalConstants.gApplicationName + " --generate LENGTH         # Generate random password" + EndOfLine
		  help = help + "  " + GlobalConstants.gApplicationName + " --help                     # Show this help" + EndOfLine + EndOfLine
		  
		  help = help + "OPTIONS:" + EndOfLine
		  help = help + "  --generate LENGTH      Generate a password of specified length (" + Str(GlobalConstants.kMinGenerationLength) + "-" + Str(GlobalConstants.kMaxGenerationLength) + ")" + EndOfLine
		  help = help + "  --no-symbols          Exclude symbols from generated password" + EndOfLine
		  help = help + "  --alphanumeric-only   Use only letters and numbers" + EndOfLine
		  help = help + "  --clipboard           Copy generated password to system clipboard" + EndOfLine
		  help = help + "  --help, -h            Show this help message" + EndOfLine + EndOfLine
		  
		  help = help + "EXAMPLES:" + EndOfLine
		  help = help + "  " + GlobalConstants.gApplicationName + " ""mypassword123""" + EndOfLine
		  help = help + "  " + GlobalConstants.gApplicationName + " --generate 16" + EndOfLine
		  help = help + "  " + GlobalConstants.gApplicationName + " --generate 12 --no-symbols" + EndOfLine
		  help = help + "  " + GlobalConstants.gApplicationName + " --generate 8 --alphanumeric-only" + EndOfLine
		  help = help + "  " + GlobalConstants.gApplicationName + " --generate 16 --clipboard" + EndOfLine
		  
		  Return help
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetApplicationMode() As GlobalConstants.eApplicationMode
		  Return mMode
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetPassword() As String
		  Return mPassword
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0, Description = 536563757265206D6574686F6420746F20676574205061796F7264206F6E636520616E6420636C65617220697420696D6D6564696174656C7920746F206D696E696D697A65206D656D6F727920706572736973E2C0745C7465
		Function GetPasswordSecure() As String
		  // Return password and clear it from memory immediately
		  Dim result As String = mPassword
		  SecureString.ClearString(mPassword)
		  Return result
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetGenerationLength() As Integer
		  Return mGenerationLength
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetNoSymbols() As Boolean
		  Return mNoSymbols
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetAlphanumericOnly() As Boolean
		  Return mAlphanumericOnly
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetCopyToClipboard() As Boolean
		  Return mCopyToClipboard
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetErrorMessage() As String
		  Return mErrorMessage
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function IsValid() As Boolean
		  Return mErrorMessage = "" And mMode <> GlobalConstants.eApplicationMode.Invalid
		End Function
	#tag EndMethod


	#tag Property, Flags = &h21
		Private mArguments() As String
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mMode As GlobalConstants.eApplicationMode
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mPassword As String
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mGenerationLength As Integer
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mNoSymbols As Boolean
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mAlphanumericOnly As Boolean
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mCopyToClipboard As Boolean
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mErrorMessage As String
	#tag EndProperty


End Class
#tag EndClass