import os

import clips
import yaml
from nicegui import ui, app


FILE_DIR = os.path.dirname(os.path.abspath(__file__))

with open(os.path.join(FILE_DIR, "res.yaml"), encoding="utf-8") as resource_file:
    RESOURCES = yaml.safe_load(resource_file)

TEXTS = RESOURCES["gui"]


@ui.page("/")
def home():
    environment = clips.Environment()
    environment.load(os.path.join(FILE_DIR, "rules.clp"))
    environment.reset()
    app.on_shutdown(environment.clear)

    dark = ui.dark_mode()
    dark.enable()

    with ui.column().classes("w-full max-w-2xl mx-auto p-6"):
        ui.label(TEXTS["app-title"]).classes("text-h4")
        progress = ui.label()
        comments_panel = ui.column().classes("w-full")
        question_card = ui.card().classes("w-full")

    def template_facts(template_name):
        return [
            fact for fact in environment.facts()
            if fact.template.name == template_name
        ]

    def restart():
        environment.reset()
        show_next_question()

    def show_comments():
        comments_panel.clear()
        with comments_panel:
            for fact in template_facts("comment"):
                ui.label(RESOURCES["comments"][str(fact["name"])]).classes("text-body1")

    def show_results():
        question_card.clear()
        with question_card:
            ui.label(TEXTS["results-heading"]).classes("text-h6")
            for fact in template_facts("result"):
                ui.label(RESOURCES["results"][str(fact["name"])]).classes("text-body1")
            ui.button(TEXTS["restart-button"], on_click=restart)

    def show_next_question():
        environment.run()
        show_comments()
        question_fact = next(iter(template_facts("question")), None)
        if question_fact is None:
            progress.set_text("")
            show_results()
            return

        question_name = str(question_fact["name"])
        question = RESOURCES["questions"][question_name]
        answer_labels = {
            str(answer): question["answers"][str(answer)]
            for answer in question_fact["answers"]
        }

        progress.set_text(
            TEXTS["question-progress"].format(number=len(template_facts("response")) + 1)
        )
        question_card.clear()
        with question_card:
            ui.label(question["title"]).classes("text-h6")
            radio = ui.radio(answer_labels, value=None)

            def submit():
                if radio.value is None:
                    ui.notify(TEXTS["select-answer-warning"], type="warning")
                    return
                environment.assert_string(
                    f"(response (name {question_name}) (answer {radio.value}))"
                )
                show_next_question()

            ui.button(TEXTS["continue-button"], on_click=submit)

    show_next_question()

if __name__ == "__main__":
    ui.run(
        title=TEXTS["app-title"], 
        native=True, 
        reload=False,
    )