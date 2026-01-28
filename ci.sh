# ------------------------------------------------------------
# STEP 1 — Add Java source files
# ------------------------------------------------------------
mkdir -p src-java tests-java

cat > src-java/App.java << 'EOF'
public class App {
    public static int add(int a, int b) {
        return a + b;
    }

    public static void main(String[] args) {
        System.out.println("App started");
    }
}
EOF

cat > tests-java/AppTest.java << 'EOF'
public class AppTest {
    public static void main(String[] args) {
        if (App.add(2, 3) != 5) {
            System.out.println("❌ Test failed");
            System.exit(1);
        }
        System.out.println("✅ Test passed");
    }
}
EOF

git add src-java tests-java
git commit -m "Add Java code and basic test"

# ------------------------------------------------------------
# STEP 2 — Add GitHub Actions CI workflow (Java + JS)
# ------------------------------------------------------------
mkdir -p .github/workflows

cat > .github/workflows/tests.yml << 'EOF'
name: Full Tests

on:
  pull_request:
  push:
    branches: [ main, feature/* ]

jobs:
  test-js:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: JS Test
        run: echo "JS Tests OK"

  test-java:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Install Java
        uses: actions/setup-java@v4
        with:
          distribution: temurin
          java-version: 17
      - name: Compile Java
        run: javac src-java/App.java tests-java/AppTest.java
      - name: Run Java tests
        run: java -cp src-java:tests-java AppTest
EOF

git add .github/workflows/tests.yml
git commit -m "Add GitHub Actions workflow for Java + JS"

# ------------------------------------------------------------
# STEP 3 — Add GitLab CI pipeline (Java + JS)
# ------------------------------------------------------------
cat > .gitlab-ci.yml << 'EOF'
stages:
  - test

js_test:
  stage: test
  image: node:20
  script:
    - echo "JS Tests OK"

java_test:
  stage: test
  image: eclipse-temurin:17
  script:
    - javac src-java/App.java tests-java/AppTest.java
    - java -cp src-java:tests-java AppTest
EOF

git add .gitlab-ci.yml
git commit -m "Add GitLab CI pipeline for Java + JS"

# ------------------------------------------------------------
# STEP 9 — Final instructions
# ------------------------------------------------------------
echo
echo "====================================================="
echo "TP3 setup completed successfully."
echo
echo "Next manual steps:"
echo "  1. git remote add origin <URL>"
echo "  2. git push -u origin main"
echo "  3. git push -u origin $FEATURE_BRANCH"
echo "  4. Create PR/MR on GitHub or GitLab"
echo "====================================================="

