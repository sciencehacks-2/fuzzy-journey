from flask import Flask, render_template, request

app = Flask(__name__)

text_to_display = ""

@app.route('/', methods=['GET', 'POST'])
def index():
    global text_to_display
    if request.method == 'POST':
        text_to_display = request.form['text']
    return render_template('index.html', text=text_to_display)

@app.route('/get_text')
def get_text():
    return text_to_display

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
