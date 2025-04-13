# Homework 2 - Intrusion Detection with Suricata

**Authors**
- Nicolae-Cristian Macovei
- Teodor Andrei Vica
- George Cosma
- Rareș Constantin

---

ALEX IS BACK!
Following the first task, Alex — our modern TikTok brainrot specialist — has returned with new challenges for you. In his mission to escape Instagram’s endless scroll, he has begun implementing a much more powerful algorithm that will revolutionize the world. In building this top-secret algorithm, Alex is looking for help with implementing certain parts he can’t handle right now.

<div align="center">
    <img title="IDS" alt="IDS" src="./src/images/img1.png" width="300" height="450">
</div>

**Alex advises you to complete the assignment on the PCLP2 / IOCLA virtual machine.**
**If you're working on a different system (WSL, native Linux), he advises you to also test your solution on the PCLP2 VM.**

---
## Task 1 - Numbers (15p)

To be able to implement the revolutionary algorithm, Alex needs to get rid of certain numbers that could stand in his way. Therefore, we divide task 1 into two parts/subtasks as follows:

### Subtask 1 - Odd numbers

Posts with odd IDs are considered brainrot, so in this subtask, you need to remove the odd numbers from a list of numbers provided as a parameter. The numbers in the list represent the IDs of certain Instagram posts.

### Subtask 2 - Power-numbers

Once the odd numbers have been removed, Alex asks us to also eliminate the numbers in the list that are powers of 2. As a result, the posts with those IDs will disappear after removing the numbers from the list, making it easier for Alex to implement his algorithm.

<br>
It is important to note that your implementation should not modify the original list, but instead store the numbers that meet the conditions of the two subtasks in a separate list. Additionally, the subtasks are not independent. They serve merely as a formal way to divide task 1 into two parts, but essentially they form a single function. Implementing subtask 1 without subtask 2 will result in receiving only half of the total points for the task.

<br>
The function that Alex needs to implement has the following header:

```c
void remove_numbers(int *a, int n, int *target, int *ptr_len);
```

**The first argument** (`a`) is a list of 32-bit numbers.

**The second argument** (`n`) represents the number of elements in the original list.

**The third argument** (`target`) represents the memory address where the function should write the result after removing the unwanted numbers. Thus, after completing the two subtasks, `target` will contain the new list with only the numbers accepted by Alex.

**The fourth argument** (`ptr_len`) represents the memory address where the function must write the number of elements in the newly created list.

The function must be completed in the `remove_numbers.asm` file.

## Task 2 - Events (30p)

To manage his events without using Instagram, Alex decided to automate the
generation of event dates, but unfortunately he is not the ultimate engineer
yet, so some of the events are invalid. Help him check which events are invalid
and sort them by different attributes.

There are two structures used for this task, which are both packed:

```c
    struct date {
        uint8_t day;
        uint8_t month;
        uint16_t year;
    };

    struct event {
        char name[31];
        uint8_t valid;
        struct date date;
    };
```

### Subtask 1

For this subtask, you have to check if the date of each event is valid, based
on the next rules:

- The year should be between 1990 and 2030
- The month should be between 1 and 12
- The day should be between 1 and the last day of each month (e.g. for January the last day is 31, for February, it is 28)

If a date is valid, set the `valid` flag in the `event` structure to 1 (True), to 0 (False) otherwise.

The function definition is:

```c
void check_events(struct event *events, int len);
```

The arguments are:

- **events:** start address of the events array
- **len:** number of events in the array

### Subtask 2

For this subtask, you have to sort the events resulted after the first subtask
following the next steps while comparing two events:

- if an event is valid, it is **not** considered greater, which means all the valid events should come first
- if two events are valid, they should be sorted by their date, by year, then by month, then by date
- if the dates of two events are equal, they should be sorted like using `strcmp()` function by their name and using its result, so if the result is negative, it means the first name should come first in the sorted array

The sorting should be done **in place**, that means that the array given as input should contain the sorted
events and that is what will be checked.

The function definition is:

```c
void sort_events(struct event *events, int len);
```

The arguments are:

- **events:** start address of the events array
- **len:** number of events in the array

**All the data in the structures will be limited to their data type size and the name of the events is unique!**

#### **Important Notice**

For the second subtask will be used the same array given as input in the first subtask, this means that any wrong modifications of the structures during the first subtask will affect the second task and it will result in a failed test. The second subtask can not be completed without completing the first subtask.

---


## Task 3 - Treyfer (25p)

Tot cutreierând pe la porțile diferitor animale, Suricata noastră a devenit îngrijorată că datele din valiza sa ar putea să fie furate în timp ce doarme.
Din această cauză, ea dorește să cripteze tot ce deține folosind un [block cipher](https://en.wikipedia.org/wiki/Block_cipher),
însă vrea ca acesta să fie cât mai simplu.

<div align="center">
    <img title="IDS" alt="IDS" src="./src/images/suricata_crypto.webp" width="300" height="300">
</div>

După mai multe nopți nedormite de gândire, aceasta se decide asupra cifrului [Treyfer](https://en.wikipedia.org/wiki/Treyfer), care pentru a cripta / decripta un bloc de dimensiune **block_size** de date funcționează conform algoritmului descris în continuare.

Pentru **criptare**, pornim cu textul de `block_size` bytes pe care dorim să-i criptăm și cu o cheie secretă de `block_size` bytes.

Vom pleca cu o variabilă de 1 byte `t`, ce reprezintă starea
criptării.
Inițial, aceasta este egală cu primul byte al textului de criptat.

La fiecare rundă, pentru byte-ul de pe poziția `i` din blocul de criptat:
1. Se adună la `t` byte-ul de pe poziția `i` din **cheia secretă**.
2. Se substituie `t` cu corespondentul acesteia într-un [S-Box](https://en.wikipedia.org/wiki/S-box), definit [în scheletul temei](https://gitlab.cs.pub.ro/iocla/tema2-2024-private/-/blob/master/src/task-3/treyfer.asm#L4). Practic, înlocuim variabila `t` cu `sbox[t]`.
3. Se adună la `t` **următorul** byte din bloc. Dacă vorbim de ultimul byte, atunci următorul byte va fi cel de pe poziția 0.
4. Variabila `t` suferă [o rotație](https://github.com/systems-cs-pub-ro/iocla/tree/master/laborator/content/reprezentare-numere#4-rota%C8%9Bii) la stânga cu 1 bit.
5. Byte-ul de pe poziția `(i + 1) % block_size` din bloc va fi actualizat cu valoarea variabilei `t`.

Pentru **decriptare**, vom parcurge blocul **în sens invers**  la fiecare rundă
și vom efectua următoarele operații:
1. Luăm byte-ul `i` din bloc și adunăm la valoarea sa byte-ul `i` din cheia secretă.
2. Aplicăm același `S-box` pe byte-ul nou format. Notăm acest rezultat cu `top`.
3. Luăm byte-ul următor din bloc (poziția `(i + 1) % block_size`) și îi aplicăm o rotire la dreapta cu 1 bit. Notăm acest rezultat cu `bottom`.
4.  Byte-ul de pe poziția `(i + 1) % block_size` din bloc va fi actualizat cu diferența `bottom - top`.

Pentru o înțelegere mai bună a procesului de criptare / decriptare, Zoly s-a gândit
la următorul exemplu ce ilustrează **o rundă** de criptare pentru blocuri de **2 bytes**
(procedeul este similar pentru dimensiunea reală a blocului din task, **8 bytes**):

**Criptarea** textului "mo" cu cheia "da" folosind **S-Box**-ul din scheletul temei:

**Starea inițială (0)**
```
text:                   m      o
ascii_text:             109    111
cheia:                  d      a
ascii_cheie:            100    97
stare(t) = text[0]:     109
```

**Pasul 1**:
1. Adunăm byte-ul corespunzător al cheii (`'d' = 100`): `t = t + key[0] = 109 + 100 = 209`
2. Facem substituția t = sbox[t], în cazul nostru `t = sbox[209] = 135`
3. Adunăm următorul byte din bloc (`'o'` = 111): `t = 135 + 111 = 246`
4. Aplicăm o rotație la stânga pe `t`: `t = 246 <<< 1 = 237`
5. Actualizăm byte-ul de pe poziția `(i + 1) % block_size = (0 + 1) % 2 = 1` cu valoarea lui `t`, ajungând la următoarea stare:
    ```
    ascii_text: 109 237
    stare (t): 237
    ```

**Pasul 2**:
1. Adunăm byte-ul corespunzător al cheii (`'a' = 97`): `t = t + key[1] = 237 + 97 = 78` (luând în considerare overflow-ul pe 1 byte)
2. Facem substituția `t = sbox[t]`, în cazul nostru `t = sbox[78] = 169`
3. Adunăm următorul byte din bloc (`109`): `t = 169 + 109 = 22` (după overflow)
4. Aplicăm o rotație la stânga pe `t`: `t = 22 <<< 1 = 44`
5. Actualizăm byte-ul de pe poziția `(i + 1) % block_size = (1 + 1) % 2 = 0` cu valoarea lui `t`, ajungând la următoarea stare:
    ```
    ascii_text_criptat: 44 237
    stare (t): 44
    ```

Pentru **decriptare**, vom porni de la starea tocmai criptată și vom folosi aceeași cheie secretă:
```
ascii_text_criptat:             44     237
ascii_cheie:                    100    97
```

**Pasul 1**:
1. Luăm byte-ul de pe ultima poziție (în cazul nostru 1) și adunăm byte-ul corespondent al cheii (`'a' = 97`) => `237 + 97 = 78`
2. Întrucât `sbox[78] = 169`, notăm `top = 169`
3. Rotim byte-ul următor din bloc (în cazul nostru poziția 0, deoarece suntem la ultimul byte și nu mai există un byte următor) la dreapta: `44 >>> 1 = 22`, deci `bottom = 22`
4. Calculăm rezultatul `bottom - top = 22 - 169 = 109` (după underflow) și actualizăm byte-ul de pe poziția `(i + 1) % block_size = (1 + 1) % 2 = 0`, ajungând la starea:
    ```
    ascii: 109 237
    ```

**Pasul 2**:
1. Luăm byte-ul de pe prima poziție și adunăm byte-ul corespondent al cheii (`'d' = 100`) => `109 + 100 = 209`
2. Întrucât `sbox[209] = 135`, notăm `top = 135`
3. Rotim byte-ul următor din bloc (adică byte-ul 1) la dreapta: `237 >>> 1 = 246`, deci `bottom = 246`
4. Calculăm rezultatul `bottom - top = 246 - 135 = 111` și actualizăm byte-ul de pe poziția 0, ajungând la starea inițială:
    ```
    ascii_text_decriptat:  109  111
    text_decriptat:         m    o
    ```

Sarcina voastră este să o ajutați pe Zoly să implementeze metode de criptare și
decriptare pentru acest cifru, în cazul cu `10` runde de criptare și dimensiunea blocului de `8` bytes.
Mai precis, va trebui să implementați funcțiile:

```c
void treyfer_crypt(uint8_t text[8], uint8_t key[8]);
void treyfer_dcrypt(uint8_t text[8], uint8_t key[8]);
```
Aceste funcții vor modifica **in-place** blocul de criptat / decriptat. Astfel,
veți modifica în mod direct memoria din array-ul `text` dat ca parametru cu rezultatul criptării /  decriptării.

---

## Task 4 - Sudoku (20p)

### The Story

After all that hard work, Alex decided to take a break and play his favourite game: Sudoku.
What he would usually do is check out [his favourite sudoku youtuber](https://www.youtube.com/channel/UCC-UOdK8-mIjxBQm_ot1T-Q) and choose a sudoku from there, but today he wanted to take a break from all the technology and go old-school: Pen and Paper.
There is one problem though: he wants to be 100% sure he didn't make any mistakes.
Help him out by making a small checker that tells him which rows, columns, or boxes are wrong (if any).

### The Task

First, let's recap the rules of sudoku:
- In each row, the digits 1-9 must appear exactly once
- In each column, the digits 1-9 must appear exactly once
- In each box, the digits 1-9 must appear exactly once
- Rows are numbered 0 to 8 from top to bottom.
- Columns are numbered 0 to 8 lef to right.
- Boxes are numbered 0 to 8 from the top-left, and continuing left to right, wrapping around when hitting the right edge of the board (see image).

![sudoku](./src/images/sudoku.png)

Your task is to implement three functions in assembly:
- `int check_row(char* sudoku, int row)`
- `int check_column(char* sudoku, int column)`
- `int check_box(char* sudoku, int box)`

The sudoku board is given as an 81-long char array, and the other three arguments represent which row, column, or box to check as an integer between 0 and 8.
The sudoku board may contain numbers which are not the digits 1-9.

The functions all have a return value: an `int`.
What this means in practice is that by the end of the function, a value must be left in the `eax` register.
For the purposes of this homework, the value `1` left in the `eax` register will mean that the checked row/column/box is CORRECT.
If the value left is `2` it means that it is WRONG.
All other values are ignored.

The checker will call these 3 functions and will put your result inside an output file.
The first line in the output/ref file is the `check_row` results with `row` going from 0 to 8 in that order.
The second line are the results of `check_column` and the third of `check_box`.

**Solutions which return hard-coded values that only aim to get partial points and don't try to solve the task at all (such as always returning 1) will not be given any points. You must at the very least TRY to solve this properly.**

> *Hint:* You can solve this using [Simon's](https://www.youtube.com/channel/UCC-UOdK8-mIjxBQm_ot1T-Q) sudoku secret he only tells his favourite people. This will only make solving this marginally easier, so if you don't know it already it might not be worth the effort to try and find out.

---

## Coding Style & README (10p)

To be able to use your solutions in the implementation of the secret algorithm, Alex needs well-structured and readable assembly code that follows a few good practice rules:

- writing readable code
- consistent indentation (the recommendation is to place labels at the beginning of the line and indent instructions with one tab)
- using meaningful names for labels
- including **relevant and necessary** comments in the code
- writing code lines (or README) with a maximum of 80–100 characters

You will also need to include a brief explanation of the solution for each task in a README file.

**The score for coding style and README is not included in the checker and will be awarded during evaluation.**

---

## Checker

To use the checker `local_checker.py`, you need to have Python3 installed.

To view the list of possible script arguments:

```bash
    python3 local_checker.py --help
```

To run all tests:

```bash
    python3 local_checker.py --all
```
To create the archive that you need to upload on Moodle (**does not include the README; you must manually add this file to the final archive**):

```bash
    python3 local_checker.py --zip
```

During a normal run, the checker will not keep your outputs—it will perform a clean.
To keep the outputs, add the `--no_clean` argument when running the checker.

---

**Alex thanks you for your help and looks forward to seeing you for Assignment 3 as well !!!**

<div align="center">
    <img title="IDS" alt="IDS" src="./src/images/happyAlex.png" width="400" height="400">
</div>
