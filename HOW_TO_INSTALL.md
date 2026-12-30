# How to Install Perfect Vanilla

There are three ways to install **Perfect Vanilla**. Regardless of which method you choose, the end result is completely identical.

---

## Method 1: Modrinth *(Recommended)*

The easiest and fastest way to get started, especially if you use the Modrinth App or a compatible launcher.

1. Visit the [Perfect Vanilla Modrinth page](https://modrinth.com/modpack/perfect-vanilla).
2. Click the green **Download** button.
3. Select the latest available version.
4. Let your launcher handle the rest.

---

## Method 2: GitHub Releases

Best if you prefer downloading the pack directly from GitHub and importing it manually.

1. Open the [Perfect Vanilla GitHub repository](https://github.com/Ranux-Official/Perfect-Vanilla/releases).
2. Download the latest `.mrpack` file.
3. Open your Minecraft launcher (e.g., Modrinth App, Prism Launcher).
4. Import the downloaded `.mrpack` file.

---

## Method 3: Build from Source

This method is intended for developers and users who want to build the modpack locally from the source repository.

### 1. Clone the Repository

    git clone https://github.com/Ranux-Official/Perfect-Vanilla.git
    cd Perfect-Vanilla

### 2. Run the Build Script

Navigate to the release script directory, make the script executable, and run it:

    cd release_client
    chmod +x pack.sh
    ./pack.sh

### 3. Locate the Generated Package

Once the script has finished successfully, it will generate a `.mrpack` file under `/release`.

### 4. Install the Modpack

Import the generated `.mrpack` file into your Minecraft launcher. The launcher will automatically handle the installation.

### 5. Important Note About `base_client`

The contents of the `base_client` directory are **not the modpack itself**. They serve as the foundation used to build the actual modpack.

You do **not** need to build, install, or import `base_client` separately.