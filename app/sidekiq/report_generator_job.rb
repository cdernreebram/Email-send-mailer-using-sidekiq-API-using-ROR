class ReportGeneratorJob
  include Sidekiq::Job

  def perform(report_id)
    report = Report.find(report_id)

    generate_report(report)
  end

  private

  def generate_report(report)
    
    puts "Generating report for #{report.title}"
    
    
    puts "Report for #{report.title} generated!"
  end
end
