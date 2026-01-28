UCC 131-1 
Gitflows: Github, Gitlab

Lab 3: PR/MR, Code Review, Branch Protection Rules

Professional Bachelor’s Degree in Cloud Computing
Université des montages

By Engineer Willy Damtchou
December 2025
General objective
Mastering professional collaboration via Pull Requests / Merge Requests, code review, protection rules and CI/CD integration.

Educational objectives
At the end of this practical session, the student will be able to:
Create professional PR/MR
Write clear, structured, and complete descriptions
Conduct a constructive and actionable code review
Configure branch protection rules
Integrate CI/CD into PR/MR
Detecting and correcting anti-patterns of collaboration
Understanding the role of PR/MR in quality, safety and traceability

General context of the practical work

You are working in a DevOps team on a project called UCC-WeatherApp.
Your mission: to set up a complete collaboration workflow including PR/MR, code review, CI/CD and protection rules.

Exercise 1: Create a professional PR/MR

1.1 Objective

Create a complete, clear, structured PR/MR that conforms to professional standards.

1.2 Local Actions
Create a feature/wind-module branch.
Add a wind.js file:


export function getWindSpeed () {
 return 42 ;
}
Make a commit.
Push the branch.

1.3 Practical actions on Github: Creating a Pull Request (PR)
Open a PR from feature/wind-module to main.
Write a professional PR containing:
Context
Description
Technical justification
Checklist
Tests
Impacts
Screenshots (if applicable)
Deliverables:
Link to the PR
Description screenshot
1.4 Practical actions on GitLab: Creating a Merge Request (MR)
Open a MR from feature/wind-module to main.
Write a professional MR containing:
Context
Description
Technical justification
Checklist
Tests
Impacts
Screenshots (if applicable)
Deliverables:
Link to the MR
Description screenshot
1.5 Deliverables
Link to the PR
Description screenshot
Link to the MR
Description screenshot

Exercise 2: Professional Code Review

2.1 Objective

Learn how to conduct a constructive, accurate, actionable code review.

2.2 Practical actions on GitHub: GitHub Review
Regarding a colleague's PR:
Add 3 constructive comments
Suggest 1 code
Resolve a conversation
Approve the PR
Deliverables:
Comment capture
Capture of approval
2.3 Practical Actions on GitLab: GitLab Review
On a colleague's MR:
Add 3 constructive comments
Suggest 1 code
Resolve a conversation
Approve the MR
Deliverables:
Comment capture
Capture of approval
2.4 Deliverables
Comment capture
Capture of PR approval
Capture of the MR approval

Exercise 3: Detection and correction of anti-patterns

3.1 Objective

Identify and correct bad practices in PR/MR.

3.2 Situation provided for analysis

A PR contains:
2,500 lines modified
42 files affected
No test
No clear commit message
Description: “Fix stuff”
No checklist
No justification
No documentation
No reviewer assigned
3.3 Work required
Identify at least 8 anti-patterns.
Please provide a revised version of the PR.
Explain the occupational risks of letting this PR pass.
3.4 Deliverables
List of anti-patterns
Corrected version
Professional analysis
Exercise 4: Branch Protection Rules

4.1 Objective

Configure professional protection rules on GitHub and GitLab.

4.2 Practical actions on Github

Configure on main :
Direct pushes are prohibited.
PR required
1 review required
ID required
No merge if the branch is not up to date
No force push
Signing commits (optional)

4.3 Practical actions on GitLab

Configure on main :
Protected branch
MR required
Approvals (1 minimum)
Mandatory pipeline
No merge if red pipeline
No force push

4.4 Deliverables
GitHub configuration capture
Capturing GitLab configuration

Exercise 5: CI/CD Integration around PR/MR

5.1 Objective

Understanding how CI/CD fits into PR/MR.

5.2 Practical actions on Github

Create the file .github/workflows/tests.yml:
name: Tests


on:
 pull_request:


jobs :
 test :
   runs-on: ubuntu-latest
   steps:
     - uses: actions/checkout@v3
     - run: echo "Tests OK"

The PR should display: All checks passed

5.3 Practical actions on GitLab

.gitlab-ci.yml file :


internships:
 - test


test_job:
 internship: test
 script:
   - echo "Tests OK"

The MR should display: Pipeline succeeded

5.4 Deliverables
GitHub pipeline capture
GitLab pipeline capture

Exercise 6: Professional Analysis: The Role of PR/MR in DevOps

6.1 Actions

Understanding the strategic value of PR/MR

6.2 Work demand
Explain in 10–15 lines:
The role of PR/MR in quality
Their role in security
Their role in traceability
Their role in the collaboration
Their role in the CI/CD
Their role in code governance

6.3 Deliverables
Written analysis
