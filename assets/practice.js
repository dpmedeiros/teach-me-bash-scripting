"use strict";

function checkPrediction(event) {
  event.preventDefault();
  const form = event.currentTarget;
  const input = form.elements.namedItem("answer");
  const status = form.querySelector('[role="status"]');
  const answer = input.value.trim();

  if (!answer) {
    status.textContent = "Enter a prediction, then check it.";
    status.dataset.result = "empty";
    input.focus();
    return;
  }

  if (answer === form.dataset.answer) {
    status.textContent = "Correct. Open the explanation to check your reasoning.";
    status.dataset.result = "correct";
    return;
  }

  status.textContent = "Try again. Trace the example or open the explanation below.";
  status.dataset.result = "retry";
}

function enablePrediction(form) {
  form.addEventListener("submit", checkPrediction);
  form.hidden = false;
}

document.querySelectorAll("form[data-answer]").forEach(enablePrediction);
