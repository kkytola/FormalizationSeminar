import SeminarSite.Talk

/-!
# The talk database

One array, `seminarTalks`, containing every talk the seminar has ever had and every talk it has scheduled.
Order does not matter here -- the pages classify to upcoming and past talks and sort them by the date.
Keeping entries in roughly reverse chronological order is the simplest for editing.

## Adding a talk

Only `speaker` and `date` are needed:

```
{ speaker := "David Hilbert"
  date := Date.fromYearMonthDay 1900 8 8 },
```

Fill in `title`, `affiliation` and `abstract` when you get them. `Date.fromYearMonth 2026 11` records a talk that
is known to be in November but has no fixed day yet; it stays under "Upcoming" until the end of
that month.
-/

namespace SeminarSite

open SeminarSite (Date)

/--
Every talk in the seminar, past and future, in one array.
-/
def seminarTalks : Array SeminarTalk := #[

  { speaker := { desc := "Aarne Ranta" }
    affiliation := "University of Gothenburg"
    date := Date.fromYearMonthDay 2027 03 12
    title := "Informalization for Autoformalization",
    --abstract := r#"…"#
    },

  { speaker := { desc := "Alesya Raevskaya" }
    affiliation := "Aalto University"
    date := Date.fromYearMonthDay 2026 12 04
    title := "From paper to Lean: formalisation of a graph-theoretic proof",
    abstract := r#"I will talk about my process of formalising a graph-theoretic result from our paper on Distributed Algorithms It does not matter how you define locally checkable labelings presented at DISC2026. I will introduce the main idea of the paper and the role of graph gadgets and colouring in the proof. I will describe how I have approached the proof, and what I have learned from the process. I will also discuss how a Lean blueprint can help connect the written proof with the formalisation and support mathematical understanding."#
    },

  { speaker := { desc := "Jan von Plato" }
    date := Date.fromYearMonthDay 2026 11 27
    title := "The challenges of AI in academic research: a case study in understanding Gödel's enigmatic shorthand notes",
    abstract := r#"Famous logician Kurt Gödel wrote tens of thousands of pages of research results in a forgotten shorthand. Its successful transcription in human hands has led to the problem of understanding what is accomplished in it. Very recent work with AI assistants has brought a complete revolution here. These experiences are described, together with more general concerns about the effect of use of AI assistants in research, developments that will inevitably lead to a radical reassessment of the nature and worth of academic research."#
    },

  { speaker := { desc := "Kalle Kytölä" }
    date := Date.fromYearMonthDay 2026 11 20
    title := "Inspecting a few formalized mathematical results together",
    abstract := r#"Many recent mathematical results, especially AI-authored, have been accompanied by "Lean formalizations". How should one begin to examine them? The comparator setup cleanly separates statements (ideally concise and self-contained) from their proofs (sometimes millions of lines long). In this session, we look into a few real statements and ask: how can one gain trust in the faithfulness of formalizations?"# },

  { speaker := { desc := "—" }
    date := Date.fromYearMonthDay 2026 11 13
    title := "— NO SEMINAR —" },

  { speaker := { desc := "—" }
    date := Date.fromYearMonthDay 2026 11 06
    title := "— NO SEMINAR —" },

  { speaker := { desc := "Lauri Oksanen" }
    affiliation := "University of Helsinki"
    date := Date.fromYearMonthDay 2026 10 30
    title := "Autoformalizing regularization theory"
    abstract := r#"A machine-checked proof certifies a formal statement, and the human task is to confirm that each formal statement says what was intended. This is a substantial amount of work in the case of linear regularization theory that we autoformalized recently. I will describe the organization of our library and some tools that make this task manageable."#
    },

  { speaker := { desc := "—" }
    date := Date.fromYearMonthDay 2026 10 23
    title := "— NO SEMINAR —" },

  { speaker := { desc := "Kristian Latvanen" }
    affiliation := "Aalto University"
    date := Date.fromYearMonthDay 2026 10 16
    title := "Formalizing percolation"
    abstract := r#"I will describe our current project on formalizing percolation theory, more specifically, sharpness of percolation phase transition. Due to advances in AI, the emphasis of the project has shifted somewhat, most recently due to a full LLM-generated formalization of the original goal by Anthropic. Especially, I will describe what has been learned in writing a Mathlib-quality version of the result and the usefulness of LLMs in it."#
    },

  { speaker := "Thanh-Long Tran"
    affiliation := "University of Helsinki"
    date := Date.fromYearMonthDay 2026 10 9
    title := "Lean-augmented LLM infrastructure for research"
    abstract := r#"I will describe a multi-agent infrastructure I engineered for mathematical research, combining human-directed autonomous derivation with Lean-based verification and adversarial numerical tests. I will discuss how I directed this system to derive essentially the entirety of the mathematical results in one of my current research projects, while validating the derivation myself."#
    },

  { speaker := "Niklas Halonen"
    affiliation := "University of Helsinki"
    date := Date.fromYearMonthDay 2026 10 2
    title := "Automated Grading in Lean Using Comparator"
    abstract := r#"In my talk, I give an introduction to Comparator and briefly explain the principles and challenges behind it. I will also demonstrate my tool for automated grading of Lean exercises called "comparator-autograder"."#
  },

  { speaker := { desc := "Janne Junnila", link := some "https://junnila.me/"}
    affiliation := "University of Jyväskylä"
    date := Date.fromYearMonthDay 2026 9 25
    title := "In search for practical autoformalization workflows for working mathematicians",
    abstract := "I will present a personal account of my own autoformalization experiments in complex analysis and related areas. This will include a demo of Handwave, which is a tool intended to help in planning, building, organizing and presenting autoformalized Lean projects."
    },

  { speaker := "Talal Alrawajfeh"
    affiliation := "University of Helsinki"
    date := Date.fromYearMonthDay 2026 9 11
    title := none },
]

end SeminarSite
