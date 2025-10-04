Cloud Migration Principles
==========================

* SaaS > PaaS > IaaS > Everything else

If we can get a SaaS solution for something that is likely the best approach, assuming we can get a suitable SLA and have data exit options. Anything else will be more cost/effort/trouble.

Platform as a service is a decent second best, for example SQL Server as a service is better than building our own VMs and installing SQL Server

Infrastructure as a service as a last resort,sometimes you need a server

We are not doing any more on premise or private cloud hosting.

* Making it S(omeone) E(lses) P(problem) is a good thing, fix with contractual SLAs

* K(eep) I(t) S(imple) S(tupid) - Do the simplest possible thing that can work. Iterate if you need to add features.

* (C)heapest (A)vailable (D)default - Choose the cheapest solution that can work. Only pick more expensive solitions where absolutly necessary. Should have an ADR.

* IAC – Infrastructure as code for everything – No creating things with consoles, unless it's discussed and agreed best approach

* Azure Console should be disabled for creating resources

* Docs with code in git.
- Other docs also in git in documentaton repo ( this one ).
- Plain text and Markdown are the only acceptable formats
- Files will have .txt or .md suffix

* You are spending $$$ writing code, be watchful of this

* AI is a good idea, but it’s not magic.

* ‘That’s what we’ve always done’ is not a reasont to do it again - Challenge the current way of doing things, it's often wrong.

* Secrets are to be kept in Azure KeyVault, example terraform is in this repo

* Applications should have their own repos, pipelines and resource groups


