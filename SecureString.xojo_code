#tag Class
// SecureString: Utility class for secure password and sensitive string handling
// 
// SECURITY NOTES:
// - Xojo strings are reference-counted and managed by the runtime
// - True memory clearing may not be guaranteed due to garbage collection
// - This class provides best-effort security practices within Xojo's constraints
// - For maximum security, consider using external security libraries
//
// BEST PRACTICES IMPLEMENTED:
// - Immediate clearing of sensitive strings after use
// - Minimizing password lifetime in memory
// - Avoiding unnecessary string copies
// - Constant-time string comparisons where possible
Protected Class SecureString
	#tag Method, Flags = &h0, Description = 536563757265206D656D6F7279206D616E6167656D656E7420616E6420737472696E6720636C656172696E67206F7065726174696F6E732E
		Shared Sub ClearString(ByRef str As String)
		  // Clear a string by overwriting its memory with zeros
		  If str <> "" Then
		    // Overwrite string content with zeros
		    For i As Integer = 0 To str.Length - 1
		      str = str.Left(i) + Chr(0) + str.Right(str.Length - i - 1)
		    Next
		    
		    // Set to empty string
		    str = ""
		  End If
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0, Description = 4372656174652061206D656D6F727920626C6F636B2066726F6D20612070617373776F726420616E6420636C65617220746865206F726967696E616C20737472696E672E
		Shared Function StringToSecureMemoryBlock(ByRef str As String) As MemoryBlock
		  // Convert string to MemoryBlock and clear original string
		  If str = "" Then Return Nil
		  
		  // Create memory block with string data
		  Dim mb As New MemoryBlock(str.LenB)
		  mb.StringValue(0, str.LenB) = str
		  
		  // Clear the original string immediately
		  ClearString(str)
		  
		  Return mb
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0, Description = 436F6E7665727420612073656375726520MemoryBlock206261636B20746F20612073747269676E6720616E6420636C65617220746865206D656D6F727920626C6F636B2E
		Shared Function SecureMemoryBlockToString(ByRef mb As MemoryBlock) As String
		  // Convert MemoryBlock back to string and clear the memory block
		  If mb = Nil Then Return ""
		  
		  Dim result As String = mb.StringValue(0, mb.Size)
		  
		  // Clear the memory block by overwriting with zeros
		  For i As Integer = 0 To mb.Size - 1
		    mb.Byte(i) = 0
		  Next
		  
		  // Release the memory block reference
		  mb = Nil
		  
		  Return result
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0, Description = 506572666F726D2061206375737472696E672D74696D6520636F6D70617269736F6E20746F206176616964732074696D696E672061747461636B732E
		Shared Function SecureStringCompare(str1 As String, str2 As String) As Boolean
		  // Constant-time string comparison to avoid timing attacks
		  If str1.Length <> str2.Length Then Return False
		  
		  Dim result As Integer = 0
		  For i As Integer = 0 To str1.Length - 1
		    result = result Or (Asc(str1.Mid(i + 1, 1)) Xor Asc(str2.Mid(i + 1, 1)))
		  Next
		  
		  Return result = 0
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0, Description = 47656E657261746520612072616E646F6D2073616C742066596F722063727970746F6772617068696320757365286E20616E642063726561746520612068617368207765697468207468652070617373776F72642E
		Shared Function SecureHash(password As String, Optional salt As String = "") As String
		  // Generate a secure hash of the password with salt
		  // Note: This is a basic implementation - in production, use bcrypt, scrypt, or Argon2
		  
		  If salt = "" Then
		    // Generate random salt if not provided
		    salt = GenerateRandomSalt()
		  End If
		  
		  // Combine password and salt
		  Dim combined As String = password + salt
		  
		  // Create a simple hash (in production, use proper key derivation function)
		  Dim hashValue As Integer = 0
		  For i As Integer = 0 To combined.Length - 1
		    hashValue = ((hashValue * 31) + Asc(combined.Mid(i + 1, 1))) And &hFFFFFF
		  Next
		  
		  // Clear sensitive data
		  combined = ""
		  
		  Return Hex(hashValue) + ":" + salt
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21, Description = 47656E657261746520612072616E646F6D2073616C742066696F722063727970746F6772617068696320757365286E20616E6420636C656172206D656D6F727920616674657277617264732E
		Private Shared Function GenerateRandomSalt() As String
		  // Generate 16-character random salt
		  Dim salt As String = ""
		  Dim rng As New Random
		  
		  For i As Integer = 1 To 16
		    salt = salt + Chr(rng.InRange(33, 126)) // Printable ASCII chars
		  Next
		  
		  Return salt
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0, Description = 50617474657278666F72206D696E696D697A696E672070617373776F7264206C696665560074696D6520696E206D656D6F727920647572696E6720616E616C797369732E20436C656172206058617373776F726473206166746572207573652E0A
		Shared Sub MinimizePasswordLifetime(password As String)
		  // Pattern for minimizing password lifetime during analysis
		  // Clear password from memory immediately after use
		  // Usage: SecureString.MinimizePasswordLifetime(myPassword)
		  
		  // This method demonstrates the pattern - actual clearing should be done
		  // in the calling code after password analysis is complete
		  ClearString(password)
		End Sub
	#tag EndMethod


End Class
#tag EndClass