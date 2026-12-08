# CNPE practice drills
 
Hands-on drills I built while preparing for the **Certified Cloud Native Platform Engineer (CNPE)** exam. One tool per day, each day a self-contained folder with an install script, exam-shaped fixtures, timed questions and my solutions. Runs on a free Kubernetes playground.
 
The method mattered more than the content: timer per question, reset between attempts, diff against a reference, and a running "forget-list" of every mistake, read aloud before each mock. If you are preparing for CNPE, start with the method, then the folders.
 
## What's inside
 
| Folder | Tool | What you practise |
|---|---|---|
| `day1` | Argo Workflows | DAG, steps, exit handler, WorkflowTemplate with CLI parameters |
| `day2` | Tekton | Task, Pipeline entry, `runAfter`, `when`, results, workspaces, `tkn` |
| `day3` | Crossplane | XRD, Composition, XR; FromComposite / ToComposite patches |
| `day4` | Crossplane + CRDs | status write-back; CRD with validation, printer columns, subresources |
| `day5` | Gatekeeper + Kyverno | Constraint from a template's schema; validate, mutate, verifyImages |
| `day6` | Argo Rollouts + OpenTelemetry | blue/green via `workloadRef`, canary steps, Istio routing; `kubectl set env` |
| `day7` | Speed day | Argo CD CLI, LimitRange + ResourceQuota, PVC + Pod, Pod Security labels, OpenCost commands |
| `drill1` | Writing-only | Re-drill of weak shapes with a noun checklist |
| `drill2` | Mixed | The seven shapes that cost the most time in mocks, with everything installed to verify end to end |
 
Each folder has:
 
- `00-install*.sh` — installs the tool and the "already exists in the cluster" fixtures
- `questions.md` — tasks in exam wording, with a reset line, a timer target and a verify command
- `solutions/` — my reference YAML and commands, for `diff` after the timer rings
- `README.md` — the minute-by-minute session plan and the tool's dialect card
 
## How to run a day
 
1. Start a free Kubernetes playground (a [killercoda](https://killercoda.com/playgrounds/scenario/kubernetes) one-node cluster works; 120-minute sessions).
2. In the playground terminal:
 
```bash
git clone https://github.com/99vikram/cnpe_practice.git
cd cnpe_practice/day1 && bash 00-install-argo.sh && source ~/.bashrc
cat README.md
```
 
3. Follow the README table. Rep 1 is copy mode (solution open, type it). Rep 2 and 3 are from the question only, timer on. When the timer rings, stop, `diff` against `solutions/`, and write every difference on paper. That paper is your forget-list.
 
Install scripts use `kubectl apply --server-side` where CRDs are large, and are safe to re-run. On a small node some optional controllers are disabled to fit; see the comments in each script.
 
## The method, in short
 
- **Triage first.** In a mock, spend the first 4 minutes reading every task and marking it easy / medium / hard. Then easy ones first.
- **Hard cap per task.** 8 minutes on the first pass, no exceptions. Save what you have and move on; come back on pass 2.
- **Bullet check.** Before leaving a task, go down its bullet list: every name, namespace, exact string and `true/false` from the task must be in your file.
- **Copy a sibling.** A blank file is where freezes happen. `kubectl get <kind> <existing> -o yaml` and edit, or copy the neighbouring entry in a list.
- **Read the error before touching the file.** `unknown field "spec.X"` names the wrong word; `[]` in an unmarshal error means a missing dash.
- **Forget-list.** Every mistake from every rep, one line each, read aloud before the next session and before each mock.
 
## Sources and scope
 
Questions are my own rewrites, in exam-like wording, of the shapes covered by the KodeKloud CNPE prep course and its mock exams, plus the killercoda CNPE simulator. The YAML in `solutions/` is mine. Nothing here comes from the real exam, and nothing here should be read as a prediction of it; see the Linux Foundation's [CNPE page](https://training.linuxfoundation.org/certification/certified-cloud-native-platform-engineer-cnpe/) and candidate handbook for what the exam actually covers.
 
Tool versions move fast (Crossplane v2, Kyverno CEL policies, Tekton v1). If a script breaks on a newer release, open an issue or a PR with the fix.
 
## Contributing
 
PRs welcome: broken install scripts, wrong YAML, a better reset line, a new day for a tool the exam lists and this repo doesn't cover yet (Flux, Flagger, Linkerd, VPA). Keep the shape: install script, fixtures, timed questions, solutions.
 
## License
 
[MIT](LICENSE). Use it, fork it, teach with it.
 
