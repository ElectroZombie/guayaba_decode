# **Guayaba Decode**

![Guayaba Decode](/assets/images/logo.png "Hover text")

## **A mobile application to encrypt/decrypt text**

**Version 3.2.3**

### **What does it do?**

Guayaba Decode lets you encrypt text using the Guayaba Language algorithm, making it unreadable to anyone without the key. You can also decrypt text that was encrypted with this app (or method-dependent compatible tools).

### **Features**

- **3 encryption methods** - Choose from different algorithms to scramble your text
- **File support** - Load and save text from/to .txt, .doc, and .docx files
- **Clipboard copy** - Quickly copy encrypted/decrypted text to clipboard
- **Real-time transformation** - See results as you type
- **Method selection** - Switch between encryption methods easily
- **Clean light mode UI** - Easy-on-eyes interface with improved contrast and readability
- **Audit log** - Encryption operations are logged for security and debugging

### **How to use**

#### **Encrypting text**

1. **Open the app** - Launch Guayaba Decode
2. **Select a method** - Tap the method number (1, 2, or 3) in the top menu
3. **Enter text** - Type or paste the text you want to encrypt in the main area
4. **Watch it encrypt** - The text will automatically transform as you type
5. **Copy or save** - Use the buttons below:
   - "COPY TO CLIPBOARD" - copies the encrypted text
   - "SAVE FILE" - saves as .txt, .docx, or .doc

#### **Decrypting text**

1. **Make sure text is encrypted** - The app shows "TEXT ENCRYPTED" when active
2. **Select the same method** - Use the method that was used for encryption
3. **Enter the encrypted text** - Paste or type the encrypted text
4. **See the result** - The text will decrypt automatically
5. **Copy or save** - Use the same buttons as above

#### **Loading from a file**

1. Tap "LOAD FILE" in the bottom menu
2. Select a .txt, .doc, or .docx file
3. The file content will appear in the text area
4. If the content is encrypted, the app will detect it and ask if you want to decrypt

#### **Erasing text**

- Tap "ERASE ALL" to clear everything and start fresh

### **Encryption methods**

| Method | Description |
|--------|-------------|
| **Method 1** | Simple character mapping with random pivot and gap |
| **Method 2** | Complex position-based encryption |
| **Method 3** | Simple sequential mapping |

*Methods 2 and 3 may work best with shorter text entries.*

### **Tips**

- **Remember the method you used** - You must use the same method to decrypt
- **Method 1** is the most reliable for longer texts
- **File formats** supported: `.txt`, `.doc`, `.docx`
- **Unsupported content** will show the original text if decryption fails
- **Switch to light mode** - Available in the app settings for a cleaner look
- **Check audit log** - View encryption/decryption history in the app menu

### **Building (for developers)**

This section is for developers who want to build or modify the app:

- **Flutter SDK**: >=3.4.0 <4.0.0
- **Dart SDK**: compatible with Flutter
- **Java**: Version 21+
- **Android SDK**: 36.0.0+

Run `flutter pub get` to install dependencies, then `flutter run` to launch.

### **Author**

**Eric Michel Villavicencio Reyes**  
[GitHub](https://github.com/ElectroZombie)

-----

**V3.2.3** | Built on Linux x64 6.12.68-1-MANJARO | VSCODE: 1.107.1