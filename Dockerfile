FROM python:3.11-slim

LABEL org.opencontainers.image.title="AI in Practice Lab (JupyterLab)"
LABEL org.opencontainers.image.description="Ready-to-run JupyterLab container with Python, Scikit-Learn & all 5 Companion Notebooks from Artificial Intelligence (AI) in Practice by Dimitris Karydas (DarkAIs)."
LABEL org.opencontainers.image.source="https://github.com/karidasd/ai-in-practice-book"
LABEL org.opencontainers.image.url="https://karidasd.github.io/ai-in-practice-book/"
LABEL org.opencontainers.image.authors="Dimitris Karydas (DarkAIs)"
LABEL org.opencontainers.image.licenses="MIT"

WORKDIR /workspace

RUN pip install --no-cache-dir \
    jupyterlab \
    numpy \
    pandas \
    scipy \
    matplotlib \
    seaborn \
    scikit-learn

COPY notebooks/ /workspace/notebooks/
COPY README.md /workspace/README.md

EXPOSE 8888

CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--NotebookApp.token="]
