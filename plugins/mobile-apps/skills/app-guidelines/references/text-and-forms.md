# Text and forms

Contents: Text that does not fit, The main action, What scrolls and what stays,
Typing, Errors in a form, Nothing typed is lost.

## Text that does not fit

Three dots are the last answer, not the default. First ask who wrote the text.

**Text the app controls** (titles, buttons, tabs, labels, hints, errors,
notifications) is never cut. If it does not fit, the words or the layout are
wrong. Fix it in this order:

1. Shorten the words.
2. Give it room: move what sits beside it, stack the row, drop the icon or the
   second label.
3. Let it wrap, if it is a sentence. A short title or a button broken in two
   lines at the normal text size looks as broken as a cut one; go back to 1.

Never shrink the font, scroll the text sideways or block text scaling to make
it fit. At large text sizes wrapping is right for everything.

**Text people or servers supply** (names, file names, addresses) can be any
length:

- Wrap it when it is the content, such as an item's own title.
- Cut it only when what remains still tells items apart. If several start the
  same, cut the middle: `invoice-2026…-final.pdf`.
- The full text is one tap away, on the detail or by expanding. Touch has no
  hover, so a tooltip does not count. Copying gives the full value.
- Never cut amounts, dates, codes, or text with a link inside.

Leave room for other languages: a label of up to 10 characters can double or
triple when translated.

**Check:** search for what cuts or shrinks text (listed in the platform file)
and ask of each whether the app wrote that text. Then look at the longest value
on the smallest screen.

## The main action

- The button that continues (Next, Save, Pay, Send) is visible and tappable
  **while the keyboard is open**. Nobody should close the keyboard to go on.
- It sits right above the keyboard, or at the top where the platform does
  that. It moves with the keyboard, without a jump or a gap.
- It never covers or touches the field in use, its label, its error or its
  hint. Leave the form's normal gap between them.
- The keyboard's own key helps too: Next goes to the next field, and Done or
  Send on the last one does the same as the button. It does not replace the
  button: many people never notice it, and number pads often lack it.
- The button is not greyed out in silence. Tapping it early shows what is
  missing and goes there. Disable it only while sending, and show that.
- After an error the button is still there and works again.

**Check:** capture with the keyboard open on every field, on the smallest
phone. A sheet or modal with a field needs its own check, since it often
ignores the fix made for pages.

## What scrolls and what stays

A form screen has three parts, and only the middle one scrolls:

1. **Top bar**, fixed: back or close, and the title. It is a sibling of the
   scrolling part, never its first child.
2. **Fields**, scrolling between the other two.
3. **Main action**, fixed above the keyboard.

- Back and the title stay whole with the keyboard open, on every field. A
  large title may collapse into the bar. It is never cut in half and never
  gone.
- Nothing scrolls into view under the clock. The bar has a ground of its own
  that reaches the top edge of the screen.
- Scroll by the least that shows the field with its label and hint. A line of
  text is not left sliced under the bar when the scroll comes to rest by
  itself.
- If the three parts do not fit at the largest text size, shorten the top bar
  to back and a small title before anything else. Text around the field gives
  way next. The action stays.

**Check:** in every keyboard capture, read the top 100 points: back is there
and can be tapped, the title is whole, the clock is readable and nothing is
drawn behind it.

## Typing

- Every field has a label that stays after typing starts. A placeholder is not
  a label.
- The field in use is marked by more than the cursor: a thicker or coloured
  border.
- Each field asks for the right keyboard (email, number, decimal, phone),
  autofill type and capitalisation. No autocorrect on emails, codes or names.
- Accept what people type or paste: spaces in a card number, a prefix on a
  phone, either decimal separator. Clean it, do not reject it.
- Format rules are shown before typing, not only after a mistake.
- Passwords can be shown.

## Errors in a form

- Check a field when the person leaves it, never on each key. Clear the error
  as soon as it is fixed.
- The message sits by its field, says how to fix it and is not only red.
- On submit with errors, scroll and move focus to the first one.
- A failure from the network or the server is not shown as a mistake in a
  field.

## Nothing typed is lost

- A failed send, a rotation, a fold, a call, or a trip to another app keeps
  everything typed.
- Leaving with unsaved changes asks first or keeps a draft. That covers back,
  a swipe down on a sheet and a tap outside it.
- Going back a step keeps the answers of both steps.
- A double tap does not send twice.

Sources:
[Primer on truncation](https://primer.style/accessibility/patterns/truncation/),
[Carbon on overflow](https://carbondesignsystem.com/patterns/overflow-content/),
[W3C on text size in translation](https://www.w3.org/International/articles/article-text-size),
[Apple on virtual keyboards](https://developer.apple.com/design/human-interface-guidelines/virtual-keyboards),
[Roselli on disabled controls](https://adrianroselli.com/2024/02/dont-disable-form-controls.html).
