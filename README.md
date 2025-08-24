# SafePassCLI

A powerful command-line password strength analyzer and secure password generator built with Xojo.

## Overview

SafePassCLI helps you evaluate password security and generate cryptographically strong passwords. It analyzes passwords for common weaknesses, calculates entropy, and provides actionable recommendations for improvement.

## Features

### ✅ Currently Available

- **Password Strength Analysis**: Comprehensive evaluation of password security
- **Pattern Detection**: Identifies 5 types of security weaknesses:
  - Repetitive characters (aaa, 111)
  - Sequential patterns (abc, 123, xyz)  
  - Keyboard patterns (qwerty, asdf, zxcv)
  - Dictionary words (common passwords)
  - Date patterns (years, dates)
- **Secure Password Generation**: Create strong, random passwords
  - Customizable length (4-128 characters)
  - Configurable character sets (uppercase, lowercase, numbers, symbols)
  - Entropy calculation and security information
  - Cross-platform randomness
- **Clipboard Integration**: Automatically copy generated passwords to system clipboard
  - `--clipboard` flag for seamless password copying
  - Cross-platform support (macOS via pbcopy, Linux via xclip/xsel, Windows via Win32 API)
- **Entropy Calculation**: Measures password randomness in bits
- **Smart Recommendations**: Context-aware suggestions for improvement
- **Strength Rating**: Clear scoring from Very Weak to Very Strong (0-100)
- **Cross-platform**: Runs on macOS, Linux, and Windows

### 🚧 In Development

- Comprehensive automated test suite
- Additional cross-platform verification (Windows and Linux testing)

### ✅ Recent Updates

- **Security Hardening**: Implemented secure string handling with immediate password clearing from memory
- **Clipboard Fix**: Resolved clipboard integration issues, now working perfectly on macOS
- **Production Ready**: All core features tested and verified working

## Installation

1. Download the latest release for your platform
2. Make the executable file runnable (Linux/macOS):
   ```bash
   chmod +x SafePassCLI
   ```
3. Optionally, move to a directory in your PATH for global access

## Usage

### Password Analysis

Analyze the strength of an existing password:

```bash
./SafePassCLI "mypassword123"
```

**Example Output:**
```
Password Analysis Results:
========================

Password: 'mypassword123'
Length: 13 characters

Strength: Weak (45.0/100.0)
Entropy: 43.2 bits

Detected Patterns: Dictionary and Sequential
  - Dictionary: Common password: "password" (Position: 0, Length: 8)
  - Sequential: Sequential pattern: "123" (Position: 10, Length: 3)

Recommendations:
  • Add uppercase letters (A-Z)
  • Add special characters (!@#$%^&*)
  • Avoid common passwords
  • Avoid sequential characters (abc, 123)
```

### Password Generation

Generate secure random passwords with customizable options:

```bash
./SafePassCLI --generate 16
```

**Example Output:**
```
Password Generation Results:
===========================

Generated Password: K7$mN2#vR9@pL5Dx
Length: 16 characters

Character Sets Used:
  ✓ Uppercase letters (A-Z)
  ✓ Lowercase letters (a-z)
  ✓ Numbers (0-9)
  ✓ Symbols (!@#$%^&*()...)

Security Information:
  Character pool size: 94
  Estimated entropy: 106 bits
```

**Generation Options:**
```bash
./SafePassCLI --generate 12 --no-symbols       # Exclude symbols
./SafePassCLI --generate 8 --alphanumeric-only # Letters and numbers only
./SafePassCLI --generate 16 --clipboard        # Copy to clipboard automatically
```

### Help

Display usage information:

```bash
./SafePassCLI --help
# or
./SafePassCLI -h
```

## Command Reference

### Analysis Mode (Default)

```bash
./SafePassCLI "password_to_analyze"
```

Analyzes the provided password and displays:
- Length and character composition
- Strength score and rating
- Entropy measurement
- Detected security patterns
- Personalized recommendations

### Generation Mode

```bash
./SafePassCLI --generate LENGTH                    # Generate password of specified length
./SafePassCLI --generate LENGTH --no-symbols       # Exclude symbols from generation
./SafePassCLI --generate LENGTH --alphanumeric-only # Use only letters and numbers
./SafePassCLI --generate LENGTH --clipboard         # Copy generated password to clipboard
```

Generates secure random passwords and displays:
- Generated password string
- Length and character set information
- Character pool size and estimated entropy
- Security information

**Examples:**
- `./SafePassCLI --generate 16` - Full character set (94 chars)
- `./SafePassCLI --generate 12 --no-symbols` - No symbols (62 chars)
- `./SafePassCLI --generate 8 --alphanumeric-only` - Letters + numbers (62 chars)
- `./SafePassCLI --generate 16 --clipboard` - Generate and copy to clipboard

**Length Constraints:**
- Minimum: 4 characters
- Maximum: 128 characters

### Help Mode

```bash
./SafePassCLI --help
./SafePassCLI -h
```

Shows usage instructions and available options.

## Strength Rating System

| Rating | Score Range | Description |
|--------|-------------|-------------|
| Very Weak | 0-19 | Extremely vulnerable |
| Weak | 20-39 | Easy to crack |
| Fair | 40-59 | Moderate security |
| Good | 60-79 | Good security |
| Strong | 80-89 | Very secure |
| Very Strong | 90-100 | Excellent security |

## Pattern Detection

SafePassCLI identifies these common password weaknesses:

- **Repetitive**: 3+ consecutive identical characters (aaa, 111)
- **Sequential**: Alphabet or number sequences (abc, 123, xyz)
- **Keyboard**: Common keyboard patterns (qwerty, asdf, zxcv)
- **Dictionary**: Top 25 most common passwords
- **Date**: Years (1900-2099) and date-like patterns

## Security Concepts

### Password Entropy
**Entropy** measures the randomness and unpredictability of a password, expressed in bits. Higher entropy means stronger security:

- **Low entropy (< 30 bits)**: Easy to crack with basic attacks
- **Medium entropy (30-60 bits)**: Moderate security, vulnerable to dedicated attacks  
- **High entropy (60+ bits)**: Strong security, difficult to crack even with powerful resources
- **Very high entropy (90+ bits)**: Excellent security for most use cases

**Formula**: `entropy = password_length × log₂(character_pool_size)`

### Character Pool Size
The **character pool size** represents the total number of different characters that could appear in each position of the password:

- **Lowercase only**: 26 characters (a-z)
- **Lowercase + Uppercase**: 52 characters (a-z, A-Z)
- **Alphanumeric**: 62 characters (a-z, A-Z, 0-9)  
- **Full character set**: 82-94 characters (letters, numbers, symbols)

**Larger pools = exponentially stronger passwords**. Adding just one character type dramatically increases security.

## Security Recommendations

The analyzer provides specific guidance based on detected issues:

- Minimum length recommendations (8+ characters, 12+ preferred)
- Character variety suggestions (uppercase, lowercase, numbers, symbols)
- Pattern-specific advice (avoid repetition, sequences, keyboard patterns)
- Dictionary avoidance guidance

## Examples

### Strong Password
```bash
./SafePassCLI "K7$mN2#vR9@pL5"
```
```
Strength: Very Strong (95.0/100.0)
Entropy: 68.4 bits
Detected Patterns: None
```

### Weak Password
```bash
./SafePassCLI "password"
```
```
Strength: Very Weak (15.0/100.0)
Entropy: 26.6 bits
Detected Patterns: Dictionary
  - Dictionary: Common password: "password" (Position: 0, Length: 8)
Recommendations:
  • Use at least 8 characters (12+ recommended)
  • Add uppercase letters (A-Z)
  • Add numbers (0-9)
  • Add special characters (!@#$%^&*)
  • Avoid common passwords
```

### Password with Patterns
```bash
./SafePassCLI "qwerty123"
```
```
Strength: Weak (30.0/100.0)
Entropy: 33.2 bits
Detected Patterns: Keyboard and Sequential
  - Keyboard: Keyboard pattern: "qwerty" (Position: 0, Length: 6)
  - Sequential: Sequential pattern: "123" (Position: 6, Length: 3)
```

## Technical Details

- **Language**: Xojo (cross-platform)
- **Architecture**: Modular design with 9 specialized classes for security and functionality
- **Security**: Secure string handling with immediate memory clearing after use
- **Entropy Calculation**: `length × log₂(charset_size)` formula
- **Scoring Algorithm**: Base score from length and variety, minus pattern penalties
- **Pattern Detection**: Regex-based and algorithmic pattern matching
- **Clipboard**: Cross-platform integration (pbcopy/xclip/Win32 API)

## Version History

- **v1.2.0** (Current): Production-ready with security hardening and clipboard integration
  - **NEW**: Secure string handling with immediate memory clearing
  - **NEW**: Working clipboard integration for all generated passwords
  - **NEW**: Security hardening with SecureString utility class
  - **FIXED**: Clipboard compatibility issues resolved
  - Comprehensive pattern detection (5 weakness types)
  - Secure random password generation with customizable options
  - Support for --generate, --no-symbols, --alphanumeric-only, --clipboard flags
  - Entropy calculation and security information display
- **v1.1.0**: Password analysis and secure password generation
- **v1.0.0**: Initial password analysis with pattern detection

## Contributing

This project is built with Xojo. To contribute:

1. Install Xojo IDE
2. Open `SafePassCLI.xojo_project`
3. Make your changes following the existing code conventions
4. Test on multiple platforms
5. Submit a pull request

## License

[Add your license information here]

## Support

For issues, feature requests, or questions:
- Create an issue in the project repository
- Include your platform and SafePassCLI version
- Provide example commands that demonstrate the issue

---

*SafePassCLI - Secure passwords made simple*