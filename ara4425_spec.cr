require "spec"
require "../src/ara4425"

describe Ara4425 do
  it "identifies itself in three languages" do
    Ara4425.summary("en").should contain("ARA 4425")
    Ara4425.summary("pt").should contain("ARA 4425")
    Ara4425.summary("es").should contain("ARA 4425")
  end

  it "has ideas in EN, PT and ES" do
    Ara4425::IDEAS.size.should eq(4)
    Ara4425::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara4425.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara4425::Task.new("a", true), Ara4425::Task.new("b")]
    Ara4425.tasks_done(tasks).should eq(1)
    guests = [Ara4425::Guest.new("Ana", 1, true), Ara4425::Guest.new("Bob", 2)]
    Ara4425.confirmed_count(guests).should eq(1)
    Ara4425.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara4425.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara4425::Moment.new("20:00", "toast"), Ara4425::Moment.new("19:00", "arrival")]
    Ara4425.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara4425.search_ideas("", "en").size.should eq(4)
    Ara4425.privacy_note("en").should contain("device")
    Ara4425.privacy_note("pt").should contain("aparelho")
    Ara4425.privacy_note("es").should contain("dispositivo")
  end
end
