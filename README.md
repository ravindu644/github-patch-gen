# GitHub Patch Generator

A simple Bash script to download `.patch` files from GitHub commit URLs without cloning the repository. It automatically names the file based on the commit subject.

## Usage

1. Make the script executable:
   ```bash
   chmod +x patch-gen.sh
   ```

2. Run the script with a GitHub commit URL:
   ```bash
   ./patch-gen.sh https://github.com/user/repo/commit/hash
   ```

## Example

```bash
./patch-gen.sh https://github.com/GoRhanHee/android_kernel_samsung_exynos9820/commit/a88e311521bcbf57911ff7549ff35c92c97fc7cd
```

The output will be:
`Success! Patch saved as: staging_android_lowmemorykiller_Fix_incorrect_type_in_assignment.patch`

## Dependencies
- `curl`
- `sed`, `grep`, `tr` (Standard Unix tools)
