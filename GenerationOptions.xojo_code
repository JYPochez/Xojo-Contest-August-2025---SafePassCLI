#tag Class
Protected Class GenerationOptions
	#tag Method, Flags = &h0
		Sub Constructor(length As Integer, noSymbols As Boolean, alphanumericOnly As Boolean)
		  mLength = length
		  mNoSymbols = noSymbols
		  mAlphanumericOnly = alphanumericOnly
		  
		  // Set character set flags based on options
		  If mAlphanumericOnly Then
		    mIncludeUppercase = True
		    mIncludeLowercase = True
		    mIncludeNumbers = True
		    mIncludeSymbols = False
		  ElseIf mNoSymbols Then
		    mIncludeUppercase = True
		    mIncludeLowercase = True
		    mIncludeNumbers = True
		    mIncludeSymbols = False
		  Else
		    // Default: include all character types
		    mIncludeUppercase = True
		    mIncludeLowercase = True
		    mIncludeNumbers = True
		    mIncludeSymbols = True
		  End If
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetLength() As Integer
		  Return mLength
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetIncludeUppercase() As Boolean
		  Return mIncludeUppercase
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetIncludeLowercase() As Boolean
		  Return mIncludeLowercase
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetIncludeNumbers() As Boolean
		  Return mIncludeNumbers
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetIncludeSymbols() As Boolean
		  Return mIncludeSymbols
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


	#tag Property, Flags = &h21
		Private mLength As Integer
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mNoSymbols As Boolean
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mAlphanumericOnly As Boolean
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mIncludeUppercase As Boolean
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mIncludeLowercase As Boolean
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mIncludeNumbers As Boolean
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mIncludeSymbols As Boolean
	#tag EndProperty


End Class
#tag EndClass