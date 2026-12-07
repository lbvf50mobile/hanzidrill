#!/usr/bin/env ruby

# Check and Generate. Why? Because I just want to sleep.
# But! Ahrrrrr need to continue.

raise "Need file name" if ARGV.empty?
words = ARGV[0]
raise "Need file to be" if ! File.exist?(words)
data = File.readlines(words).map{|line|
  hnz,pin,eng = line.split(" ")
  # In a md-files PinYin first to make it easy to autoextend.
  [hnz,pin,eng,hnz+pin+".mp3",hnz+pin+".gif", pin+hnz+".md"]}

prefix = ENV.fetch('hanziprefix')
puts "https://www.strokeorder.com/"
puts "https://ttsfree.online/"
# puts prefix
def all_these_md_generate_mess(hnz,pin,eng,path_md)
  if File.exist?(path_md)
    return "OK"
  else
    gen_md_file(hnz,pin,eng,path_md)
    return "Generated"
  end
end

def gen_md_file(hnz,pin,eng,path_md)
  file_content = [
    "---",
    "layout: swrds",
    "hnz: #{hnz}",
    "pin: #{pin}",
    "eng: \"#{eng}\"",
    "---",
  ]
  File.write(path_md, file_content.join("\n"));
end

# Printus resultus aqius.
urls = []
data.each do |hnz,pin,eng, snd, gif, md|
  path_snd = File.join(prefix,"docs", "data", snd)
  path_gif = File.join(prefix, "docs", "data", gif)
  path_md  = File.join(prefix,"docs","_shortwords", md)
  es = File.exist?(path_snd) ? "OK" : "NO"
  eg = File.exist?(path_gif) ? "OK" : "NO" 
  em = all_these_md_generate_mess(hnz,pin,eng,path_md) 
  # Filter already added strings.
  next if [es,eg,em].all?{|x| x == "OK"}
  url = "https://www.strokeorder.com/chinese/#{hnz}"
  urls.push(url)
  puts "#{hnz} = #{eng}:\t#{snd}:#{es}\t#{gif}:#{eg}\t#{path_md}:#{em}"
end
if ! urls.empty?
  puts "Urls:"
  urls.each{|x| puts x}
end
