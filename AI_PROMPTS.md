# AI prompts

Every prompt I gave the AI assistant (Claude Code) while building Notice 101, in order. Each one is edited for spelling and clarity, with the meaning unchanged. Long pasted material (the job circular, the application form's field list, a run log) is summarised in [brackets]. Times are Dhaka time (UTC+6).

The _Result_ line under each prompt is a one-line summary of what came out of it.

## 1. 2026-12-10 19:07

> [Attached: my CV and the assessment brief, both PDFs.]
> [Pasted: the 10 Minute School job circular for Junior Product Engineer (Flutter).]
>
> I'm applying to 10 Minute School. Here is the job circular, and here is the assessment task. Let's plan first. Then I'll create the Flutter project, and we'll build the app according to the brief. How should we start?

_Result:_ Read the brief and circular; proposed the plan: feature-first clean architecture, the stack, phases and one commit per phase.

## 2. 2026-12-10 19:09

> Do you mean the app will be named notice_101? And are we following a feature-first clean architecture?

_Result:_ Confirmed the app name notice_101 and the feature-first clean architecture.

## 3. 2026-12-10 19:15

> I've created the project in this folder and made an initial commit in notice_101. Take a look at it, and let's start building.
>
> - Let's make the commit history clean and meaningful for the reviewer.
> - Update your memory so this context carries over to every new chat.
> - Our planning notes stay in the task folder, outside git. Only the project itself is a repository.
> - Don't commit anything yourself. I'll review and commit, so give me a commit message after every phase.
> - Follow clean architecture strictly, with Dio and go_router, and add only the packages we really need.

_Result:_ Saved the working rules: notes outside git, I commit myself, a commit message after each phase, only packages that are truly needed.

## 4. 2026-12-10 19:18

> One more thing: I already have FVM, so let's use it here too.

_Result:_ Pinned Flutter 3.50.2 with FVM (.fvmrc), which also unlocked stable freezed 4.

## 5. 2026-12-10 19:31

> I noticed you used easy_localization and riverpod_annotation. Why? Which is the better fit here: Flutter's built-in localization (intl / gen-l10n) or easy_localization? And why put go_router inside Riverpod? Would it be better to keep it simple? Explain before we go on.

_Result:_ Explained the choices: easy_localization (required by the brief) vs gen-l10n, and GoRouter in a Riverpod provider.

## 6. 2026-12-10 19:33

> If we may really need it later, keep it as it is.

_Result:_ Kept GoRouter in a provider.

## 7. 2026-12-10 19:35

> We'll probably need shimmer loading. Let's build one central shimmer for the app, then use it across features to make the skeletons. Should I commit first, or should we build it first?

_Result:_ Planned a central hand-built shimmer and skeleton in core (built in Phase 3).

## 8. 2026-12-10 19:36

> I've committed Phase 1. Start Phase 2.

_Result:_ Phase 2: domain and data layers, mock Dio backend.

## 9. 2026-12-10 19:39

> The doc comments (///) you write in the code must be no longer than two lines.

_Result:_ Shortened every /// doc comment to two lines or fewer, and added a check for it.

## 10. 2026-12-10 19:42

> Should I commit the test files, or leave them out of git?

_Result:_ Advised committing the tests.

## 11. 2026-12-10 19:48

> I've pushed everything to GitHub (https://github.com/ReturajProshad/notice_101). While we keep building the app, should I fill in the application form in the meantime? Here is the form.
>
> [Pasted: the field list of the application form.]

_Result:_ Advised preparing the form now and submitting once the app is complete.

## 12. 2026-12-10 19:53

> The app doesn't run on the emulator. Get it running first, then start Phase 3.

_Result:_ Fixed the Android build (Gradle, AGP, Kotlin for Flutter 3.50) and ran the app on the emulator.

## 13. 2026-12-10 20:06

> [Pasted error:] "The current Dart SDK version is 3.12.0. Because notice_101 requires SDK version ^3.14.0, version solving failed."

_Result:_ Pointed VS Code at the FVM SDK (.vscode/settings.json).

## 14. 2026-12-10 20:07

> Are the settings you changed actually needed? If not, remove them.

_Result:_ Trimmed the settings file to the one line that is needed.

## 15. 2026-12-10 20:16

> The app runs, but it crashes when I switch the language to Bangla.
>
> [Pasted run log, which shows: "A MaterialLocalizations delegate that supports the bn locale was not found."]
>
> Should I commit the current work first and then you fix it, or should both go into one commit?

_Result:_ Fixed the Bangla crash: registered material_ui's localization delegates, with a regression test.

## 16. 2026-12-10 20:47

> It works. Start Phase 3.

_Result:_ Phase 3: list UI with loading, empty and error states.

## 17. 2026-12-10 20:48

> From now on, test every screen you build. I also think we could add a responsive wrapper. What do you think? I run the app with F5 in VS Code.

_Result:_ From then on, every screen got widget tests plus an emulator check; added the responsive wrapper.

## 18. 2026-12-10 21:00

> Committed. Start Phase 4.

_Result:_ Phase 4: filters, unread badge, expand in place, optimistic read with rollback, Mark all read, double-tap guard, debug menu.

## 19. 2026-12-10 21:12

> Committed. Start Phase 5.

_Result:_ Phase 5: category chips, swipe read/unread with Undo, attachment chip.

## 20. 2026-12-10 21:22

> Committed. Start Phase 6.

_Result:_ Phase 6: screenshots, recording, README and this log.

## 21. 2026-12-10 21:24

> Let's make an app icon. Does the assessment say anything about the icon? If not, design one that suits this project.

_Result:_ Confirmed the brief has no icon spec; designed the icon (notice card with an unread dot, brand palette) with a script that writes all Android, iOS and web sizes.
