import os

import clips
import yaml
from nicegui import ui, app


FILE_DIR = os.path.dirname(os.path.abspath(__file__))

with open(os.path.join(FILE_DIR, "res.yaml"), encoding="utf-8") as resource_file:
    RESOURCES = yaml.safe_load(resource_file)


@ui.page("/")
def home():
    environment = clips.Environment()
    environment.load(os.path.join(FILE_DIR, "rules.clp"))
    environment.reset()
    asked_questions = set()

    dark = ui.dark_mode()
    dark.enable()

    with ui.column().classes("w-full max-w-2xl mx-auto p-6"):
        ui.label("Gift Recommendation").classes("text-h4")
        progress = ui.label()
        comments_panel = ui.column().classes("w-full")
        question_card = ui.card().classes("w-full")

    def show_comments():
        names = [
            str(fact["name"])
            for fact in environment.facts()
            if fact.template.name == "comment"
        ]
        comments_panel.clear()
        if names:
            with comments_panel:
                for name in names:
                    ui.label(RESOURCES["comments"][name]).classes("text-body1")

    def show_results():
        question_card.clear()
        with question_card:
            ui.label("Your recommendation").classes("text-h6")
            for template_name, heading, messages in (
                ("result", "Recommendation", RESOURCES["results"]),
            ):
                names = [
                    str(fact["name"])
                    for fact in environment.facts()
                    if fact.template.name == template_name
                ]
                if names:
                    ui.label(heading).classes("text-subtitle1")
                    for name in names:
                        ui.label(messages[name]).classes("text-body1")
            ui.button("Start over", on_click=lambda: ui.navigate.to("/"))

    def show_next_question():
        environment.run()
        show_comments()
        question_fact = next(
            (
                fact
                for fact in environment.facts()
                if fact.template.name == "question"
                and str(fact["name"]) not in asked_questions
            ),
            None,
        )
        if question_fact is None:
            progress.set_text("")
            show_results()
            return

        question_name = str(question_fact["name"])
        question = RESOURCES["questions"][question_name]
        answer_keys = [str(answer) for answer in question_fact["answers"]]
        answer_labels = {
            answer: question["answers"][answer]
            for answer in answer_keys
        }

        progress.set_text(f"Question {len(asked_questions) + 1}")
        question_card.clear()
        with question_card:
            ui.label(question["title"]).classes("text-h6")
            radio = ui.radio(answer_labels, value=None).props("inline=false")

            def submit():
                if radio.value is None:
                    ui.notify("Please select an answer.", type="warning")
                    return

                asked_questions.add(question_name)
                environment.assert_string(
                    f"(response (name {question_name}) (answer {radio.value}))"
                )
                show_next_question()

            ui.button("Continue", on_click=submit)

    show_next_question()


if __name__ == "__main__":
    ui.run(
        title="Gift Recommendation",
        native=True,
        #window_size=(1024, 768),
        reload=False,
    )
