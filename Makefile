.PHONY: setup test evaluate clean

setup:
	python -m pip install --upgrade pip
	pip install -r requirements.txt

test:
	pytest -q

evaluate:
	python src/evaluate.py

clean:
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
