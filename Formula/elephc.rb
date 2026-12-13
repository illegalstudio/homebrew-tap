class Elephc < Formula
  desc "PHP-to-native compiler targeting macOS ARM64"
  homepage "https://github.com/illegalstudio/elephc"
  url "https://github.com/illegalstudio/elephc/releases/download/v0.27.12/elephc-v0.27.12-aarch64-apple-darwin.tar.gz"
  sha256 "546d092d70a8b75b79e9100c223d15b49150d5680c691d55e678c4840456e9ca"
  version "0.27.12"
  license "MIT"

  depends_on :macos
  depends_on :arch => :arm64

  def install
    bin.install "elephc"
    lib.install "libelephc_tls.a"
    lib.install "libelephc_pdo.a"
    lib.install "libelephc_crypto.a"
    lib.install "libelephc_openssl.a"
    lib.install "libelephc_ffi.a"
    lib.install "libelephc_bcmath.a"
    lib.install "libelephc_gmp.a"
    lib.install "libelephc_sodium.a"
    lib.install "libelephc_password.a"
    lib.install "libelephc_random.a"
    lib.install "libelephc_uri.a"
    lib.install "libelephc_filter.a"
    lib.install "libelephc_mbstring.a"
    lib.install "libelephc_iconv.a"
    lib.install "libelephc_phar.a"
    lib.install "libelephc_tz.a"
    lib.install "libelephc_image.a"
    lib.install "libelephc_intl.a"
    lib.install "libelephc_probe.a"
    lib.install "libelephc_instr.a"
    lib.install "libelephc_web.a"
    lib.install "libelephc_pcntl.a"
    lib.install "libelephc_proc.a"
    lib.install "libelephc_xml.a"
    lib.install "libelephc_fileinfo.a"
    lib.install "libelephc_ftp.a"
    lib.install "libelephc_readline.a"
    lib.install "libelephc_tidy.a"
    lib.install "libelephc_zip.a"
    lib.install "libelephc_pgsql.a"
    lib.install "libelephc_sysv.a"
    lib.install "libelephc_tokenizer.a"
    lib.install "libelephc_magician.a"
    lib.install "libelephc_reference.a"
    lib.install "libelephc_curl.a"
    lib.install "libelephc_magician_curl.a"
    lib.install "libelephc_zend.a"
    pkgshare.install "mbstring-notices"
    pkgshare.install "fileinfo-notices"
  end

  test do
    (testpath/"hello.php").write('<?php echo "hello";')
    system bin/"elephc", "build", "hello.php"
    assert_equal "hello", shell_output("#{testpath}/hello")

    # Exercise the TLS bridge (https wrapper).
    (testpath/"https.php").write('<?php $h = fopen("https://example.com/", "r"); echo is_resource($h);')
    system bin/"elephc", "build", "https.php"
    assert_predicate testpath/"https", :exist?

    # Exercise the PDO bridge (SQLite driver is bundled; no external
    # DB client or server required). This also validates that
    # libelephc_pdo.a is discoverable in the Homebrew lib/ layout.
    (testpath/"pdo.php").write('<?php $db = new PDO("sqlite::memory:"); $db->exec("CREATE TABLE t(id INTEGER)"); echo "pdo-ok";')
    system bin/"elephc", "build", "pdo.php"
    assert_equal "pdo-ok", shell_output("#{testpath}/pdo")

    # Exercise the crypto bridge used by hash()/hash_hmac().
    (testpath/"hash.php").write('<?php echo hash("sha256", "abc");')
    system bin/"elephc", "build", "hash.php"
    assert_equal "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad", shell_output("#{testpath}/hash")

    # Exercise the exact-decimal BCMath bridge.
    (testpath/"bcmath.php").write('<?php echo bcadd("1.25", "2.50", 2);')
    system bin/"elephc", "build", "bcmath.php"
    assert_equal "3.75", shell_output("#{testpath}/bcmath")

    # Exercise the PHAR bridge from the Homebrew lib/ layout.
    (testpath/"phar.php").write('<?php file_put_contents("phar://brew.phar/entry.txt", "phar-ok"); $p = "brew.phar"; echo file_get_contents("phar://" . $p . "/entry.txt");')
    system bin/"elephc", "build", "phar.php"
    assert_equal "phar-ok", shell_output("#{testpath}/phar")

    # Exercise the timezone-database bridge (DateTimeZone introspection)
    # from the Homebrew lib/ layout; getLocation() reads libelephc_tz.a.
    (testpath/"tz.php").write('<?php echo (new DateTimeZone("Europe/Rome"))->getLocation()["country_code"];')
    system bin/"elephc", "build", "tz.php"
    assert_equal "IT", shell_output("#{testpath}/tz")

    # Exercise the image bridge (GD) from the Homebrew lib/ layout;
    # validates that libelephc_image.a is discoverable and linked.
    (testpath/"img.php").write('<?php $im = imagecreatetruecolor(3, 2); echo imagesx($im) . "x" . imagesy($im);')
    system bin/"elephc", "build", "img.php"
    assert_equal "3x2", shell_output("#{testpath}/img")

    # Exercise the web bridge link path from the Homebrew lib/ layout.
    (testpath/"web.php").write('<?php echo "web-ok";')
    system bin/"elephc", "build", "--web", "web.php"
    assert_predicate testpath/"web", :exist?
  end
end
