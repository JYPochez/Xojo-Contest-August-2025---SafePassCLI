#tag Class
Protected Class ClipboardManager
	#tag Method, Flags = &h0, Description = 436F707920737472696E6720746F2073797374656D20636C6970626F617264206163726F737320616C6C20706C6174666F726D732E2052657475726E732074727565206F6E20737563636573732C2066616C7365206F6E206661696C7572652E0A
		Function CopyToClipboard(text As String) As Boolean
		  // Clear any previous error state
		  mLastError = ""
		  
		  // Validate input
		  If text = "" Then
		    mLastError = GlobalConstants.kErrorClipboardEmptyText
		    Return False
		  End If
		  
		  // Platform-specific clipboard access
		  #If TargetMacOS Then
		    Return CopyToClipboardMac(text)
		  #ElseIf TargetWindows Then
		    Return CopyToClipboardWindows(text)
		  #ElseIf TargetLinux Then
		    Return CopyToClipboardLinux(text)
		  #Else
		    mLastError = GlobalConstants.kErrorClipboardUnsupportedPlatform
		    Return False
		  #EndIf
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21, Description = 6D61634F5320636C6970626F6172642061636365737320757369676E672050617374656200617264204150492E0A
		Private Function CopyToClipboardMac(text As String) As Boolean
		  #If TargetMacOS Then
		    Try
		      // Use echo command with pbcopy - this was working before
		      Dim sh As New Shell
		      sh.Execute("echo " + """" + text.ReplaceAll("""", """""") + """" + " | pbcopy")
		      
		      If sh.ExitCode = 0 Then
		        Return True
		      Else
		        mLastError = GlobalConstants.kErrorClipboardMacException + sh.Result
		        Return False
		      End If
		      
		    Catch e As RuntimeException
		      mLastError = GlobalConstants.kErrorClipboardMacException + e.Message
		      Return False
		    End Try
		  #Else
		    mLastError = GlobalConstants.kErrorClipboardUnsupportedPlatform
		    Return False
		  #EndIf
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21, Description = 57696E646F777320636C6970626F6172642061636365737320757369676E672057696E333220415049207769746820556E69636F646520737570706F72742E0A
		Private Function CopyToClipboardWindows(text As String) As Boolean
		  #If TargetWindows Then
		    Try
		      // Declare Windows API functions
		      Declare Function OpenClipboard Lib "User32" (hWnd As Integer) As Boolean
		      Declare Function EmptyClipboard Lib "User32" () As Boolean
		      Declare Function CloseClipboard Lib "User32" () As Boolean
		      Declare Function SetClipboardData Lib "User32" (uFormat As Integer, hMem As Ptr) As Ptr
		      Declare Function GlobalAlloc Lib "Kernel32" (uFlags As Integer, dwBytes As Integer) As Ptr
		      Declare Function GlobalLock Lib "Kernel32" (hMem As Ptr) As Ptr
		      Declare Function GlobalUnlock Lib "Kernel32" (hMem As Ptr) As Boolean
		      Declare Function GlobalFree Lib "Kernel32" (hMem As Ptr) As Ptr
		    
		    // Constants
		    Const CF_UNICODETEXT = 13
		    Const GMEM_MOVEABLE = 2
		    
		    // Open the clipboard
		    If Not OpenClipboard(0) Then
		      mLastError = GlobalConstants.kErrorClipboardWinOpen
		      Return False
		    End If
		    
		    // Empty existing contents
		    If Not EmptyClipboard() Then
		      Call CloseClipboard()
		      mLastError = GlobalConstants.kErrorClipboardWinEmpty
		      Return False
		    End If
		    
		    // Convert text to UTF-16 (Unicode) for Windows
		    Dim unicodeText As String = text.DefineEncoding(Encodings.UTF16)
		    Dim textLen As Integer = unicodeText.LenB + 2 // +2 for null terminator
		    
		    // Allocate global memory
		    Dim hGlobal As Ptr = GlobalAlloc(GMEM_MOVEABLE, textLen)
		    If hGlobal = Nil Then
		      Call CloseClipboard()
		      mLastError = GlobalConstants.kErrorClipboardWinAlloc
		      Return False
		    End If
		    
		    // Lock memory and copy text
		    Dim pGlobal As Ptr = GlobalLock(hGlobal)
		    If pGlobal = Nil Then
		      Call GlobalFree(hGlobal)
		      Call CloseClipboard()
		      mLastError = GlobalConstants.kErrorClipboardWinLock
		      Return False
		    End If
		    
		    // Copy the Unicode text to global memory
		    Dim mb As MemoryBlock = unicodeText
		    Dim sourceMB As MemoryBlock = unicodeText
		    sourceMB.StringValue(0, sourceMB.Size) = unicodeText
		    
		    // Copy bytes from source to destination
		    For i As Integer = 0 To sourceMB.Size - 1
		      pGlobal.Byte(i) = sourceMB.Byte(i)
		    Next
		    
		    // Unlock memory
		    Call GlobalUnlock(hGlobal)
		    
		    // Set clipboard data
		    Dim result As Ptr = SetClipboardData(CF_UNICODETEXT, hGlobal)
		    If result = Nil Then
		      Call GlobalFree(hGlobal)
		      Call CloseClipboard()
		      mLastError = GlobalConstants.kErrorClipboardWinSetData
		      Return False
		    End If
		    
		    // Close clipboard
		    If Not CloseClipboard() Then
		      mLastError = GlobalConstants.kErrorClipboardWinClose
		      Return False
		    End If
		    
		      Return True
		      
		    Catch e As RuntimeException
		      mLastError = GlobalConstants.kErrorClipboardWinException + e.Message
		      Return False
		    End Try
		  #Else
		    mLastError = GlobalConstants.kErrorClipboardUnsupportedPlatform
		    Return False
		  #EndIf
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21, Description = 4C696E757820636C6970626F6172642061636365737320757369676E672058636C697020636F6D6D616E642D6C696E65207574696C6974792E0A
		Private Function CopyToClipboardLinux(text As String) As Boolean
		  #If TargetLinux Then
		    Try
		    // Try xclip first (most common)
		    If HasXClip() Then
		      Return CopyWithXClip(text)
		    End If
		    
		    // Fallback to xsel
		    If HasXSel() Then
		      Return CopyWithXSel(text)
		    End If
		    
		      // No clipboard utility available
		      mLastError = GlobalConstants.kErrorClipboardLinuxNoUtility
		      Return False
		      
		    Catch e As RuntimeException
		      mLastError = GlobalConstants.kErrorClipboardLinuxException + e.Message
		      Return False
		    End Try
		  #Else
		    mLastError = GlobalConstants.kErrorClipboardUnsupportedPlatform
		    Return False
		  #EndIf
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21, Description = 436865636B206966207863666970207574696C69747920697320617661696C61626C65206F6E2074686520737973716569D2E0A
		Private Function HasXClip() As Boolean
		  #If TargetLinux Then
		    Try
		      Dim sh As New Shell
		      sh.Execute("which xclip")
		      Return sh.ExitCode = 0
		    Catch
		      Return False
		    End Try
		  #Else
		    Return False
		  #EndIf
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21, Description = 436865636B2069662078736165EA207574696C69747920697320617661696C61626C65206F6E2074686520737973746560D2E0A
		Private Function HasXSel() As Boolean
		  #If TargetLinux Then
		    Try
		      Dim sh As New Shell
		      sh.Execute("which xsel")
		      Return sh.ExitCode = 0
		    Catch
		      Return False
		    End Try
		  #Else
		    Return False
		  #EndIf
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21, Description = 436F707920746F20636C6970626F61726420757369676E672078636C6970207574696C6974792E0A
		Private Function CopyWithXClip(text As String) As Boolean
		  #If TargetLinux Then
		    Try
		      Dim sh As New Shell
		      sh.Execute("echo """ + text.ReplaceAll("""", """""") + """ | xclip -selection clipboard")
		      
		      If sh.ExitCode = 0 Then
		        Return True
		      Else
		        mLastError = GlobalConstants.kErrorClipboardLinuxXClip + sh.Result
		        Return False
		      End If
		      
		    Catch e As RuntimeException
		      mLastError = GlobalConstants.kErrorClipboardLinuxXClipException + e.Message
		      Return False
		    End Try
		  #Else
		    mLastError = GlobalConstants.kErrorClipboardUnsupportedPlatform
		    Return False
		  #EndIf
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21, Description = 436F707920746F20636C6970626F61726420757369676E672078666565EC207574696C6974792E0A
		Private Function CopyWithXSel(text As String) As Boolean
		  #If TargetLinux Then
		    Try
		      Dim sh As New Shell
		      sh.Execute("echo """ + text.ReplaceAll("""", """""") + """ | xsel --clipboard --input")
		      
		      If sh.ExitCode = 0 Then
		        Return True
		      Else
		        mLastError = GlobalConstants.kErrorClipboardLinuxXSel + sh.Result
		        Return False
		      End If
		      
		    Catch e As RuntimeException
		      mLastError = GlobalConstants.kErrorClipboardLinuxXSelException + e.Message
		      Return False
		    End Try
		  #Else
		    mLastError = GlobalConstants.kErrorClipboardUnsupportedPlatform
		    Return False
		  #EndIf
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0, Description = 476574207468652066616B7374206572726F72206D6573736167652066726F6D20746865206C617374206661696C6564206F7065726174696F6E2E0A
		Function GetLastError() As String
		  Return mLastError
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0, Description = 436865636B2069662065636C6970626F61726420737570706F7274206973206176AD696C61626C65206F6E2074686973657073797374656D2E0A
		Function IsClipboardAvailable() As Boolean
		  #If TargetMacOS Then
		    #If TargetMachO Then
		      Return True // macOS with Mach-O runtime always has clipboard support
		    #Else
		      Return False // Fallback for unsupported macOS configurations
		    #EndIf
		  #ElseIf TargetWindows Then
		    Return True // Windows always has clipboard support
		  #ElseIf TargetLinux Then
		    Return HasXClip() Or HasXSel()
		  #Else
		    Return False
		  #EndIf
		End Function
	#tag EndMethod


	#tag Property, Flags = &h21, Description = 53746F726573206C61737420656D72726F72206D6573736167652066726F6D206661696C6564206F7065726174696F6E732E0A
		Private mLastError As String
	#tag EndProperty


End Class
#tag EndClass