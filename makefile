build: test_requirements test

clean:
	-find . -type f -name "*.pyc" -delete
	-find . -type d -name "__pycache__" -delete

test_requirements:
	pip install -e . --group dev

lint:
	pre-commit run ruff-check --all-files
	pre-commit run ruff-format --all-files

pytest:
	pytest . $(pytest_args) --capture=no --last-failed -vv

pytest_codecov:
	pytest \
		--junitxml=test-reports/junit.xml \
		--cov-config=.coveragerc \
		--cov-report=term \
		--cov=. \
		$(ARGUMENTS)

test: lint pytest_codecov

publish:
	pip install --group release
	rm -rf build dist; \
	python -m build; \
	twine upload --username $$DIRECTORY_PYPI_USERNAME --password $$DIRECTORY_PYPI_PASSWORD dist/*

# ruff version is pinned in .pre-commit-config.yaml
autoformat:
	pre-commit run ruff-format --all-files || true

checks: lint

.PHONY: build clean test_requirements lint pytest test publish autoformat checks
