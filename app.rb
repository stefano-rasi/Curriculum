require 'yaml'

require 'slim'
require 'sinatra'
require 'asciidoctor'

helpers do
    def asciidoc(text)
        Asciidoctor.convert(text, doctype: :inline)
    end

    def curriculum(language, file)
        @curriculum = YAML.load_file(file)
        @labels = YAML.load_file('labels.yml')[language]
        @language = language

        slim :curriculum
    end
end

get '/' do
    curriculum('it', 'curriculum.yml')
end

get '/en' do
    curriculum('en', 'curriculum.en.yml')
end
