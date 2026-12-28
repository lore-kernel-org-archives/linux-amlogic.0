Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1230606A69A
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 12:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S8UnV8a9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gdaEr4le
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1H/r3CxAINH9678fR50e6yFWzRi3sH41hTH2pgERwdU=; b=S8UnV8a9uSam0uHdF4BoD8DP6L
	AdG3xz/OCM3DVdSmVaXXFuDYna5SxFSw+Bq+6LeRoAqlFzJ3XSfyEAvCS7hTNA65sEmFbn6A1DoHg
	hLVExhCgJXqGUEn9HmGFh+mbdPBZjFpxVq9eul8NanaSawLF68sqIwHxOKC47yQPBfL9jTSHzH0L6
	SQISwedhu08mSYogqHlTfC+GTXSMjwH+ySkqKG07qqx5QlRhC0+TUH745fMeHXhCbSgIGPSDWubqY
	J+ktV0ov7/iVpx7RxC+XV2RpDAxJYEPsQfC0/8siKBTRBvJ/pWY5NfA4PxPs4+lZyYl6pKywR5ybD
	GmsSNSjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAJK-00000002GWC-1vsz;
	Mon, 28 Dec 2026 12:58:46 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAJH-00000002GU5-1MK8
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 12:58:44 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4f16f23042fso244846f8f.0
        for <linux-amlogic@lists.infradead.org>; Mon, 28 Dec 2026 04:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462721; x=1799067521; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/3zZrAyDr+tC/TaVnrIQf0eyVjAAGFXV+QGMNfyKzEY=;
        b=gdaEr4lergCBGdqJqMNNekmGx5Ba1qyM3MprYFmUKyXAo0pT5TYMZJTK/gpPxE70cz
         R5DxGRlPX8eqavUBOAjuZj9eWw47vvZknSoY3E6GdVmSOmRvbC47tVQ6aPABRl0Mi/Ec
         WDIXHeMzROM4Xroj/FqYiMzzLHCsT5MBSfRtuc8ce2EeF+qRG7BByXG7FNO0lb1a+4yS
         MzylvzNhOQXKKVWf8MeG4OG7KMJI929cmyy+9ZGZPlpphoHD/HiEsVxDGPFD16AZAMj7
         Av+0RH6UWKGtRYucxMs0rtOLyMMPEYRFyoo2O5We/THKaQzxmx4jpeeVborIepfoHAzR
         cDEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462721; x=1799067521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/3zZrAyDr+tC/TaVnrIQf0eyVjAAGFXV+QGMNfyKzEY=;
        b=d5VjizT4ob16y/M6VxfXbk+2SlYXQTzy2/KXQ9fzqZcilczpAFkIQk3A11ovXUg2dQ
         14497frO17zm51GHDDIrnQ4IskHqAh+lcJd77JJT3OpJeZPZHQub56+dD8t0+KwENS5M
         Q3LHs8HX2Uu7E+fD+BJL4pny4H7t+DrNqD7AHS5B6nXfVk0aHQaX3lNXgeOV0PzO2xka
         Neu/dctObzXhdD6wewlLh/OGKQe2LHcbhsmPi1WBWWeLZdmj5c9lWkSNFbV8DOFVJxsN
         IAHINtHnIordCsrTuT/f2yRPejg9oauID0XC/wIFjZ3Hjx6LnXo3stBTk9j6RCvepm88
         b4AA==
X-Gm-Message-State: AB4q+uHGqAIKxiYKIfklYSwQkkW8yOIJ2tMZecS1QyfqAuH18tY9hfnq
	z+BIh8uHKViuiCF0h9Ymj68LpQiDwZXIgVRRkh1XNGYpI6Znt7QUklNZFk7Ep2Iq
X-Gm-Gg: AZFdTZdIWVkXxfsiRl0bEOF/rh9l4m43c1h1a8ZJQYAUyqU1LaQt7y1ncplMnPKyoxR
	TkfOXAfETFyIBZ/Wq8aWkPmxU/adGYnIDBMxLhAKWzMHmno3G6sgNUM8fg2bVp5lFoYDwm3w+JT
	EQyPY+5g9xKmvnOaa4vkYqAH4RxDjtuhu8huhd95yTVvwFTXXIJsfnZjqZRQZE2d1stlLqnnPWY
	V94MAih5yyGuw0FSelEKGEqAhlMmNXtwkJhzJfhmIxsvopRJBlAjlmD0AznFYZMdbv++iVn4xFo
	0NwsRTFqvcIYWTfkx2SQN1Uq9NnTbKsnW5CPe/X3FvjRunR5ea2SJTSztet7WYyJVGl/6eH/4fi
	aI5tZa711RZRS4FtW4MmAjMZbpJllsSJD5wV93x6pPBt8ccLVHL30cxuCHHxViIoAQumDrvTdqx
	OQfzQRgI+eaa+xLMMagcrmBp4tCkR2QJ4UiQrDCNjNlimplKhbCh72BCeX61V1/r80H1OBAwbHX
	TNlwTtZI2NptJ8N8FwW7S+lTdQUfBYprZe/zeGoRe02JpkCWy/v6cijSbIjsZE0E1N9bIJCAquq
	uFCAlGzfGrmuuKVt+c7Xll0010ywg20AAsFAre0lpl4HTh596+k=
X-Received: by 2002:a05:6000:4552:b0:4f1:5c5e:4884 with SMTP id ffacd0b85a97d-4f170bde8acmr402252f8f.4.1798462721280;
        Mon, 28 Dec 2026 04:58:41 -0800 (PST)
Received: from cachyos-x8664 ([79.117.201.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm63306631f8f.53.2026.12.28.04.58.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:58:40 -0800 (PST)
From: Josema <jomadeto@gmail.com>
To: linux-amlogic@lists.infradead.org
Subject: [PATCH v3 3/3] arm64: dts: amlogic: add Magicsee C400 Plus
Date: Mon, 28 Dec 2026 13:58:37 +0100
Message-ID: <20261228125837.897791-3-jomadeto@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125837.897791-1-jomadeto@gmail.com>
References: <20261228125837.897791-1-jomadeto@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_045843_376967_6C39C378 
X-CRM114-Status: GOOD (  14.98  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add device tree for the Magicsee C400 Plus, an Amlogic S912 (GXM)
based TV box.

- Ethernet uses the internal PHY in RMII mode.
- The SD card detect GPIO is unreliable (electrical noise on the CD
  signal), so broken-cd is used to poll for card presence instead
  of relying on hotplug detection.
- Bluetooth (QCA9377) is attached to UART_A with RTS/CTS.

Signed-off-by: Josema <jomadeto@gmail.com>
---
Changes in v3:
- Drop the sd_emmc_a override, redundant in mainline (the default in
  q20x is already 50 MHz); the 100 MHz comes from an Armbian/LibreELEC
  kernel patch not present upstream.
- Fix the [PATCH v2] subject prefix that git send-email did not apply.

Changes in v2:
- Add SPDX-License-Identifier header
- Drop redundant status = "okay" from sd_emmc_b

 arch/arm64/boot/dts/amlogic/Makefile          |  1 +
 .../amlogic/meson-gxm-magicsee-c400-plus.dts  | 40 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts

diff --git a/arch/arm64/boot/dts/amlogic/Makefile b/arch/arm64/boot/dts/amlogic/Makefile
index 369c435f03d8..18feee7a4d68 100644
--- a/arch/arm64/boot/dts/amlogic/Makefile
+++ b/arch/arm64/boot/dts/amlogic/Makefile
@@ -76,6 +76,7 @@ dtb-$(CONFIG_ARCH_MESON) += meson-gxlx-s905l-p271.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxlx-s905l-xiaomi-mibox4.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-gt1-ultimate.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-khadas-vim2.dtb
+dtb-$(CONFIG_ARCH_MESON) += meson-gxm-magicsee-c400-plus.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-mecool-kiii-pro.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-minix-neo-u9h.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-nexbox-a1.dtb
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
new file mode 100644
index 000000000000..bad9e112975d
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/dts-v1/;
+
+#include "meson-gxm.dtsi"
+#include "meson-gx-p23x-q20x.dtsi"
+#include <dt-bindings/gpio/gpio.h>
+
+/ {
+	compatible = "magicsee,c400-plus", "amlogic,s912", "amlogic,meson-gxm";
+	model = "Magicsee C400 Plus";
+};
+
+&ethmac {
+	phy-mode = "rmii";
+	phy-handle = <&internal_phy>;
+};
+
+&sd_emmc_b {
+	/delete-property/ cd-gpios;
+	/*
+	 * The card-detect GPIO is unreliable on this board (electrical noise
+	 * on the CD signal causes the card to be missed at boot), so poll for
+	 * card presence instead of relying on hotplug detection.
+	 */
+	broken-cd;
+};
+
+&uart_A {
+	status = "okay";
+	pinctrl-0 = <&uart_a_pins>, <&uart_a_cts_rts_pins>;
+	pinctrl-names = "default";
+	uart-has-rtscts;
+
+	bluetooth {
+		compatible = "qcom,qca9377-bt";
+		enable-gpios = <&gpio GPIOX_17 GPIO_ACTIVE_HIGH>;
+		max-speed = <2000000>;
+		clocks = <&wifi32k>;
+	};
+};
-- 
2.98.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
