1.  Why does a password policy only work for domain accounts when it's linked at the domain level?

Because the order in which GPO is applied, if it were done at any other level, it would not apply uniformly for every user on the domain.

2.  You need a setting for every student wherever they sign in, and another for every lab PC no matter who uses it. Where do you link each GPO, and which half of the GPO do you use?

I would link the students GPO to the students OU which would cover every student that gets created. This falls under user configuration. I would link the lab pc GPO to the lab pc OU which would cover every computer in the lab. This falls under computer configuration.

3.  A user says a GPO isn't applying. Walk through how you'd troubleshoot it.

I would run gpupdate /force then using admin credentials, I would open an elevated command prompt and use gpresult to generate a report to see what isn't applying. Afterwards, I would find the GPO in GPMC and make sure it is linked correctly. 

4.  What does LSDOU mean, and what does Enforced change?

LSDOU is the order in which GPO is applied, it stands for Local, System, Domain, OU