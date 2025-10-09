# Autonomo Universal App Quota System

The Autonomo Universal App Quota System is engineered to provide robust API quota management capabilities across a wide variety of application environments. It operates on the core principle that the user's Autonomo API key is a sensitive secret. Our client libraries are designed to act as secure custodians of this secret on the user's behalf, making direct client-side integration a primary and intended use case.

The system's foundation is a high-performance Rust core, exposed through a stable C-style Foreign Function Interface (FFI). This allows the core logic to be accessed from virtually any programming language or runtime environment.

## System Architecture & Security

*   **Core Engine:** Written in Rust for performance and safety.
*   **Cross-Platform Access:** Exposed via a C FFI, enabling bindings for WebAssembly, Node.js, Python, PHP, .NET, and more.
*   **Security Model:** Emphasizes client-side security. The application integrating the system is responsible for securely handling the user's API key, protecting it from unauthorized access. Encryption is employed, particularly in browser environments using Web Crypto APIs, and secure file storage mechanisms are used for native applications.

## Integration Interfaces

The Autonomo System provides different integration points depending on your target platform:

### 1. WebAssembly (Browser Frontend)

Integrate quota management directly into your web application's frontend. The system's Rust core is compiled to WebAssembly (WASM) for execution within the browser.

*   **Security:** The user's API key must be protected. The recommended approach involves:
    1.  Loading the `autonomo_quota_client` WASM module.
    2.  Prompting the user for their Autonomo API key and a temporary "session passkey".
    3.  Encrypting the API key using the session passkey via the browser's Web Crypto API.
    4.  Storing the encrypted key (ciphertext) in `localStorage`. The session passkey is *not* stored and must be re-entered per session.
    5.  Upon unlocking the session, decrypting the key in memory to initialize the WASM client.
*   **Functionality:** The initialized client handles all subsequent quota checks, JWT validation, and background API synchronization transparently. This ensures the API key remains encrypted at rest.

### 2. Native Libraries (Python, PHP, C#, etc.)

For applications running outside the browser (e.g., Python scripts, PHP backends, C#/.NET apps, CLIs), the system utilizes a compiled native shared library (`libautonomo_quota.so`, `.dll`, `.dylib`).

*   **Python:** Use the `ctypes` or `cffi` libraries to interface with the shared library.
    1.  **Distribution:** Include `libautonomo_quota` alongside your Python application.
    2.  **Key Management:** Your application prompts the user for their API key (e.g., via a CLI command like `your-tool set-key <key>`) and passes it to the library, which stores it securely in the user's configuration directory.
    3.  **Integration Example:**
        ```python
        import ctypes

        # Load the shared library (adjust path as needed)
        lib = ctypes.CDLL("./libautonomo_quota.so") 

        # Define C function signatures (refer to documentation for full signatures)
        lib.init_client_from_storage.restype = ctypes.c_void_p 
        lib.check_and_use.argtypes = [ctypes.c_void_p]
        lib.check_and_use.restype = ctypes.c_int # 0 indicates success

        # Initialize the client - loads key from secure storage
        client_handle = lib.init_client_from_storage()

        # Perform an action protected by the quota system
        if client_handle and lib.check_and_use(client_handle) == 0:
            print("Success! Quota available.")
            # Proceed with the protected action
        else:
            print("Quota check failed or client initialization error.")
        # Remember to free resources if applicable (check library specifics)
        ```

*   **PHP (CLI/Backend):** Utilize the built-in `FFI` extension (PHP 7.4+).
    1.  **Library Access:** Ensure `libautonomo_quota` is accessible by the PHP process.
    2.  **Key Management:** Similar to Python, your application handles collecting and securely storing the API key via library functions.
    3.  **Integration Example:**
        ```php
        <?php
        // Define C API signature and load library
        $ffi = FFI::cdef(
            "void* init_client_from_storage(); int check_and_use(void* client);", 
            "libautonomo_quota.so" // Adjust path as needed
        );

        // Initialize the client
        $client = $ffi->init_client_from_storage();

        // Perform protected action
        if ($client !== null && $ffi->check_and_use($client) === 0) {
            echo "Success! Quota available.\n";
            // Proceed with protected action
        } else {
            echo "Quota check failed or client initialization error.\n";
        }
        // Free resources if needed
        ```

*   **C# (.NET):** Use Platform Invocation Services (P/Invoke) to call the native library (`autonomo_quota.dll`).
    1.  **Distribution:** Place the DLL alongside your application executable.
    2.  **Key Management:** Your C# application collects the API key and uses library functions for secure initialization and storage.
    3.  **Integration Example:**
        ```csharp
        using System;
        using System.Runtime.InteropServices;

        public class AutonomoQuotaManager
        {
            private const string DllName = "autonomo_quota.dll"; // Adjust for platform if needed

            [DllImport(DllName, CallingConvention = CallingConvention.Cdecl)]
            private static extern IntPtr init_client_from_storage();

            [DllImport(DllName, CallingConvention = CallingConvention.Cdecl)]
            private static extern int check_and_use(IntPtr clientHandle);
            
            [DllImport(DllName, CallingConvention = CallingConvention.Cdecl)]
            private static extern void free_client(IntPtr clientHandle); // Example cleanup function

            public static bool TryPerformQuotaProtectedAction()
            {
                IntPtr clientHandle = init_client_from_storage();
                bool success = false;

                if (clientHandle != IntPtr.Zero)
                {
                    try 
                    {
                        if (check_and_use(clientHandle) == 0)
                        {
                            Console.WriteLine("Success! Quota available.");
                            success = true;
                            // ... perform protected logic ...
                        }
                        else
                        {
                            Console.WriteLine("Quota check failed.");
                        }
                    }
                    finally 
                    {
                        // Ensure cleanup even if errors occur during protected logic
                        free_client(clientHandle); 
                    }
                }
                else {
                     Console.WriteLine("Client initialization failed.");
                }
                return success;
            }

            // Example Usage:
            // public static void Main(string[] args) {
            //     TryPerformQuotaProtectedAction();
            // }
        }
        ```

### 3. Node.js (Native Addon)

The recommended approach for Node.js applications (e.g., Electron, server-side, CLI tools) is via a pre-compiled native addon.

*   **Package:** Install the official `autonomo-quota-client` NPM package, which bundles the native addon built using Node.js N-API.
*   **Key Management:** Your application obtains the API key from the user and uses a provided library function to store it securely.
*   **Integration Example:**
    ```javascript
    // npm install autonomo-quota-client
    const autonomo = require('autonomo-quota-client');

    async function performAction() {
      try {
        // Initializes the client, automatically loading the key from secure storage
        const client = await autonomo.initClient(); 
        
        // checkAndUse() returns a promise that resolves on success 
        // or rejects if quota is unavailable or other errors occur.
        await client.checkAndUse(); 
        
        console.log('Success! Quota available.');
        // ... perform protected logic ...

      } catch (error) {
        console.error('Quota system error:', error.message);
      }
    }

    performAction();
    ```

### 4. Rust (Direct Integration)

For Rust applications, the most straightforward integration involves adding the `autonomo-quota-client` crate directly.

*   **Dependency:** Add the crate to your `Cargo.toml`.
    ```toml
    [dependencies]
    autonomo-quota-client = "1.0.0" # Use the latest published version
    tokio = { version = "1", features = ["full"] } # If using async main/functions
    ```
*   **Key Management:** Your application is responsible for obtaining the user's API key and passing it to the client library during initialization or configuration, which then handles secure storage.
*   **Integration Example:**
    ```rust
    use autonomo_quota_client::{QuotaClient, QuotaError};

    async fn execute_protected_task() -> Result<(), QuotaError> {
        // Initializes the client, loading the key from its default secure storage location.
        // Pass the key manually if needed: QuotaClient::new(api_key)?
        let mut client = QuotaClient::from_storage()?; 

        // Check quota and consume if available. Returns Result<(), QuotaError>.
        client.check_and_use().await?; 

        println!("Success! Quota available.");
        // ... perform the application's core logic that requires quota ...
        Ok(())
    }

    #[tokio::main]
    async fn main() {
        match execute_protected_task().await {
            Ok(_) => println!("Task completed successfully."),
            Err(e) => eprintln!("Operation failed: {}", e),
        }
    }
    ```

The Autonomo Universal App Quota System provides a flexible and secure way to integrate essential quota management into your applications, regardless of the target platform or language.
