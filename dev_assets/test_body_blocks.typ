#import "/src/lib.typ": backmatter, frontmatter, mainmatter

#show: frontmatter.with(
  subject: "Body Blocks",
  memo-for: "TEST/CC",
  memo-from: "TEST/DO",
  date: datetime(year: 2026, month: 3, day: 11),
)

#mainmatter[
  Alpha paragraph.

  $ x = 1 $

  ```
  topcode
  ```

  Bravo paragraph.

  - Charlie item.

    $ y = 2 $

    ```
    nestedcode
    ```

    Delta continuation.

  - Echo item.

  Foxtrot paragraph leads into
  $ z = 3 $
  and runs on.

  Golf paragraph.
]

#backmatter(signature-block: ("FIRST M. LAST, Maj, USAF", "Duty Title"))
