set MVN=..\..\apache-maven-3.9.11-bin\apache-maven-3.9.11\bin\mvn

%MVN% install:install-file -Dfile=lib\phase4-hredelivery-client-4.0.2-SNAPSHOT.jar -DgroupId=com.helger.phase4 -DartifactId=phase4-hredelivery-client -Dversion=4.0.2-SNAPSHOT -Dpackaging=jar
  
  
%MVN% install:install-file -Dfile=lib\phase4-profile-hredelivery-4.0.2-SNAPSHOT.jar -DgroupId=com.helger.phase4 -DartifactId=phase4-hredelivery -Dversion=4.0.2-SNAPSHOT -Dpackaging=jar

