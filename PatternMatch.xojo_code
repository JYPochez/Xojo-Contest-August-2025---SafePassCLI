#tag Class
Protected Class PatternMatch
	#tag Method, Flags = &h0
		Sub Constructor(patternType As GlobalConstants.ePatternType, position As Integer, length As Integer, description As String)
		  mPatternType = patternType
		  mPosition = position
		  mLength = length
		  mDescription = description
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetTypeName() As String
		  Select Case mPatternType
		  Case GlobalConstants.ePatternType.Dictionary
		    Return GlobalConstants.kPatternNameDictionary
		  Case GlobalConstants.ePatternType.Keyboard
		    Return GlobalConstants.kPatternNameKeyboard
		  Case GlobalConstants.ePatternType.Sequential
		    Return GlobalConstants.kPatternNameSequential
		  Case GlobalConstants.ePatternType.Repetitive
		    Return GlobalConstants.kPatternNameRepetitive
		  Case GlobalConstants.ePatternType.Date
		    Return GlobalConstants.kPatternNameDate
		  Case GlobalConstants.ePatternType.None
		    Return GlobalConstants.kPatternNameNone
		  Else
		    Return GlobalConstants.kPatternNameUnknown
		  End Select
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetPatternType() As GlobalConstants.ePatternType
		  Return mPatternType
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetPosition() As Integer
		  Return mPosition
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetLength() As Integer
		  Return mLength
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetDescription() As String
		  Return mDescription
		End Function
	#tag EndMethod


	#tag Property, Flags = &h21
		Private mPatternType As GlobalConstants.ePatternType
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mPosition As Integer
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mLength As Integer
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mDescription As String
	#tag EndProperty


End Class
#tag EndClass