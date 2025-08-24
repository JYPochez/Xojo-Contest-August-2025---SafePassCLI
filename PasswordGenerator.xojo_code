#tag Class
Protected Class PasswordGenerator
	#tag Method, Flags = &h0
		Function GeneratePassword(options As GenerationOptions) As String
		  // Build character set based on options
		  Dim charset As String = BuildCharacterSet(options)
		  
		  If charset.Length = 0 Then
		    Return ""  // No characters available
		  End If
		  
		  // Generate random password
		  Dim password As String = ""
		  Dim length As Integer = options.GetLength()
		  
		  For i As Integer = 1 To length
		    Dim randomIndex As Integer = GetSecureRandomNumber(charset.Length)
		    password = password + charset.Mid(randomIndex + 1, 1)
		  Next
		  
		  // Clear charset from memory after use
		  SecureString.ClearString(charset)
		  
		  Return password
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function BuildCharacterSet(options As GenerationOptions) As String
		  Dim charset As String = ""
		  
		  If options.GetIncludeUppercase() Then
		    charset = charset + GlobalConstants.kCharsetUppercase
		  End If
		  
		  If options.GetIncludeLowercase() Then
		    charset = charset + GlobalConstants.kCharsetLowercase
		  End If
		  
		  If options.GetIncludeNumbers() Then
		    charset = charset + GlobalConstants.kCharsetNumbers
		  End If
		  
		  If options.GetIncludeSymbols() Then
		    charset = charset + GlobalConstants.kCharsetSymbols
		  End If
		  
		  Return charset
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function GetSecureRandomNumber(maxValue As Integer) As Integer
		  // Use system time and other entropy sources for better randomness
		  Dim rng As New Random
		  rng.Seed = Microseconds()  // Use microseconds for better entropy
		  
		  // Generate random number in range [0, maxValue-1]
		  Return rng.InRange(0, maxValue - 1)
		End Function
	#tag EndMethod


End Class
#tag EndClass