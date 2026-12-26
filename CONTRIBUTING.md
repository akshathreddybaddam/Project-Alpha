
# How we work on Project-Alpha

These are the rules our team follows so six people can build one operating
system without breaking each other's work. Read this before your first pull
request.

## Making a change

1. Update your copy: `git switch main` and `git pull`.
2. Make a new branch: `git switch -c stage1/short-description`.
3. Make your changes. Commit often, with clear messages.
4. Push your branch: `git push -u origin stage1/short-description`.
5. Open a pull request on GitHub and fill in all three sections of the template.
6. A teammate reviews it. When they approve, they merge it and delete the branch.
7. Switch back to `main` and pull again before starting your next task.

## Branch names

Use `stage<number>/<short-description>`, for example `stage1/boot-code` or
`stage2/kernel-printf`. If two people might pick the same description, add
your name at the end.

## Commit messages and PR titles

- One short line that says what the change does.
- Start with a verb, in the present tense: "Add kernel printf", "Fix stack
  setup". Not "fixed stuff".
- Because we use Squash and merge, the PR title becomes the commit message on
  `main`, so write a good PR title too.

## Pull request rules

- Never push straight to `main`. GitHub blocks it anyway.
- Fill in all three sections of the template: What changed, Which stage, and
  How I tested it.
- A pull request with an empty "How I tested it" will not be approved.
- You cannot review or merge your own pull request.
- The reviewer reads every changed line, comments on anything unclear, then
  approves.
- The reviewer merges using **Squash and merge**, then deletes the branch.
- Keep pull requests small. One task per pull request is easier to review.

## Keeping `main` healthy

- `main` must always build and boot. If you break it, fix it first.
- Do not commit generated files such as compiler output. The `.gitignore`
  covers them, so check `git status` before you commit.
- Do not commit passwords, keys or personal information. Use your GitHub
  noreply email address in Git.