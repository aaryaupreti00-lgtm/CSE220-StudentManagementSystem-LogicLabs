<mxfile host="app.diagrams.net">
  <diagram name="Page-1" id="X3SpbB9Fb6QTIii9d56y">
    <mxGraphModel dx="1793" dy="1620" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="850" pageHeight="1100" math="0" shadow="0">
      <root>
        <mxCell id="0" />
        <mxCell id="1" parent="0" />
        <UserObject label="" mermaidData="{&#xa;  &quot;data&quot;: &quot;classDiagram\n    class User {\n        +String userId\n        +String name\n        +String email\n        +String passwordHash\n        +String role\n        +login() Boolean\n        +logout() void\n    }\n\n    class Admin {\n        +String adminId\n        +String department\n        +manageUsers() void\n        +createCourse() void\n        +assignFaculty() void\n        +publishGrades() void\n    }\n\n    class Student {\n        +String studentId\n        +String department\n        +Int semester\n        +enrollCourse() Boolean\n        +dropCourse() Boolean\n        +viewAttendance() Float\n        +viewGrades() List\n    }\n\n    class Faculty {\n        +String facultyId\n        +String designation\n        +markAttendance() void\n        +enterMarks() void\n    }\n\n    class Course {\n        +String courseCode\n        +String title\n        +Int credits\n        +Int capacity\n        +checkAvailability() Boolean\n    }\n\n    class Enrollment {\n        +String enrollmentId\n        +Date enrolledDate\n        +String status\n        +confirmEnrollment() void\n        +cancelEnrollment() void\n    }\n\n    class Attendance {\n        +String attendanceId\n        +Date date\n        +String status\n        +String remarks\n        +updateStatus() void\n    }\n\n    class Grade {\n        +String gradeId\n        +Float marks\n        +String letterGrade\n        +Boolean isPublished\n        +calculateGPA() Float\n        +publishGrade() void\n    }\n\n    class Notification {\n        +String notificationId\n        +String title\n        +String message\n        +Date sentDate\n        +sendNotice() Boolean\n    }\n\n    User &lt;|-- Admin\n    User &lt;|-- Student\n    User &lt;|-- Faculty\n    Student \&quot;1\&quot; --&gt; \&quot;*\&quot; Enrollment : registers\n    Course \&quot;1\&quot; --&gt; \&quot;*\&quot; Enrollment : has\n    Faculty \&quot;1..*\&quot; --&gt; \&quot;*\&quot; Course : teaches\n    Student \&quot;1\&quot; --&gt; \&quot;*\&quot; Attendance : records\n    Course \&quot;1\&quot; --&gt; \&quot;*\&quot; Attendance : tracks\n    Student \&quot;1\&quot; --&gt; \&quot;*\&quot; Grade : earns\n    Course \&quot;1\&quot; --&gt; \&quot;*\&quot; Grade : evaluates\n    Admin \&quot;1\&quot; --&gt; \&quot;*\&quot; Notification : publishes\n    Student \&quot;1\&quot; --&gt; \&quot;*\&quot; Notification : receives&quot;,&#xa;  &quot;config&quot;: null,&#xa;  &quot;version&quot;: &quot;12&quot;&#xa;}" id="hssAlY7Db6BhkpL19fru-1">
          <mxCell connectable="0" parent="1" style="group;transparentBounds=1;editIcon=1;lockedGroup=0;groupPadding=10;" vertex="1">
            <mxGeometry as="geometry" />
          </mxCell>
        </UserObject>
        <UserObject label="&lt;b&gt;User&lt;/b&gt;" mermaidId="n:User" mermaidBaseStyle="swimlane;html=1;fontStyle=1;fontSize=16;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#FDF4FF;whiteSpace=wrap;fillColor=#FDF4FF;strokeColor=#E879F9;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;" mermaidBaseValue="&lt;b&gt;User&lt;/b&gt;" id="hssAlY7Db6BhkpL19fru-2">
          <mxCell parent="hssAlY7Db6BhkpL19fru-1" style="swimlane;html=1;fontStyle=1;fontSize=14;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#FDF4FF;whiteSpace=wrap;fillColor=#FDF4FF;strokeColor=#E879F9;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" vertex="1">
            <mxGeometry height="240" width="196" x="366" y="30" as="geometry" />
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-3" parent="hssAlY7Db6BhkpL19fru-2" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String userId" vertex="1">
          <mxGeometry height="21" width="196" y="57" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-4" parent="hssAlY7Db6BhkpL19fru-2" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String name" vertex="1">
          <mxGeometry height="21" width="196" y="78" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-5" parent="hssAlY7Db6BhkpL19fru-2" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String email" vertex="1">
          <mxGeometry height="21" width="196" y="99" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-6" parent="hssAlY7Db6BhkpL19fru-2" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String passwordHash" vertex="1">
          <mxGeometry height="21" width="196" y="120" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-7" parent="hssAlY7Db6BhkpL19fru-2" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String role" vertex="1">
          <mxGeometry height="21" width="196" y="141" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-8" parent="hssAlY7Db6BhkpL19fru-2" style="line;strokeWidth=2;fillColor=none;spacingLeft=3;spacingRight=3;rotatable=0;points=[];strokeColor=inherit;" vertex="1">
          <mxGeometry height="24" width="196" y="162" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-9" parent="hssAlY7Db6BhkpL19fru-2" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+login() Boolean" vertex="1">
          <mxGeometry height="21" width="196" y="186" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-10" parent="hssAlY7Db6BhkpL19fru-2" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+logout() void" vertex="1">
          <mxGeometry height="21" width="196" y="207" as="geometry" />
        </mxCell>
        <UserObject label="&lt;b&gt;Admin&lt;/b&gt;" mermaidId="n:Admin" mermaidBaseStyle="swimlane;html=1;fontStyle=1;fontSize=16;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#F0FDFA;whiteSpace=wrap;fillColor=#F0FDFA;strokeColor=#2DD4BF;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;" mermaidBaseValue="&lt;b&gt;Admin&lt;/b&gt;" id="hssAlY7Db6BhkpL19fru-11">
          <mxCell parent="hssAlY7Db6BhkpL19fru-1" style="swimlane;html=1;fontStyle=1;fontSize=14;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#F0FDFA;whiteSpace=wrap;fillColor=#F0FDFA;strokeColor=#2DD4BF;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" vertex="1">
            <mxGeometry height="219" width="198" x="30" y="310" as="geometry" />
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-12" parent="hssAlY7Db6BhkpL19fru-11" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String adminId" vertex="1">
          <mxGeometry height="21" width="198" y="57" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-13" parent="hssAlY7Db6BhkpL19fru-11" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String department" vertex="1">
          <mxGeometry height="21" width="198" y="78" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-14" parent="hssAlY7Db6BhkpL19fru-11" style="line;strokeWidth=2;fillColor=none;spacingLeft=3;spacingRight=3;rotatable=0;points=[];strokeColor=inherit;" vertex="1">
          <mxGeometry height="24" width="198" y="99" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-15" parent="hssAlY7Db6BhkpL19fru-11" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+manageUsers() void" vertex="1">
          <mxGeometry height="21" width="198" y="123" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-16" parent="hssAlY7Db6BhkpL19fru-11" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+createCourse() void" vertex="1">
          <mxGeometry height="21" width="198" y="144" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-17" parent="hssAlY7Db6BhkpL19fru-11" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+assignFaculty() void" vertex="1">
          <mxGeometry height="21" width="198" y="165" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-18" parent="hssAlY7Db6BhkpL19fru-11" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+publishGrades() void" vertex="1">
          <mxGeometry height="21" width="198" y="186" as="geometry" />
        </mxCell>
        <UserObject label="&lt;b&gt;Student&lt;/b&gt;" mermaidId="n:Student" mermaidBaseStyle="swimlane;html=1;fontStyle=1;fontSize=16;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#FFF7ED;whiteSpace=wrap;fillColor=#FFF7ED;strokeColor=#FB923C;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;" mermaidBaseValue="&lt;b&gt;Student&lt;/b&gt;" id="hssAlY7Db6BhkpL19fru-19">
          <mxCell parent="hssAlY7Db6BhkpL19fru-1" style="swimlane;html=1;fontStyle=1;fontSize=14;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#FFF7ED;whiteSpace=wrap;fillColor=#FFF7ED;strokeColor=#FB923C;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" vertex="1">
            <mxGeometry height="240" width="225" x="352" y="630" as="geometry" />
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-20" parent="hssAlY7Db6BhkpL19fru-19" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String studentId" vertex="1">
          <mxGeometry height="21" width="225" y="57" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-21" parent="hssAlY7Db6BhkpL19fru-19" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String department" vertex="1">
          <mxGeometry height="21" width="225" y="78" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-22" parent="hssAlY7Db6BhkpL19fru-19" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+Int semester" vertex="1">
          <mxGeometry height="21" width="225" y="99" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-23" parent="hssAlY7Db6BhkpL19fru-19" style="line;strokeWidth=2;fillColor=none;spacingLeft=3;spacingRight=3;rotatable=0;points=[];strokeColor=inherit;" vertex="1">
          <mxGeometry height="24" width="225" y="120" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-24" parent="hssAlY7Db6BhkpL19fru-19" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+enrollCourse() Boolean" vertex="1">
          <mxGeometry height="21" width="225" y="144" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-25" parent="hssAlY7Db6BhkpL19fru-19" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+dropCourse() Boolean" vertex="1">
          <mxGeometry height="21" width="225" y="165" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-26" parent="hssAlY7Db6BhkpL19fru-19" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+viewAttendance() Float" vertex="1">
          <mxGeometry height="21" width="225" y="186" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-27" parent="hssAlY7Db6BhkpL19fru-19" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+viewGrades() List" vertex="1">
          <mxGeometry height="21" width="225" y="207" as="geometry" />
        </mxCell>
        <UserObject label="&lt;b&gt;Faculty&lt;/b&gt;" mermaidId="n:Faculty" mermaidBaseStyle="swimlane;html=1;fontStyle=1;fontSize=16;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#ECFEFF;whiteSpace=wrap;fillColor=#ECFEFF;strokeColor=#22D3EE;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;" mermaidBaseValue="&lt;b&gt;Faculty&lt;/b&gt;" id="hssAlY7Db6BhkpL19fru-28">
          <mxCell parent="hssAlY7Db6BhkpL19fru-1" style="swimlane;html=1;fontStyle=1;fontSize=14;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#ECFEFF;whiteSpace=wrap;fillColor=#ECFEFF;strokeColor=#22D3EE;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" vertex="1">
            <mxGeometry height="177" width="219" x="654" y="331" as="geometry" />
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-29" parent="hssAlY7Db6BhkpL19fru-28" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String facultyId" vertex="1">
          <mxGeometry height="21" width="219" y="57" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-30" parent="hssAlY7Db6BhkpL19fru-28" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String designation" vertex="1">
          <mxGeometry height="21" width="219" y="78" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-31" parent="hssAlY7Db6BhkpL19fru-28" style="line;strokeWidth=2;fillColor=none;spacingLeft=3;spacingRight=3;rotatable=0;points=[];strokeColor=inherit;" vertex="1">
          <mxGeometry height="24" width="219" y="99" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-32" parent="hssAlY7Db6BhkpL19fru-28" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+markAttendance() void" vertex="1">
          <mxGeometry height="21" width="219" y="123" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-33" parent="hssAlY7Db6BhkpL19fru-28" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+enterMarks() void" vertex="1">
          <mxGeometry height="21" width="219" y="144" as="geometry" />
        </mxCell>
        <UserObject label="&lt;b&gt;Course&lt;/b&gt;" mermaidId="n:Course" mermaidBaseStyle="swimlane;html=1;fontStyle=1;fontSize=16;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#F0FDF4;whiteSpace=wrap;fillColor=#F0FDF4;strokeColor=#4ADE80;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;" mermaidBaseValue="&lt;b&gt;Course&lt;/b&gt;" id="hssAlY7Db6BhkpL19fru-34">
          <mxCell parent="hssAlY7Db6BhkpL19fru-1" style="swimlane;html=1;fontStyle=1;fontSize=14;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#F0FDF4;whiteSpace=wrap;fillColor=#F0FDF4;strokeColor=#4ADE80;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" vertex="1">
            <mxGeometry height="198" width="247" x="640" y="662" as="geometry" />
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-35" parent="hssAlY7Db6BhkpL19fru-34" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String courseCode" vertex="1">
          <mxGeometry height="21" width="247" y="57" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-36" parent="hssAlY7Db6BhkpL19fru-34" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String title" vertex="1">
          <mxGeometry height="21" width="247" y="78" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-37" parent="hssAlY7Db6BhkpL19fru-34" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+Int credits" vertex="1">
          <mxGeometry height="21" width="247" y="99" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-38" parent="hssAlY7Db6BhkpL19fru-34" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+Int capacity" vertex="1">
          <mxGeometry height="21" width="247" y="120" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-39" parent="hssAlY7Db6BhkpL19fru-34" style="line;strokeWidth=2;fillColor=none;spacingLeft=3;spacingRight=3;rotatable=0;points=[];strokeColor=inherit;" vertex="1">
          <mxGeometry height="24" width="247" y="141" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-40" parent="hssAlY7Db6BhkpL19fru-34" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+checkAvailability() Boolean" vertex="1">
          <mxGeometry height="21" width="247" y="165" as="geometry" />
        </mxCell>
        <UserObject label="&lt;b&gt;Enrollment&lt;/b&gt;" mermaidId="n:Enrollment" mermaidBaseStyle="swimlane;html=1;fontStyle=1;fontSize=16;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#F5F3FF;whiteSpace=wrap;fillColor=#F5F3FF;strokeColor=#A78BFA;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;" mermaidBaseValue="&lt;b&gt;Enrollment&lt;/b&gt;" id="hssAlY7Db6BhkpL19fru-41">
          <mxCell parent="hssAlY7Db6BhkpL19fru-1" style="swimlane;html=1;fontStyle=1;fontSize=14;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#F5F3FF;whiteSpace=wrap;fillColor=#F5F3FF;strokeColor=#A78BFA;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" vertex="1">
            <mxGeometry height="198" width="244" x="313" y="1031" as="geometry" />
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-42" parent="hssAlY7Db6BhkpL19fru-41" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String enrollmentId" vertex="1">
          <mxGeometry height="21" width="244" y="57" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-43" parent="hssAlY7Db6BhkpL19fru-41" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+Date enrolledDate" vertex="1">
          <mxGeometry height="21" width="244" y="78" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-44" parent="hssAlY7Db6BhkpL19fru-41" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String status" vertex="1">
          <mxGeometry height="21" width="244" y="99" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-45" parent="hssAlY7Db6BhkpL19fru-41" style="line;strokeWidth=2;fillColor=none;spacingLeft=3;spacingRight=3;rotatable=0;points=[];strokeColor=inherit;" vertex="1">
          <mxGeometry height="24" width="244" y="120" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-46" parent="hssAlY7Db6BhkpL19fru-41" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+confirmEnrollment() void" vertex="1">
          <mxGeometry height="21" width="244" y="144" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-47" parent="hssAlY7Db6BhkpL19fru-41" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+cancelEnrollment() void" vertex="1">
          <mxGeometry height="21" width="244" y="165" as="geometry" />
        </mxCell>
        <UserObject label="&lt;b&gt;Attendance&lt;/b&gt;" mermaidId="n:Attendance" mermaidBaseStyle="swimlane;html=1;fontStyle=1;fontSize=16;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#FEF2F2;whiteSpace=wrap;fillColor=#FEF2F2;strokeColor=#F87171;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;" mermaidBaseValue="&lt;b&gt;Attendance&lt;/b&gt;" id="hssAlY7Db6BhkpL19fru-48">
          <mxCell parent="hssAlY7Db6BhkpL19fru-1" style="swimlane;html=1;fontStyle=1;fontSize=14;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#FEF2F2;whiteSpace=wrap;fillColor=#FEF2F2;strokeColor=#F87171;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" vertex="1">
            <mxGeometry height="198" width="214" x="622" y="1031" as="geometry" />
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-49" parent="hssAlY7Db6BhkpL19fru-48" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String attendanceId" vertex="1">
          <mxGeometry height="21" width="214" y="57" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-50" parent="hssAlY7Db6BhkpL19fru-48" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+Date date" vertex="1">
          <mxGeometry height="21" width="214" y="78" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-51" parent="hssAlY7Db6BhkpL19fru-48" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String status" vertex="1">
          <mxGeometry height="21" width="214" y="99" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-52" parent="hssAlY7Db6BhkpL19fru-48" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String remarks" vertex="1">
          <mxGeometry height="21" width="214" y="120" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-53" parent="hssAlY7Db6BhkpL19fru-48" style="line;strokeWidth=2;fillColor=none;spacingLeft=3;spacingRight=3;rotatable=0;points=[];strokeColor=inherit;" vertex="1">
          <mxGeometry height="24" width="214" y="141" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-54" parent="hssAlY7Db6BhkpL19fru-48" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+updateStatus() void" vertex="1">
          <mxGeometry height="21" width="214" y="165" as="geometry" />
        </mxCell>
        <UserObject label="&lt;b&gt;Grade&lt;/b&gt;" mermaidId="n:Grade" mermaidBaseStyle="swimlane;html=1;fontStyle=1;fontSize=16;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#FEFCE8;whiteSpace=wrap;fillColor=#FEFCE8;strokeColor=#FACC15;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;" mermaidBaseValue="&lt;b&gt;Grade&lt;/b&gt;" id="hssAlY7Db6BhkpL19fru-55">
          <mxCell parent="hssAlY7Db6BhkpL19fru-1" style="swimlane;html=1;fontStyle=1;fontSize=14;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#FEFCE8;whiteSpace=wrap;fillColor=#FEFCE8;strokeColor=#FACC15;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" vertex="1">
            <mxGeometry height="219" width="194" x="876" y="1031" as="geometry" />
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-56" parent="hssAlY7Db6BhkpL19fru-55" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String gradeId" vertex="1">
          <mxGeometry height="21" width="194" y="57" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-57" parent="hssAlY7Db6BhkpL19fru-55" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+Float marks" vertex="1">
          <mxGeometry height="21" width="194" y="78" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-58" parent="hssAlY7Db6BhkpL19fru-55" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String letterGrade" vertex="1">
          <mxGeometry height="21" width="194" y="99" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-59" parent="hssAlY7Db6BhkpL19fru-55" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+Boolean isPublished" vertex="1">
          <mxGeometry height="21" width="194" y="120" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-60" parent="hssAlY7Db6BhkpL19fru-55" style="line;strokeWidth=2;fillColor=none;spacingLeft=3;spacingRight=3;rotatable=0;points=[];strokeColor=inherit;" vertex="1">
          <mxGeometry height="24" width="194" y="141" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-61" parent="hssAlY7Db6BhkpL19fru-55" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+calculateGPA() Float" vertex="1">
          <mxGeometry height="21" width="194" y="165" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-62" parent="hssAlY7Db6BhkpL19fru-55" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+publishGrade() void" vertex="1">
          <mxGeometry height="21" width="194" y="186" as="geometry" />
        </mxCell>
        <UserObject label="&lt;b&gt;Notification&lt;/b&gt;" mermaidId="n:Notification" mermaidBaseStyle="swimlane;html=1;fontStyle=1;fontSize=16;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#EEF2FF;whiteSpace=wrap;fillColor=#EEF2FF;strokeColor=#818CF8;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;" mermaidBaseValue="&lt;b&gt;Notification&lt;/b&gt;" id="hssAlY7Db6BhkpL19fru-63">
          <mxCell parent="hssAlY7Db6BhkpL19fru-1" style="swimlane;html=1;fontStyle=1;fontSize=14;align=center;verticalAlign=middle;horizontal=1;childLayout=stackLayout;startSize=45;horizontalStack=0;resizeParent=1;resizeParentMax=0;resizeLast=0;collapsible=0;marginTop=12;marginBottom=12;stackSpacing=0;swimlaneFillColor=#EEF2FF;whiteSpace=wrap;fillColor=#EEF2FF;strokeColor=#818CF8;fontColor=#28253D;fontFamily=Recursive;strokeWidth=2;shadow=1;shadowColor=#000000;shadowOffsetX=4;shadowOffsetY=4;shadowBlur=0;shadowOpacity=6;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" vertex="1">
            <mxGeometry height="198" width="222" x="52" y="1031" as="geometry" />
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-64" parent="hssAlY7Db6BhkpL19fru-63" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String notificationId" vertex="1">
          <mxGeometry height="21" width="222" y="57" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-65" parent="hssAlY7Db6BhkpL19fru-63" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String title" vertex="1">
          <mxGeometry height="21" width="222" y="78" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-66" parent="hssAlY7Db6BhkpL19fru-63" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+String message" vertex="1">
          <mxGeometry height="21" width="222" y="99" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-67" parent="hssAlY7Db6BhkpL19fru-63" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+Date sentDate" vertex="1">
          <mxGeometry height="21" width="222" y="120" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-68" parent="hssAlY7Db6BhkpL19fru-63" style="line;strokeWidth=2;fillColor=none;spacingLeft=3;spacingRight=3;rotatable=0;points=[];strokeColor=inherit;" vertex="1">
          <mxGeometry height="24" width="222" y="141" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-69" parent="hssAlY7Db6BhkpL19fru-63" style="text;fontSize=14;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=10;spacingRight=12;spacingBottom=2;overflow=hidden;rotatable=0;points=[[0,0.5],[1,0.5]];portConstraint=eastwest;fontFamily=Recursive;fontColor=#28253D;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="+sendNotice() Boolean" vertex="1">
          <mxGeometry height="21" width="222" y="165" as="geometry" />
        </mxCell>
        <UserObject label="" mermaidId="e:User-&gt;Admin#0" mermaidBaseStyle="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=block;startSize=8;startFill=0;endArrow=none;jumpStyle=arc;jumpSize=12;strokeColor=#000000;exitX=0.28;exitY=1;entryX=0.5;entryY=0;strokeWidth=2;sourcePerimeterSpacing=9.25;" mermaidBaseValue="" id="hssAlY7Db6BhkpL19fru-70">
          <mxCell edge="1" parent="hssAlY7Db6BhkpL19fru-1" source="hssAlY7Db6BhkpL19fru-2" style="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=block;startSize=8;startFill=0;endArrow=none;jumpStyle=arc;jumpSize=12;strokeColor=#000000;exitX=0.28;exitY=1;entryX=0.5;entryY=0;strokeWidth=2;sourcePerimeterSpacing=9.25;" target="hssAlY7Db6BhkpL19fru-11">
            <mxGeometry relative="1" as="geometry">
              <Array as="points">
                <mxPoint x="420" y="290" />
                <mxPoint x="129" y="290" />
              </Array>
            </mxGeometry>
          </mxCell>
        </UserObject>
        <UserObject label="" mermaidId="e:User-&gt;Student#0" mermaidBaseStyle="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=block;startSize=8;startFill=0;endArrow=none;jumpStyle=arc;jumpSize=12;strokeColor=#000000;exitX=0.5;exitY=1;entryX=0.5;entryY=0;strokeWidth=2;sourcePerimeterSpacing=9.25;" mermaidBaseValue="" id="hssAlY7Db6BhkpL19fru-71">
          <mxCell edge="1" parent="hssAlY7Db6BhkpL19fru-1" source="hssAlY7Db6BhkpL19fru-2" style="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=block;startSize=8;startFill=0;endArrow=none;jumpStyle=arc;jumpSize=12;strokeColor=#000000;exitX=0.5;exitY=1;entryX=0.5;entryY=0;strokeWidth=2;sourcePerimeterSpacing=9.25;" target="hssAlY7Db6BhkpL19fru-19">
            <mxGeometry relative="1" as="geometry">
              <Array as="points" />
            </mxGeometry>
          </mxCell>
        </UserObject>
        <UserObject label="" mermaidId="e:User-&gt;Faculty#0" mermaidBaseStyle="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=block;startSize=8;startFill=0;endArrow=none;jumpStyle=arc;jumpSize=12;strokeColor=#000000;exitX=0.73;exitY=1;entryX=0.5;entryY=0;strokeWidth=2;sourcePerimeterSpacing=9.25;" mermaidBaseValue="" id="hssAlY7Db6BhkpL19fru-72">
          <mxCell edge="1" parent="hssAlY7Db6BhkpL19fru-1" source="hssAlY7Db6BhkpL19fru-2" style="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=block;startSize=8;startFill=0;endArrow=none;jumpStyle=arc;jumpSize=12;strokeColor=#000000;exitX=0.73;exitY=1;entryX=0.5;entryY=0;strokeWidth=2;sourcePerimeterSpacing=9.25;" target="hssAlY7Db6BhkpL19fru-28">
            <mxGeometry relative="1" as="geometry">
              <Array as="points">
                <mxPoint x="508" y="290" />
                <mxPoint x="763" y="290" />
              </Array>
            </mxGeometry>
          </mxCell>
        </UserObject>
        <UserObject label="registers" mermaidId="e:Student-&gt;Enrollment#0" mermaidBaseStyle="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=16;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.41;exitY=1;entryX=0.35;entryY=0;strokeWidth=2;" mermaidBaseValue="registers" id="hssAlY7Db6BhkpL19fru-73">
          <mxCell edge="1" parent="hssAlY7Db6BhkpL19fru-1" source="hssAlY7Db6BhkpL19fru-19" style="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=14;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.41;exitY=1;entryX=0.35;entryY=0;strokeWidth=2;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" target="hssAlY7Db6BhkpL19fru-41">
            <mxGeometry relative="1" as="geometry">
              <Array as="points">
                <mxPoint x="444" y="910" />
                <mxPoint x="398" y="910" />
              </Array>
            </mxGeometry>
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-74" parent="hssAlY7Db6BhkpL19fru-73" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=right;verticalAlign=top;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="1" vertex="1">
          <mxGeometry relative="1" x="-1" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-75" parent="hssAlY7Db6BhkpL19fru-73" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=left;verticalAlign=bottom;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="*" vertex="1">
          <mxGeometry relative="1" x="1" as="geometry" />
        </mxCell>
        <UserObject label="has" mermaidId="e:Course-&gt;Enrollment#0" mermaidBaseStyle="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=16;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.27;exitY=1;entryX=0.65;entryY=0;strokeWidth=2;" mermaidBaseValue="has" id="hssAlY7Db6BhkpL19fru-76">
          <mxCell edge="1" parent="hssAlY7Db6BhkpL19fru-1" source="hssAlY7Db6BhkpL19fru-34" style="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=14;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.27;exitY=1;entryX=0.65;entryY=0;strokeWidth=2;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" target="hssAlY7Db6BhkpL19fru-41">
            <mxGeometry relative="1" as="geometry">
              <Array as="points">
                <mxPoint x="706" y="930" />
                <mxPoint x="472" y="930" />
              </Array>
            </mxGeometry>
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-77" parent="hssAlY7Db6BhkpL19fru-76" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=right;verticalAlign=top;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="1" vertex="1">
          <mxGeometry relative="1" x="-1" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-78" parent="hssAlY7Db6BhkpL19fru-76" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=left;verticalAlign=bottom;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="*" vertex="1">
          <mxGeometry relative="1" x="1" as="geometry" />
        </mxCell>
        <UserObject label="teaches" mermaidId="e:Faculty-&gt;Course#0" mermaidBaseStyle="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=16;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.5;exitY=1;entryX=0.5;entryY=0;strokeWidth=2;" mermaidBaseValue="teaches" id="hssAlY7Db6BhkpL19fru-79">
          <mxCell edge="1" parent="hssAlY7Db6BhkpL19fru-1" source="hssAlY7Db6BhkpL19fru-28" style="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=14;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.5;exitY=1;entryX=0.5;entryY=0;strokeWidth=2;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" target="hssAlY7Db6BhkpL19fru-34">
            <mxGeometry relative="1" as="geometry">
              <Array as="points" />
            </mxGeometry>
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-80" parent="hssAlY7Db6BhkpL19fru-79" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=right;verticalAlign=top;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="1..*" vertex="1">
          <mxGeometry relative="1" x="-1" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-81" parent="hssAlY7Db6BhkpL19fru-79" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=left;verticalAlign=bottom;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="*" vertex="1">
          <mxGeometry relative="1" x="1" as="geometry" />
        </mxCell>
        <UserObject label="records" mermaidId="e:Student-&gt;Attendance#0" mermaidBaseStyle="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=16;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.59;exitY=1;entryX=0.35;entryY=0;strokeWidth=2;" mermaidBaseValue="records" id="hssAlY7Db6BhkpL19fru-82">
          <mxCell edge="1" parent="hssAlY7Db6BhkpL19fru-1" source="hssAlY7Db6BhkpL19fru-19" style="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=14;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.59;exitY=1;entryX=0.35;entryY=0;strokeWidth=2;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" target="hssAlY7Db6BhkpL19fru-48">
            <mxGeometry relative="1" as="geometry">
              <Array as="points">
                <mxPoint x="485" y="950" />
                <mxPoint x="649" y="950" />
                <mxPoint x="649" y="1011" />
                <mxPoint x="697" y="1011" />
              </Array>
            </mxGeometry>
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-83" parent="hssAlY7Db6BhkpL19fru-82" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=left;verticalAlign=top;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="1" vertex="1">
          <mxGeometry relative="1" x="-1" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-84" parent="hssAlY7Db6BhkpL19fru-82" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=right;verticalAlign=bottom;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="*" vertex="1">
          <mxGeometry relative="1" x="1" as="geometry" />
        </mxCell>
        <UserObject label="tracks" mermaidId="e:Course-&gt;Attendance#0" mermaidBaseStyle="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=16;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.5;exitY=1;entryX=0.65;entryY=0;strokeWidth=2;" mermaidBaseValue="tracks" id="hssAlY7Db6BhkpL19fru-85">
          <mxCell edge="1" parent="hssAlY7Db6BhkpL19fru-1" source="hssAlY7Db6BhkpL19fru-34" style="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=14;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.5;exitY=1;entryX=0.65;entryY=0;strokeWidth=2;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" target="hssAlY7Db6BhkpL19fru-48">
            <mxGeometry relative="1" as="geometry">
              <Array as="points">
                <mxPoint x="763" y="1011" />
                <mxPoint x="761" y="1011" />
              </Array>
            </mxGeometry>
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-86" parent="hssAlY7Db6BhkpL19fru-85" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=right;verticalAlign=top;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="1" vertex="1">
          <mxGeometry relative="1" x="-1" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-87" parent="hssAlY7Db6BhkpL19fru-85" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=left;verticalAlign=bottom;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="*" vertex="1">
          <mxGeometry relative="1" x="1" as="geometry" />
        </mxCell>
        <UserObject label="earns" mermaidId="e:Student-&gt;Grade#0" mermaidBaseStyle="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=16;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.77;exitY=1;entryX=0.35;entryY=0;strokeWidth=2;" mermaidBaseValue="earns" id="hssAlY7Db6BhkpL19fru-88">
          <mxCell edge="1" parent="hssAlY7Db6BhkpL19fru-1" source="hssAlY7Db6BhkpL19fru-19" style="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=14;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.77;exitY=1;entryX=0.35;entryY=0;strokeWidth=2;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" target="hssAlY7Db6BhkpL19fru-55">
            <mxGeometry relative="1" as="geometry">
              <Array as="points">
                <mxPoint x="526" y="910" />
                <mxPoint x="944" y="910" />
              </Array>
            </mxGeometry>
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-89" parent="hssAlY7Db6BhkpL19fru-88" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=left;verticalAlign=top;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="1" vertex="1">
          <mxGeometry relative="1" x="-1" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-90" parent="hssAlY7Db6BhkpL19fru-88" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=right;verticalAlign=bottom;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="*" vertex="1">
          <mxGeometry relative="1" x="1" as="geometry" />
        </mxCell>
        <UserObject label="evaluates" mermaidId="e:Course-&gt;Grade#0" mermaidBaseStyle="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=16;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.73;exitY=1;entryX=0.65;entryY=0;strokeWidth=2;" mermaidBaseValue="evaluates" id="hssAlY7Db6BhkpL19fru-91">
          <mxCell edge="1" parent="hssAlY7Db6BhkpL19fru-1" source="hssAlY7Db6BhkpL19fru-34" style="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=14;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.73;exitY=1;entryX=0.65;entryY=0;strokeWidth=2;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" target="hssAlY7Db6BhkpL19fru-55">
            <mxGeometry relative="1" as="geometry">
              <Array as="points">
                <mxPoint x="820" y="890" />
                <mxPoint x="1002" y="890" />
              </Array>
            </mxGeometry>
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-92" parent="hssAlY7Db6BhkpL19fru-91" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=right;verticalAlign=top;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="1" vertex="1">
          <mxGeometry relative="1" x="-1" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-93" parent="hssAlY7Db6BhkpL19fru-91" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=left;verticalAlign=bottom;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="*" vertex="1">
          <mxGeometry relative="1" x="1" as="geometry" />
        </mxCell>
        <UserObject label="publishes" mermaidId="e:Admin-&gt;Notification#0" mermaidBaseStyle="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=16;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.5;exitY=1;entryX=0.35;entryY=0;strokeWidth=2;" mermaidBaseValue="publishes" id="hssAlY7Db6BhkpL19fru-94">
          <mxCell edge="1" parent="hssAlY7Db6BhkpL19fru-1" source="hssAlY7Db6BhkpL19fru-11" style="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=14;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.5;exitY=1;entryX=0.35;entryY=0;strokeWidth=2;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" target="hssAlY7Db6BhkpL19fru-63">
            <mxGeometry relative="1" as="geometry">
              <Array as="points" />
            </mxGeometry>
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-95" parent="hssAlY7Db6BhkpL19fru-94" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=right;verticalAlign=top;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="1" vertex="1">
          <mxGeometry relative="1" x="-1" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-96" parent="hssAlY7Db6BhkpL19fru-94" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=left;verticalAlign=bottom;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="*" vertex="1">
          <mxGeometry relative="1" x="1" as="geometry" />
        </mxCell>
        <UserObject label="receives" mermaidId="e:Student-&gt;Notification#0" mermaidBaseStyle="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=16;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.23;exitY=1;entryX=0.65;entryY=0;strokeWidth=2;" mermaidBaseValue="receives" id="hssAlY7Db6BhkpL19fru-97">
          <mxCell edge="1" parent="hssAlY7Db6BhkpL19fru-1" source="hssAlY7Db6BhkpL19fru-19" style="edgeStyle=orthogonalEdgeStyle;rounded=1;curved=0;startArrow=none;endArrow=classic;endSize=9;jumpStyle=arc;jumpSize=12;strokeColor=#000000;html=1;fontSize=14;labelBackgroundColor=#ffffff;fontFamily=Recursive;fontColor=#28253D;exitX=0.23;exitY=1;entryX=0.65;entryY=0;strokeWidth=2;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" target="hssAlY7Db6BhkpL19fru-63">
            <mxGeometry relative="1" as="geometry">
              <Array as="points">
                <mxPoint x="403" y="890" />
                <mxPoint x="196" y="890" />
              </Array>
            </mxGeometry>
          </mxCell>
        </UserObject>
        <mxCell id="hssAlY7Db6BhkpL19fru-98" parent="hssAlY7Db6BhkpL19fru-97" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=right;verticalAlign=top;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="1" vertex="1">
          <mxGeometry relative="1" x="-1" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-99" parent="hssAlY7Db6BhkpL19fru-97" style="edgeLabel;resizable=0;labelBackgroundColor=none;fontSize=11;spacing=8;align=left;verticalAlign=bottom;fontFamily=Recursive;fontSource=https%3A%2F%2Ffonts.googleapis.com%2Fcss%3Ffamily%3DRecursive;" value="*" vertex="1">
          <mxGeometry relative="1" x="1" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-200" parent="hssAlY7Db6BhkpL19fru-1" style="text;html=1;align=center;verticalAlign=middle;fontSize=13;" value="Team LogicLabs | Software Architecture Diagram" vertex="1">
          <mxGeometry height="22" width="1300" x="-160" as="geometry" />
        </mxCell>
        <mxCell id="hssAlY7Db6BhkpL19fru-100" parent="1" style="text;html=1;align=center;verticalAlign=middle;fontSize=20;fontStyle=1;fontColor=#1f3a5f;" value="D-CL-01: Student Management System Class Diagram" vertex="1">
          <mxGeometry height="30" width="1300" x="-120" y="-30" as="geometry" />
        </mxCell>
      </root>
    </mxGraphModel>
  </diagram>
</mxfile>
