# Publish this repository

Suggested repository name: `instantquery-ai`

Suggested description: Full-stack natural-language data analysis with FastAPI, React, Gemini, validated SQL, interactive charts and downloadable reports.

## GitHub website

1. Create a new empty repository named instantquery-ai in your account. Choose visibility deliberately. Do not initialize a README or license because the files are included here.
2. Extract this ZIP. Open the InstantQuery_AI folder.
3. On GitHub select Add file > Upload files. Upload the CONTENTS of InstantQuery_AI, not the ZIP itself or its outer directory. Include .gitignore and .github; command-line Git is more reliable for hidden files.
4. Review the staged files and commit. Never add your local .env, secure_data, private datasets, credentials or installed dependencies.

## Command line (recommended)

Open a terminal inside the extracted InstantQuery_AI folder. Replace YOUR_USERNAME below with your actual GitHub username after creating the empty repository.

```bash
git init
git branch -M main
git add .
git status
git commit -m "Add InstantQuery AI capstone application"
git remote add origin https://github.com/YOUR_USERNAME/instantquery-ai.git
git push -u origin main
```

Git may ask you to configure your name/email and authenticate. Use GitHub's normal sign-in or credential manager; never put a password/token into these files. Inspect git status before committing. Local configuration and state are intentionally excluded.

GitHub Actions runs provider-free checks on push/pull request. No Gemini secret is needed for those checks. Dependency audit results reflect packages available when the workflow runs and can change over time.

No remote repository has been created or published by preparing this package.
