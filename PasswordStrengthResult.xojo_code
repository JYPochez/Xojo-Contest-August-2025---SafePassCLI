#tag Class
Protected Class PasswordStrengthResult
	#tag Method, Flags = &h0
		Sub Constructor()
		  mScore = 0
		  mStrengthLevel = GlobalConstants.ePasswordStrength.VeryWeak
		  mEntropy = 0.0
		  Redim mRecommendations(-1)
		  Redim mPatterns(-1)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub AddPattern(pattern As PatternMatch)
		  mPatterns.Add(pattern)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub AddRecommendation(recommendation As String)
		  mRecommendations.Add(recommendation)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub UpdateStrengthLevel()
		  If mScore >= GlobalConstants.kStrengthThresholdVeryStrong Then
		    mStrengthLevel = GlobalConstants.ePasswordStrength.VeryStrong
		  ElseIf mScore >= GlobalConstants.kStrengthThresholdStrong Then
		    mStrengthLevel = GlobalConstants.ePasswordStrength.Strong
		  ElseIf mScore >= GlobalConstants.kStrengthThresholdGood Then
		    mStrengthLevel = GlobalConstants.ePasswordStrength.Good
		  ElseIf mScore >= GlobalConstants.kStrengthThresholdFair Then
		    mStrengthLevel = GlobalConstants.ePasswordStrength.Fair
		  ElseIf mScore >= GlobalConstants.kStrengthThresholdWeak Then
		    mStrengthLevel = GlobalConstants.ePasswordStrength.Weak
		  Else
		    mStrengthLevel = GlobalConstants.ePasswordStrength.VeryWeak
		  End If
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetStrengthLabel() As String
		  Select Case mStrengthLevel
		  Case GlobalConstants.ePasswordStrength.VeryWeak
		    Return GlobalConstants.kLabelStrengthVeryWeak
		  Case GlobalConstants.ePasswordStrength.Weak
		    Return GlobalConstants.kLabelStrengthWeak
		  Case GlobalConstants.ePasswordStrength.Fair
		    Return GlobalConstants.kLabelStrengthFair
		  Case GlobalConstants.ePasswordStrength.Good
		    Return GlobalConstants.kLabelStrengthGood
		  Case GlobalConstants.ePasswordStrength.Strong
		    Return GlobalConstants.kLabelStrengthStrong
		  Case GlobalConstants.ePasswordStrength.VeryStrong
		    Return GlobalConstants.kLabelStrengthVeryStrong
		  Else
		    Return GlobalConstants.kLabelStrengthVeryWeak
		  End Select
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetScore() As Double
		  Return mScore
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub SetScore(score As Double)
		  mScore = score
		  UpdateStrengthLevel()
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetStrengthLevel() As GlobalConstants.ePasswordStrength
		  Return mStrengthLevel
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetEntropy() As Double
		  Return mEntropy
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub SetEntropy(entropy As Double)
		  mEntropy = entropy
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetPatterns() As PatternMatch()
		  Return mPatterns
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetRecommendations() As String()
		  Return mRecommendations
		End Function
	#tag EndMethod


	#tag Property, Flags = &h21
		Private mScore As Double
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mStrengthLevel As GlobalConstants.ePasswordStrength
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mEntropy As Double
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mPatterns() As PatternMatch
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mRecommendations() As String
	#tag EndProperty


End Class
#tag EndClass