---
layout: default
---

![Me :^)](img/danonaboat.png)

Dan DaCosta
{: style="text-align: center"}
chaosape@chaosape.com
{: style="text-align: center"}

* TOC
{:toc style="text-align: center"}

* * *

# *Summary*
{: style="text-align: center"}

* * *

Applied scientist who uses formal methods to build and verify cloud networking
systems. Named inventor on eight granted US patents. Builds production network
reachability analysis behind public AWS services and formally verifies data-plane
and control-plane networking code with Verus, Lean 4, CBMC, TLA+, and differential
testing.

* * *

# *Professional*
{: style="text-align: center"}

* * *

## Amazon Web Services

| **Title**  | Applied Scientist |
| **Time Frame**  | 2019 --- Present |

*Formal Verification of Networking Systems (2026)*
{: style="text-align: center"}

> Led formal verification across ten AWS networking data-plane and control-plane
systems using CBMC, Verus, Lean 4, differential testing, and coverage-guided
fuzzing. The work uncovered defects in three production systems that prior testing
had missed, including a stack buffer overflow in a packet parser; the defects were
mitigated by the owning teams.

> Developed verified Rust networking components, including a route compiler and a
BGP-4 daemon. Formal specifications exposed latent ordering bugs, while
structure-aware differential testing found 24 remotely reachable bugs in an
open-source BGP library. A verified BGP conformance oracle subsequently found 524
crashing inputs in another implementation.

> Built verified reference models for firewall steering and DHCP using Lean 4 and
Verus. These models found security issues before launch and about 20 protocol
conformance bugs. Also contributed two bug fixes upstream to CBMC and developed
reusable verified libraries and conformance harnesses.

*AI-Generated Code Backed by Formal Specifications (2026)*
{: style="text-align: center"}

> Demonstrated a formal specification-driven AI development methodology in which
humans review the specification while AI generates executable Rust code and
Verus-checked proofs. In a controlled study, this approach handled edge cases and
malformed inputs more reliably than a direct AI-generated port. AI later improved
performance by more than four times while the proof established that behavior was
preserved.

> Applied the methodology across multiple projects and wrote an organization-level
position paper advocating proof-gated AI development.

*Network Reachability Analysis (2019-2025)*
{: style="text-align: center"}

> Extended the SAT-based engine behind
[VPC Reachability Analyzer](https://docs.aws.amazon.com/vpc/latest/reachability/what-is-reachability-analyzer.html),
Network Access Analyzer, and [Amazon Inspector](https://aws.amazon.com/inspector/).
Modeled major VPC networking resources and developed explanations that tell users
why traffic is blocked.

> Designed cross-account reachability analysis, including its query semantics, API,
capacity model, consent model, and an on-demand fixed-point algorithm that limits
data collection to accounts on reachable paths. Verified snapshot-completion logic
with TLA+ and led the architecture decision to isolate orchestration while reusing
the solver unchanged to protect soundness.

> Delivered the engine into AWS Support tooling, diagnosed and mitigated a
production soundness defect, and built differential regression testing against an
independent network simulator. Performance work reduced per-test runtime by 160 ms
and peak memory by 80 MB.

*AWS Cloud WAN Policy and Verification (2021-2025)*
{: style="text-align: center"}

> Designed the compiler front end for the AWS Cloud WAN policy language, including
a JSON Schema and static analyses with more than 20 structured error codes. Built
the runtime that associates attachments with segments and helped settle the
language's semantics; both the compiler and runtime shipped for private beta and
general availability.

> Led the design of a monitor that checks deployed global networks against their
declared policies, drove API agreement across teams, and built policy-to-graph
extraction. Also extended reachability analysis to additional attachment types and
advised development of Cloud WAN support in the Terraform AWS provider.

*Generative AI (2023)*
{: style="text-align: center"}

> Co-built the backend of a conversational network-troubleshooting assistant,
including LLM orchestration, asynchronous messaging, conversation state, customer
data redaction, and pre-launch integration testing.

*Operational Excellence (2019-2026)*
{: style="text-align: center"}

> Improved service reliability through tenant-isolation and authorization canaries,
certificate monitoring, standardized deployment pipelines, automatic rollback, and
on-call triage automation. Defined a defect-triage process that distinguishes
soundness issues from precision issues.

> Led migrations to JDK 17, AWS SDK v2, Amazon Linux 2, Graviton fleets, and newer
Python runtimes.

*Leadership and Mentoring*
{: style="text-align: center"}

> Conducted at least 38 interviews as of 2022. Onboarded and developed four
> scientists, mentored research interns, and served as Amazon research liaison to a
> university PhD fellow.

## Rockwell Collins

| **Title**  | Ph.D. Intern |
| **Time Frame**  | 2013 --- 2019 |

*Secured Mathematically-Assured Composition of Control Modules[SMACCM]
(2015-Present)*
{: style="text-align: center"}

> The SMACCM project developed provably secure tools for building UAV
software. One of the platforms the SMACCM project targeted relied on
the [seL4](https://sel4.systems) microkernel. On this platform, UAV
software with different functional behavior was implemented as
separate seL4 components. This provided each component a formally
proved memory isolation invariant. Building a complete UAV system on
this platform required a specification for how components were
organized and communicated. The Trusted Build tool, something I
helped develop, could translate these specifications to seL4's less
intuitive [CAmkES](http://wiki.sel4.systems/CAmkES) build
specification. Inter-Component communication could, however, allow one
component to cause deadlock in one another. I solved this problem by
modifying the Trusted Build tool to inject "monitors", i.e., seL4
components for communication queue management, between two components
susceptible to such deadlock. Correct behavior of these monitors was
formally proved using
[AutoCorress](http://ssrg.nicta.com.au/projects/TS/autocorres/).

> The SMACCM project has ended and I am now working toward transfering
the formal methods methodologies developed during the SMACCM project
to other domains. Supervisory Control and Data Acquisition[SCADA]
systems is one domain I am currently investigating for such
transfer. This work can positively impact the safety of SCADA systems
used to control critical infrastructure, e.g., electrical power grid
systems, nuclear power station control systems, naval vessel control
systems.

*Air Force Research Lab's (AFRL) Summer of Innovation (2017-2018)*
{: style="text-align: center"}

> Modeled after the "Google Summer of Code" program, the goal was to
bring current formal methods theory and practice to bear on AFRL's
Unmanned Systems Autonomy Services software(UxAS). One critical
component of UxAS provides waypoint sequences to proprietary autopilot
software as the unmanned vehicle proceeds through a mission. I was
responsible for porting this component to the
[seL4](https://sel4.systems) microkernel. Furthermore, I verified a
number of important properties about this component using
[AutoCorress](http://ssrg.nicta.com.au/projects/TS/autocorres/); an
extension to the
[Isabelle Theorem Prover](https://isabelle.in.tum.de/) that permits
formal reasoning about C programs. This work contributed to a
simulation where an unmanned vehicle remained on mission despite
losing significant software functionality due to cyber attack. The
results of our work were
[presented](http://mys5.org/Proceedings/2017/Day_3/2017-S5-Day3_1345_SoI_Task-Service_Planning_Group_Backes.pdf)
at [S5](http://mys5.org).  Our success during the Summer of Innovation
influenced AFRL to fund our project past the original period of
performance.

*Automated System Requirement Verification (2013-2015)*
{: style="text-align: center"}

> Primary developer of [SpeAR](https://github.com/AFifarek/SpeAR), a
tool for system requirement specification and verification. SpeAR
accepts formalized requirements and translated these requirements to a
synchronous dataflow language. Another tool,
[jkind](https://github.com/agacek/jkind), translated this synchronous
dataflow language to specifications suitable for SMT solvers.  Through
this series of translation, some properties of the specified system
requirements could be verified in an automated fashion. SpeAR is
written in [Java](https://www.java.com/) using the
[Eclipse IDE](https://eclipse.org/) with the
[xtext](https://www.itemis.com/en/xtext/download/) plugin.


## Lockheed Martin

| **Title**  | Senior Member of the Engineering Staff |
| **Time Frame**  | 2003 --- 2011 |

*Malware Provenance (2010-2011)*
{: style="text-align: center"}

> Applied statistical modeling techniques to data retrieved via analysis
of binary malware in an attempt to recover authorship information.

*Transparent Protocol Layer Altering Network Device (2005-2010)*
{: style="text-align: center"}

> Worked with team members in the Advanced Technology Laboratory to
design and implement a network device that could alter standard
protocol behaviors to better suit network characteristics. The
modifications to protocol behavior were implemented such that clients
required no modification or non-standard configuration. The system
allowed for easy modification of protocol behavior through
configuration files and served as an experimental platform for new
protocol modifications. The device was tested during a number of live
aerial exercises. Later revisions of this project relied extensively
on the
[Click Modular Router](http://www.read.cs.ucla.edu/click/click).

*Buffer Overflow Mitigation (2003-2004)*
{: style="text-align: center"}

> Developed an experimental technique and framework that allowed buffer
overflows to be detected and mitigated in c code at runtime. The
prototype framework for this technique used the [C Intermediate
Language](http://www.cs.berkeley.edu/~necula/cil/) to transform
programs into ones that would dynamically increase buffer size upon
detection of overruns. Buffer overruns were detected using
[electric fence]([http://en.wikipedia.org/wiki/Electric_Fence).

* * *

# *Education*
{: style="text-align: center"}

* * *

## University of Minnesota (Ph. D.)

| **Degree**  | Computer Science Ph.D. Candidate [Not Completed] |
| **Time Frame**  | 2011 --- 2019 |

## Drexel University (M.S.C.S.)

| **Degree**  | Master of Science in Computer Science |
| **Advisor** | Dr. Spiros Mancoridis |
| **Thesis**  | pcapstich: A Tool to Collect Singleton One-way Delay and Loss Measurements |
| **Time Frame**  | 2002 --- 2011 |

## Drexel University (B.S.C.S.)

| **Degree**  | Bachelor of Science in Computer Science |
| **Time Frame**  | 1998 --- 2002 |

* * *

# *Teaching*
{: style="text-align: center"}

* * *

## University of Minnesota

| **Title**  | Teaching Assistant |
| **Time Frame**  | 2011 --- 2015 |

*Advanced Programming Principles (x3)*
{: style="text-align: center"}

> Students were introduced to techniques for creating correct, robust, modular
> programs including: computing with symbolic data, recursion/induction,
> functional programming, impact of evaluation strategies,
> organizing data/computations around types, search-based programming,
> informal reasoning about programs.

*Program Design and Development (x3)*
{: style="text-align: center"}

> A project based course intended to expose students to:
> principles of programming design/analysis, concepts in software
> development, large development using C/C++, data structures,
> debugging, files, I/O, state machines, testing, and coding standards.

*Programming Languages (x2)*
{: style="text-align: center"}

> This course had two primary goals: (1) to expose students to language
> design principles, concepts, constructs; (2) to make students more familiar
> with language paradigms and their applications.

* * *

# *Patents*
{: style="text-align: center"}

* * *

+ US 12,732,435: *Network Configuration Analysis and Verification* (2026).
  First-named inventor.
+ US 12,348,571: *Network Configuration Analysis and Management* (2025).
+ US 12,335,149: *Least Privilege Network Access Controls Advisor* (2025).
+ US 12,021,902: *Network Configuration Analysis and Management* (2024).
+ US 11,936,558: *Dynamic Evaluation and Implementation of Network Mutations*
  (2024).
+ US 11,743,122: *Network Change Verification Based on Observed Network Flows*
  (2023).
+ US 11,245,614: *Managing Network Configuration Through Network Path Analysis*
  (2022).
+ US 11,206,175: *Path Analysis Service for Identifying Network Configuration
  Settings that Block Paths in Virtual Private Clouds* (2021).

* * *

# *Publications*
{: style="text-align: center"}

* * *

+ Sam Bayless, John Backes, Dan DaCosta, Benjamin F. Jones, Nate Launchbury, Patrick Trentin, Kelsey Jewell, Sagar Joshi, Michael Q. Zeng, Nandita Mathews. [Debugging network reachability with blocked paths](https://www.amazon.science/publications/debugging-network-reachability-with-blocked-paths). CAV 2021.

+ Darren Cofer, John Backes, Andrew Gacek, Dan DaCosta, et al.
*Secure Mathematically-Assured Composition of Control Models*.
Rockwell Collins technical report, 2017.


+ Dan DaCosta. [Towards Reasoning About Properties of Imperative
Programs using Linear Logic](pubs/1503.00826v1.pdf).
Report submitted in partial fulfillment of my written preliminaries.

+ Dan DaCosta. [pcapstitch: A tool to collect singleton one-way delay and loss measurements](pubs/pcapstitch.pdf).
Master thesis submitted in partial fulfillment of my Ms. of Computer
Science from Drexel University.

+ Dan DaCosta, Christopher Dahn, Spiros Mancoridis and Vassilis Prevalakis.
[Characterizing the Security Vulnerability Likelihood of Software Functions](pubs/ICSM03.pdf).
In the IEEE Proceedings of the 2003 International Conference on
Software Maintenance (ICSM'03), Amsterdam, The Netherlands,
September, 2003.

* * *

# *Technical Articles*
{: style="text-align: center"}

* * *

+ Dan DaCosta. [Using mathematics to validate network configurations](https://www.amazon.science/blog/using-mathematics-to-validate-network-configurations).
Amazon Science, November 11, 2026.

* * *

# *Presentations*
{: style="text-align: center"}

* * *

+ Dan DaCosta. *Formally Verifying Security and Compliance Mandates using AWS
Network Access Analyzer*. High Confidence Software and Systems Conference
Series, May 8-10, 2023. 

+ Dan DaCosta and Gopalan Nadathur. *Towards Reasoning about
Properties of Imperative Programs using Linear Logic*. Midwest
Verification Days 2014, Columbia, MO, October 3-4, 2014.

+ Jesse Brown and Daniel DaCosta. *Synthesizing Adaptive Protocols by
Selective Enumeration (SYNAPSE)*. Symposium on Click Modular Router,
Belgium, November 23-24, 2009.

+ Dan DaCosta and Todd Hughes. *Adaptive Code Injection Attack
Mitigation*. Sante Fe Institute Business Network Topical Meeting -
Adaptive and Resilient Computing Security (ARCS), November 3rd and
4th 2004, Sante Fe, New Mexico.


* * *

# *Technical Skills*
{: style="text-align: center"}

* * *

| **Formal Methods** | Verus, Lean 4, CBMC, TLA+/PlusCal, SAT/SMT, differential and coverage-guided fuzzing, Loom, Isabelle, AutoCorres, Abella, jkind, Coq |
| **Programming Languages** | Rust, Java, Scala, Python, C, OCaml, Prolog, C++ |
| **Networking** | BGP, DHCP, VPC networking, load balancing, WAN policy |
| **AWS** | Lambda, DynamoDB, SQS, ECS/Fargate, CloudFormation/CDK |
| **Development Tools** | Emacs, GDB, Valgrind, Eclipse, Vim, Xtext, SQLite |
